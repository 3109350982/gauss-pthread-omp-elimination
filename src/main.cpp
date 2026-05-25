#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstring>
#include <iomanip>
#include <iostream>
#include <random>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
#include <fstream>
#include <pthread.h>
#include <immintrin.h>

#ifdef _OPENMP
#include <omp.h>
#endif

#if defined(_WIN32)
#include <malloc.h>
#endif

using namespace std;

static vector<int> parse_int_list(const string &s) {
    vector<int> res;
    string item;
    stringstream ss(s);
    while (getline(ss, item, ',')) {
        if (!item.empty()) res.push_back(stoi(item));
    }
    return res;
}

static double *aligned_malloc_double(size_t count) {
    size_t bytes = count * sizeof(double);
#if defined(_WIN32)
    void *p = _aligned_malloc(bytes, 32);
    if (!p) throw bad_alloc();
    return static_cast<double *>(p);
#else
    void *p = nullptr;
    if (posix_memalign(&p, 32, bytes) != 0) throw bad_alloc();
    return static_cast<double *>(p);
#endif
}

static void aligned_free_double(double *p) {
#if defined(_WIN32)
    _aligned_free(p);
#else
    free(p);
#endif
}

struct Matrix {
    int n;
    int stride;
    double *data;

    Matrix() : n(0), stride(0), data(nullptr) {}

    explicit Matrix(int n_) : n(n_) {
        stride = ((n + 3) / 4) * 4;
        data = aligned_malloc_double(static_cast<size_t>(n) * stride);
        fill(data, data + static_cast<size_t>(n) * stride, 0.0);
    }

    Matrix(const Matrix &other) : n(other.n), stride(other.stride) {
        data = aligned_malloc_double(static_cast<size_t>(n) * stride);
        memcpy(data, other.data, sizeof(double) * static_cast<size_t>(n) * stride);
    }

    Matrix &operator=(const Matrix &other) {
        if (this == &other) return *this;
        aligned_free_double(data);
        n = other.n;
        stride = other.stride;
        data = aligned_malloc_double(static_cast<size_t>(n) * stride);
        memcpy(data, other.data, sizeof(double) * static_cast<size_t>(n) * stride);
        return *this;
    }

    Matrix(Matrix &&other) noexcept : n(other.n), stride(other.stride), data(other.data) {
        other.n = 0;
        other.stride = 0;
        other.data = nullptr;
    }

    Matrix &operator=(Matrix &&other) noexcept {
        if (this == &other) return *this;
        aligned_free_double(data);
        n = other.n;
        stride = other.stride;
        data = other.data;
        other.n = 0;
        other.stride = 0;
        other.data = nullptr;
        return *this;
    }

    ~Matrix() {
        if (data) aligned_free_double(data);
    }

    inline double &at(int i, int j) { return data[static_cast<size_t>(i) * stride + j]; }
    inline const double &at(int i, int j) const { return data[static_cast<size_t>(i) * stride + j]; }
};

static Matrix generate_lu_matrix(int n, unsigned seed = 20260525) {
    Matrix A(n);
    mt19937 rng(seed + n);
    uniform_real_distribution<double> diag_dist(1.0, 5.0);
    uniform_real_distribution<double> val_dist(-1.0, 1.0);
    uniform_real_distribution<double> coef_dist(-0.25, 0.25);

    for (int i = 0; i < n; ++i) {
        for (int j = i; j < n; ++j) {
            if (i == j) A.at(i, j) = diag_dist(rng);
            else A.at(i, j) = val_dist(rng);
        }
    }

    for (int i = 1; i < n; ++i) {
        int repeat = min(4, i);
        for (int t = 0; t < repeat; ++t) {
            int r = rng() % i;
            double c = coef_dist(rng);
            for (int j = 0; j < n; ++j) {
                A.at(i, j) += c * A.at(r, j);
            }
        }
    }
    return A;
}

static inline void normalize_row_scalar(Matrix &A, int k) {
    int n = A.n;
    double pivot = A.at(k, k);
    for (int j = k + 1; j < n; ++j) A.at(k, j) /= pivot;
    A.at(k, k) = 1.0;
}

static inline void update_row_scalar(Matrix &A, int k, int i) {
    int n = A.n;
    double factor = A.at(i, k);
    for (int j = k + 1; j < n; ++j) {
        A.at(i, j) -= factor * A.at(k, j);
    }
    A.at(i, k) = 0.0;
}

static inline void normalize_row_avx(Matrix &A, int k) {
    int n = A.n;
    double pivot = A.at(k, k);
    int j = k + 1;
#if defined(__AVX__)
    __m256d vpivot = _mm256_set1_pd(pivot);
    for (; j <= n - 4; j += 4) {
        __m256d row = _mm256_loadu_pd(&A.at(k, j));
        row = _mm256_div_pd(row, vpivot);
        _mm256_storeu_pd(&A.at(k, j), row);
    }
#endif
    for (; j < n; ++j) A.at(k, j) /= pivot;
    A.at(k, k) = 1.0;
}

