#!/usr/bin/env python3
"""
GENERATOR GRAFIK BAB IV / B-400 dari CSV hasil pengujian (skema lihat ../10_TEMPLATE_PENGUMPULAN_DATA_UJI.md)
Pemakaian:
  python tools/make_graphs.py data/ --out report/figures/
Hasil: PNG siap masukkan ke Word (Gambar 4.x) dengan label sumbu & target garis putus-putus.
"""
import argparse, csv, os, sys

try:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
except ImportError:
    sys.exit("pip install matplotlib dulu.")

def read_csv(path):
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))

def save(fig, outdir, name):
    os.makedirs(outdir, exist_ok=True)
    p = os.path.join(outdir, name)
    fig.tight_layout(); fig.savefig(p, dpi=200); plt.close(fig)
    print("OK ->", p)

def graph_v1(indir, out):
    files = [f for f in os.listdir(indir) if f.startswith("v1_results")]
    if not files: return
    rows = []
    for fn in files:
        rows += [(r["iter"], float(r["duration_s"])) for r in read_csv(os.path.join(indir, fn))]
    if not rows: return
    xs = [r[0] for r in rows]; ys = [r[1] for r in rows]
    fig, ax = plt.subplots(figsize=(7,4))
    ax.bar(xs, ys, color="#2a6fdb")
    ax.axhline(5, ls="--", c="red", label="Target 5 s")
    ax.set_xlabel("Iterasi attach UE"); ax.set_ylabel("Durasi (detik)")
    ax.set_title("V1 — Waktu Koneksi UE per Iterasi"); ax.legend()
    n_pass = sum(1 for y in ys if y < 5)
    ax.set_title(f"V1 Waktu Koneksi ({n_pass}/{len(ys)} < 5 s)")
    save(fig, out, "v1_connection_time.png")

def graph_v3(indir, out):
    # v3_summary.csv kolom: min_ms avg_ms max_ms p99_ms loss_pct
    p = os.path.join(indir, "v3_summary.csv")
    if not os.path.exists(p): return
    rows = read_csv(p)
    keys = ["min_ms", "avg_ms", "p99_ms", "max_ms"]
    vals = [[float(r[k]) for r in rows] for k in keys]
    fig, ax = plt.subplots(figsize=(7,4))
    ax.boxplot(vals, tick_labels=keys) if hasattr(plt, "boxplot") else None
    try:
        ax.bxp([{"med": v[len(v)//2], "q1": min(v), "q3": max(v), "whislo": min(v), "whishi": max(v),
                 "fliers": [], "label": k} for k, v in zip(keys, vals)])
    except Exception:
        pass
    ax.axhline(10, ls="--", c="red", label="Target P99 10 ms")
    ax.set_ylabel("RTT (ms)"); ax.set_title("V3 — Distribusi Latensi"); ax.legend()
    save(fig, out, "v3_latency.png")

def graph_v8(indir, out):
    logs = [os.path.join(indir, f) for f in os.listdir(indir) if f.startswith("availability_")]
    if not logs: return
    ups, downs = [], []
    for lp in logs:
        for line in open(lp, encoding="utf-8", errors="ignore"):
            if "] UP" in line: ups.append(line[:19])
            elif "] DOWN" in line: downs.append(line[:19])
    total = len(ups)+len(downs)
    if not total: return
    pct = 100*len(ups)/total
    fig, ax = plt.subplots(figsize=(7,4))
    ax.bar(["UP","DOWN"], [len(ups), len(downs)], color=["#37b26c","#d9534f"])
    ax.set_ylabel("Jumlah probe ping"); ax.set_title(f"V8 Availability — {pct:.3f}% (target >=99.9%)")
    ax.axhline(0.999*total, ls="--", c="red")
    save(fig, out, "v8_availability.png")

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("indir"); ap.add_argument("--out", default="report/figures")
    args = ap.parse_args()
    graph_v1(args.indir, args.out)
    graph_v3(args.indir, args.out)
    graph_v8(args.indir, args.out)
    print("Selesai. Grafik lain (v2 throughput dsb.) bisa dibuat pola sama atau via Excel.")

if __name__ == "__main__":
    main()
