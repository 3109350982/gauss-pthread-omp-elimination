import csv
import sys
from pathlib import Path
from collections import defaultdict
import matplotlib.pyplot as plt

if len(sys.argv) < 3:
    print('Usage: python scripts/plot_results.py results.csv images')
    raise SystemExit(1)

csv_path = Path(sys.argv[1])
out_dir = Path(sys.argv[2])
out_dir.mkdir(parents=True, exist_ok=True)
rows = list(csv.DictReader(csv_path.open(encoding='utf-8')))

sizes = sorted({int(r['n']) for r in rows})
if not sizes:
    raise SystemExit('empty csv')

n = sizes[-1]
versions = ['pthread', 'pthread_avx', 'openmp', 'openmp_avx']

# Speedup vs threads for largest n.
plt.figure(figsize=(7, 4.5))
for v in versions:
    vals = sorted((int(r['threads']), float(r['speedup'])) for r in rows if int(r['n']) == n and r['version'] == v)
    plt.plot([x for x, _ in vals], [y for _, y in vals], marker='o', label=v)
plt.axhline(1.0, linestyle='--', linewidth=1)
plt.xlabel('Threads')
plt.ylabel('Speedup vs serial')
plt.title(f'Speedup under different thread counts (n={n})')
plt.xticks([1, 2, 4, 8])
plt.legend(fontsize=8)
plt.grid(True, linestyle='--', alpha=0.4)
plt.tight_layout()
plt.savefig(out_dir / 'thread_speedup.png', dpi=180)
plt.close()

# Runtime vs threads for largest n.
plt.figure(figsize=(7, 4.5))
for v in versions:
    vals = sorted((int(r['threads']), float(r['time_ms'])) for r in rows if int(r['n']) == n and r['version'] == v)
    plt.plot([x for x, _ in vals], [y for _, y in vals], marker='o', label=v)
serial = next(float(r['time_ms']) for r in rows if int(r['n']) == n and r['version'] == 'serial')
serial_avx = next(float(r['time_ms']) for r in rows if int(r['n']) == n and r['version'] == 'serial_avx')
plt.axhline(serial, linestyle='--', linewidth=1, label='serial')
plt.axhline(serial_avx, linestyle=':', linewidth=1, label='serial_avx')
plt.xlabel('Threads')
plt.ylabel('Time (ms)')
plt.title(f'Runtime under different thread counts (n={n})')
plt.xticks([1, 2, 4, 8])
plt.legend(fontsize=8)
plt.grid(True, linestyle='--', alpha=0.4)
plt.tight_layout()
plt.savefig(out_dir / 'thread_time.png', dpi=180)
plt.close()

# Runtime vs n for 4 threads.
thread_pick = 4
plt.figure(figsize=(7, 4.5))
for v in ['serial', 'serial_avx', 'pthread', 'pthread_avx', 'openmp', 'openmp_avx']:
    vals = []
    for r in rows:
        if r['version'] in ['serial', 'serial_avx'] and r['version'] == v:
            vals.append((int(r['n']), float(r['time_ms'])))
        elif r['version'] == v and int(r['threads']) == thread_pick:
            vals.append((int(r['n']), float(r['time_ms'])))
    vals = sorted(vals)
    label = v if v in ['serial', 'serial_avx'] else f'{v}, {thread_pick} threads'
    plt.plot([x for x, _ in vals], [y for _, y in vals], marker='o', label=label)
plt.xlabel('Matrix size n')
plt.ylabel('Time (ms)')
plt.title('Runtime under different matrix sizes')
plt.legend(fontsize=7)
plt.grid(True, linestyle='--', alpha=0.4)
plt.tight_layout()
plt.savefig(out_dir / 'time_curve.png', dpi=180)
plt.close()

print(f'figures written to {out_dir}')
