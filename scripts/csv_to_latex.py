import csv
import sys
from pathlib import Path
from collections import defaultdict

if len(sys.argv) < 3:
    print('Usage: python scripts/csv_to_latex.py results.csv results_table.tex')
    raise SystemExit(1)

inp = Path(sys.argv[1])
out = Path(sys.argv[2])
rows = list(csv.DictReader(inp.open(encoding='utf-8')))

def esc(s):
    return str(s).replace('_', '\\_')

with out.open('w', encoding='utf-8') as f:
    f.write('\\begin{small}\n')
    f.write('\\begin{longtable}{rrlrrr}\n')
    f.write('\\caption{不同规模、线程数和算法版本的运行结果}\\label{tab:results}\\\\\n')
    f.write('\\toprule\n')
    f.write('$n$ & 线程数 & 版本 & 运行时间/ms & 加速比 & 最大绝对误差\\\\\n')
    f.write('\\midrule\n')
    f.write('\\endfirsthead\n')
    f.write('\\toprule\n')
    f.write('$n$ & 线程数 & 版本 & 运行时间/ms & 加速比 & 最大绝对误差\\\\\n')
    f.write('\\midrule\n')
    f.write('\\endhead\n')
    for r in rows:
        f.write(f"{int(r['n'])} & {int(r['threads'])} & {esc(r['version'])} & {float(r['time_ms']):.4f} & {float(r['speedup']):.4f} & {float(r['max_abs_diff']):.2e}\\\\\n")
    f.write('\\bottomrule\n')
    f.write('\\end{longtable}\n')
    f.write('\\end{small}\n')

# Also generate a best-time summary next to results_table.tex.
best_out = out.with_name('best_table.tex')
by_n = defaultdict(list)
for r in rows:
    by_n[int(r['n'])].append(r)

best = []
for n in sorted(by_n):
    group = by_n[n]
    for version in ['serial', 'serial_avx', 'pthread', 'openmp', 'pthread_avx', 'openmp_avx']:
        cand = [r for r in group if r['version'] == version]
        if cand:
            best.append(min(cand, key=lambda r: float(r['time_ms'])))

with best_out.open('w', encoding='utf-8') as f:
    f.write('\\begin{table}[H]\n\\centering\n')
    f.write('\\caption{各规模下不同版本的最短运行时间汇总}\\label{tab:best}\n')
    f.write('\\begin{tabular}{rrlrr}\n\\toprule\n')
    f.write('$n$ & 线程数 & 版本 & 最短时间/ms & 相对 serial 加速比\\\\\n')
    f.write('\\midrule\n')
    for r in best:
        f.write(f"{int(r['n'])} & {int(r['threads'])} & {esc(r['version'])} & {float(r['time_ms']):.4f} & {float(r['speedup']):.4f}\\\\\n")
    f.write('\\bottomrule\n\\end{tabular}\n\\end{table}\n')

print(f'written to {out} and {best_out}')
