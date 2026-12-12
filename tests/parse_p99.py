#!/usr/bin/env python3
# Parser hasil ping -> min/avg/max/P99/packet loss
import sys, re, statistics as st
txt = open(sys.argv[1]).read()
rtts = [float(x) for x in re.findall(r"time=([\d.]+) ms", txt)]
m = re.search(r"(\d+) packets transmitted, (\d+) received", txt)
tx, rx = int(m.group(1)), int(m.group(2))
if not rtts:
    print("Tidak ada RTT terbaca."); sys.exit(1)
rtts.sort()
p99 = rtts[min(len(rtts)-1, int(round(0.99*len(rtts)))-1)]
loss = 100*(tx-rx)/tx
print(f"Transmitted={tx} Received={rx} Loss={loss:.3f}%")
print(f"min={min(rtts):.2f} avg={st.mean(rtts):.2f} max={max(rtts):.2f} P99={p99:.2f} ms")
print(f"V3 {'PASS' if p99<10 else 'FAIL'} (target P99<10ms)")
open(sys.argv[1].replace('.txt','_summary.txt'),'w').write(
  f"tx={tx} rx={rx} loss={loss:.3f}% min={min(rtts):.2f} avg={st.mean(rtts):.2f} max={max(rtts):.2f} p99={p99:.2f}\n")
