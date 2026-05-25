# 普通高斯消去算法的 Pthread/OpenMP 并行化实验

姓名：林科融  
学号：2413121

本项目完成普通高斯消去算法在 x86 平台上的基础 Pthread 与 OpenMP 并行化实验，并提供与 AVX SIMD 结合的版本。

## 版本说明

程序包含以下版本：

- `serial`：串行基准版本
- `serial_avx`：串行 + AVX 内层向量化
- `pthread`：Pthread 多线程版本
- `pthread_avx`：Pthread + AVX 版本
- `openmp`：OpenMP 多线程版本
- `openmp_avx`：OpenMP + AVX 版本

## Windows / VSCode / MSYS2 UCRT64 GCC 运行

若 TDM-GCC 报 `cannot read spec file 'libgomp.spec'`，说明当前编译器缺少 OpenMP 运行库，建议改用 MSYS2 UCRT64 GCC。

在项目根目录打开 VSCode 终端：

```powershell
g++ -std=c++17 -O3 -march=native -fopenmp -pthread .\src\main.cpp -o gauss_mt.exe
.\gauss_mt.exe --sizes 256,512,1024 --threads 1,2,4,8 --reps 3 --csv results.csv
g++ -std=c++17 -O3 -march=native -fopenmp -pthread -S .\src\main.cpp -o gauss_mt.s
```

也可以直接运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\run_windows.ps1
```

## Linux / WSL 运行

```bash
make clean
make
make run
make asm
```

## 生成 LaTeX 表格和图

```bash
python scripts/csv_to_latex.py results.csv results_table.tex
python scripts/plot_results.py results.csv images
```

报告源码为 `main.tex`，可使用 XeLaTeX 编译：

```bash
xelatex main.tex
xelatex main.tex
```

## 当前实验结果说明

本次实验结果显示，多线程版本在当前规模和 Windows/MSYS2 环境下没有随线程数增加获得理想加速。报告中已分析主要原因：高斯消去外层 `k` 循环存在依赖，每轮至少需要两次同步；随着 `k` 增大，可并行行数逐渐减少，线程等待和 barrier 开销上升。