static inline void update_row_avx(Matrix &A, int k, int i) {
    int n = A.n;
    double factor = A.at(i, k);
    int j = k + 1;
#if defined(__AVX__)
    __m256d vfactor = _mm256_set1_pd(factor);
    for (; j <= n - 4; j += 4) {
        __m256d target = _mm256_loadu_pd(&A.at(i, j));
        __m256d pivot_row = _mm256_loadu_pd(&A.at(k, j));
#if defined(__FMA__)
        __m256d result = _mm256_fnmadd_pd(vfactor, pivot_row, target);
#else
        __m256d result = _mm256_sub_pd(target, _mm256_mul_pd(vfactor, pivot_row));
#endif
        _mm256_storeu_pd(&A.at(i, j), result);
    }
#endif
    for (; j < n; ++j) {
        A.at(i, j) -= factor * A.at(k, j);
    }
    A.at(i, k) = 0.0;
}

static void gauss_serial(Matrix &A, bool use_avx) {
    for (int k = 0; k < A.n; ++k) {
        if (use_avx) normalize_row_avx(A, k);
        else normalize_row_scalar(A, k);
        for (int i = k + 1; i < A.n; ++i) {
            if (use_avx) update_row_avx(A, k, i);
            else update_row_scalar(A, k, i);
        }
    }
}

static void gauss_openmp(Matrix &A, int thread_num, bool use_avx) {
#ifdef _OPENMP
#pragma omp parallel num_threads(thread_num)
    {
        for (int k = 0; k < A.n; ++k) {
#pragma omp single
            {
                if (use_avx) normalize_row_avx(A, k);
                else normalize_row_scalar(A, k);
            }

#pragma omp for schedule(static)
            for (int i = k + 1; i < A.n; ++i) {
                if (use_avx) update_row_avx(A, k, i);
                else update_row_scalar(A, k, i);
            }
        }
    }
#else
    (void)thread_num;
    for (int k = 0; k < A.n; ++k) {
        if (use_avx) normalize_row_avx(A, k);
        else normalize_row_scalar(A, k);
        for (int i = k + 1; i < A.n; ++i) {
            if (use_avx) update_row_avx(A, k, i);
            else update_row_scalar(A, k, i);
        }
    }
#endif
}

class Barrier {
private:
    pthread_mutex_t mutex_;
    pthread_cond_t cond_;
    int total_;
    int waiting_;
    int generation_;
public:
    explicit Barrier(int total) : total_(total), waiting_(0), generation_(0) {
        pthread_mutex_init(&mutex_, nullptr);
        pthread_cond_init(&cond_, nullptr);
    }
    ~Barrier() {
        pthread_mutex_destroy(&mutex_);
        pthread_cond_destroy(&cond_);
    }
    void wait() {
        pthread_mutex_lock(&mutex_);
        int gen = generation_;
        ++waiting_;
        if (waiting_ == total_) {
            waiting_ = 0;
            ++generation_;
            pthread_cond_broadcast(&cond_);
        } else {
            while (gen == generation_) pthread_cond_wait(&cond_, &mutex_);
        }
        pthread_mutex_unlock(&mutex_);
    }
};

struct PthreadContext {
    Matrix *A;
    int thread_num;
    bool use_avx;
    Barrier *barrier;
};

struct PthreadArg {
    PthreadContext *ctx;
    int tid;
};

static void *pthread_worker(void *raw) {
    PthreadArg *arg = static_cast<PthreadArg *>(raw);
    PthreadContext *ctx = arg->ctx;
    Matrix &A = *ctx->A;
    int tid = arg->tid;
    int thread_num = ctx->thread_num;

    for (int k = 0; k < A.n; ++k) {
        if (tid == 0) {
            if (ctx->use_avx) normalize_row_avx(A, k);
            else normalize_row_scalar(A, k);
        }
        ctx->barrier->wait();

        for (int i = k + 1 + tid; i < A.n; i += thread_num) {
            if (ctx->use_avx) update_row_avx(A, k, i);
            else update_row_scalar(A, k, i);
        }
        ctx->barrier->wait();
    }
    return nullptr;
}

static void gauss_pthread(Matrix &A, int thread_num, bool use_avx) {
    thread_num = max(1, thread_num);
    Barrier barrier(thread_num);
    PthreadContext ctx{&A, thread_num, use_avx, &barrier};
    vector<pthread_t> threads(thread_num);
    vector<PthreadArg> args(thread_num);

    for (int t = 0; t < thread_num; ++t) {
        args[t] = PthreadArg{&ctx, t};
        int ret = pthread_create(&threads[t], nullptr, pthread_worker, &args[t]);
        if (ret != 0) throw runtime_error("pthread_create failed");
    }
    for (int t = 0; t < thread_num; ++t) pthread_join(threads[t], nullptr);
}

static double max_abs_diff(const Matrix &A, const Matrix &B) {
    double ans = 0.0;
    for (int i = 0; i < A.n; ++i) {
        for (int j = 0; j < A.n; ++j) {
            ans = max(ans, fabs(A.at(i, j) - B.at(i, j)));
        }
    }
    return ans;
}

struct BenchResult {
    double median_ms;
    double diff;
};

using AlgoFn = void (*)(Matrix &, int, bool);

static void run_serial_wrapper(Matrix &A, int, bool use_avx) { gauss_serial(A, use_avx); }
static void run_pthread_wrapper(Matrix &A, int threads, bool use_avx) { gauss_pthread(A, threads, use_avx); }
static void run_openmp_wrapper(Matrix &A, int threads, bool use_avx) { gauss_openmp(A, threads, use_avx); }

static BenchResult benchmark(const Matrix &base, const Matrix &ref, AlgoFn fn, int threads, bool use_avx, int reps) {
    vector<double> times;
    Matrix last;
    for (int r = 0; r < reps; ++r) {
        Matrix A(base);
        auto beg = chrono::high_resolution_clock::now();
        fn(A, threads, use_avx);
        auto end = chrono::high_resolution_clock::now();
        double ms = chrono::duration<double, milli>(end - beg).count();
        times.push_back(ms);
        if (r == reps - 1) last = std::move(A);
    }
    sort(times.begin(), times.end());
    BenchResult br;
    br.median_ms = times[times.size() / 2];
    br.diff = max_abs_diff(last, ref);
    return br;
}

static string compiler_info() {
    stringstream ss;
#ifdef __VERSION__
    ss << __VERSION__;
#else
    ss << "unknown";
#endif
    return ss.str();
}

int main(int argc, char **argv) {
    vector<int> sizes = {256, 512, 1024};
    vector<int> threads = {1, 2, 4, 8};
    int reps = 3;
    string csv_path = "results.csv";

    for (int i = 1; i < argc; ++i) {
        string arg = argv[i];
        if (arg == "--sizes" && i + 1 < argc) sizes = parse_int_list(argv[++i]);
        else if (arg == "--threads" && i + 1 < argc) threads = parse_int_list(argv[++i]);
        else if (arg == "--reps" && i + 1 < argc) reps = stoi(argv[++i]);
        else if (arg == "--csv" && i + 1 < argc) csv_path = argv[++i];
        else if (arg == "--help") {
            cout << "Usage: ./gauss_mt --sizes 256,512,1024 --threads 1,2,4,8 --reps 3 --csv results.csv\n";
            return 0;
        }
    }

    ofstream csv(csv_path);
    csv << "n,threads,version,time_ms,speedup,max_abs_diff\n";

    cout << "Compiler: " << compiler_info() << "\n";
#ifdef _OPENMP
    cout << "OpenMP: enabled\n";
#else
    cout << "OpenMP: disabled; OpenMP version will run as serial loop\n";
#endif
#if defined(__AVX__)
    cout << "AVX: enabled\n";
#else
    cout << "AVX: disabled; AVX version will use scalar fallback\n";
#endif
#if defined(__FMA__)
    cout << "FMA: enabled\n";
#else
    cout << "FMA: disabled\n";
#endif
    cout << fixed << setprecision(4);

    for (int n : sizes) {
        Matrix base = generate_lu_matrix(n);
        Matrix ref(base);
        auto ref_beg = chrono::high_resolution_clock::now();
        gauss_serial(ref, false);
        auto ref_end = chrono::high_resolution_clock::now();
        double serial_ms = chrono::duration<double, milli>(ref_end - ref_beg).count();

        BenchResult serial_br = benchmark(base, ref, run_serial_wrapper, 1, false, reps);
        double baseline = serial_br.median_ms;

        cout << "\nN = " << n << ", serial baseline = " << baseline << " ms\n";
        cout << left << setw(18) << "version" << setw(10) << "threads" << setw(14) << "time(ms)" << setw(12) << "speedup" << "diff\n";

        auto print_and_save = [&](const string &name, int th, const BenchResult &br) {
            double speedup = baseline / br.median_ms;
            cout << left << setw(18) << name << setw(10) << th << setw(14) << br.median_ms << setw(12) << speedup << scientific << br.diff << fixed << "\n";
            csv << n << ',' << th << ',' << name << ',' << br.median_ms << ',' << speedup << ',' << br.diff << '\n';
        };

        print_and_save("serial", 1, serial_br);
        print_and_save("serial_avx", 1, benchmark(base, ref, run_serial_wrapper, 1, true, reps));

        for (int th : threads) {
            if (th < 1) continue;
            print_and_save("pthread", th, benchmark(base, ref, run_pthread_wrapper, th, false, reps));
            print_and_save("pthread_avx", th, benchmark(base, ref, run_pthread_wrapper, th, true, reps));
            print_and_save("openmp", th, benchmark(base, ref, run_openmp_wrapper, th, false, reps));
            print_and_save("openmp_avx", th, benchmark(base, ref, run_openmp_wrapper, th, true, reps));
        }
    }

    cout << "\nCSV saved to: " << csv_path << "\n";
    return 0;
}
