# -*- coding: utf-8 -*-
"""Generator Gambar 3.1 (flowchart EDP) & Gambar 3.2 (topologi) - PNG 200dpi."""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch, FancyArrowPatch
import os

os.makedirs("report/figures", exist_ok=True)

def box(ax, x, y, w, h, text, fc="#eaf2fb"):
    ax.add_patch(FancyBboxPatch((x, y), w, h, boxstyle="round,pad=0.02",
                                linewidth=1.4, edgecolor="#1f4e79", facecolor=fc))
    ax.text(x+w/2, y+h/2, text, ha="center", va="center", fontsize=10)

def arrow(ax, x1, y1, x2, y2):
    ax.add_patch(FancyArrowPatch((x1, y1), (x2, y2),
                 arrowstyle="-|>", mutation_scale=16, color="#333333", linewidth=1.3))

# ---------- GAMBAR 3.1 FLOWCHART EDP ----------
steps = [
 "Studi literatur dan identifikasi masalah (B-100)",
 "Penetapan spesifikasi produk dan standar acuan (B-200)",
 "Analisis alternatif solusi dan matriks keputusan D1-D4",
 "Perancangan detail: topologi, addressing, konfigurasi",
 "Implementasi bertahap: core network -> user plane -> radio access",
 "Integrasi end-to-end (UE sampai Internet)",
 "Pengujian dan validasi metrik V1-V8",
 "Analisis hasil terhadap nilai teoretis",
 "Revisi / perbaikan bila ada metrik FAIL",
 "Pelaporan, seminar, expo",
]
fig, ax = plt.subplots(figsize=(7.5, 11))
ax.set_xlim(0, 10); ax.set_ylim(0, len(steps)+0.6); ax.axis("off")
y = len(steps)
for i, s in enumerate(steps):
    fc = "#fdecea" if "FAIL" in s else "#eaf2fb"
    box(ax, 1.2, y-0.75, 7.6, 0.62, s, fc=fc)
    if i < len(steps)-1:
        arrow(ax, 5, y-0.78, 5, y-1.12)
    y -= 1
ax.text(5, y+0.25, "Gambar 3.1. Rancangan Alur Pengerjaan (EDP)", ha="center", fontsize=11)
plt.tight_layout()
plt.savefig("report/figures/gambar_3_1_flowchart_edp.png", dpi=200, bbox_inches="tight")
plt.close()

# ---------- GAMBAR 3.2 TOPOLOGI ----------
fig, ax = plt.subplots(figsize=(10, 6.2))
ax.set_xlim(0, 12); ax.set_ylim(0, 7.4); ax.axis("off")

# Internet
ax.add_patch(FancyBboxPatch((9.6, 6.3), 2.0, 0.7, boxstyle="round,pad=0.02",
             edgecolor="#444444", facecolor="#f5f5f5"))
ax.text(10.6, 6.65, "INTERNET\n(N6)", ha="center", va="center", fontsize=9)

# VM boxes
vm = [
 (0.4, 4.6, "VM-1 CORE 192.168.133.2\nOpen5GS: NRF AMF SMF\nAUSF UDM UDR MongoDB"),
 (4.4, 4.6, "VM-2 UPF 192.168.134.2\ngtp5g ogstun 10.45.0.1\nNAT ip_forward"),
 (8.4, 4.6, "VM-3 gNB 192.168.135.2\nsrsRAN Project\nUSRP n78 3,54 GHz"),
]
for x, y, t in vm:
    ax.add_patch(FancyBboxPatch((x, y), 3.2, 1.5, boxstyle="round,pad=0.03",
                 linewidth=1.6, edgecolor="#1f4e79", facecolor="#eaf2fb"))
    ax.text(x+1.6, y+0.75, t, ha="center", va="center", fontsize=9)

# UE
ax.add_patch(FancyBboxPatch((7.6, 1.2), 3.2, 1.1, boxstyle="round,pad=0.03",
             edgecolor="#377d22", facecolor="#e9f7e6"))
ax.text(9.2, 1.75, "UE: HP + SysmoISIM /\nUERANSIM (IP 10.45.0.x)", ha="center", va="center", fontsize=9)

# SMF-UPF PFCP
ax.add_patch(FancyBboxPatch((0.4, 2.6), 7.2, 0.55, boxstyle="round,pad=0.02",
             edgecolor="#888888", facecolor="#fdf6e3"))
ax.text(4.0, 2.88, "Subnet N4 PFCP 192.168.140.0/24 :  SMF 192.168.140.10 <-> UPF 192.168.140.20 (UDP 8805)",
        ha="center", va="center", fontsize=8.5)
arrow(ax, 2.0, 4.55, 2.0, 3.18); arrow(ax, 6.0, 3.18, 6.0, 4.55)

# links
arrow(ax, 10.0, 4.55, 10.4, 6.25)   # UPF-N6 internet
ax.text(10.9, 5.35, "NAT keluar", fontsize=8.5)
arrow(ax, 8.6, 4.55, 6.4, 6.05)     # gNB->UPF N3
ax.text(7.15, 5.45, "N3 GTP-U UDP 2152", fontsize=8.5)
arrow(ax, 2.9, 4.55, 8.9, 6.05)     # core<-gNB N2
ax.text(5.0, 5.75, "N2 NGAP/SCTP 38412", fontsize=8.5)
arrow(ax, 9.2, 2.35, 10.0, 4.55)    # UE RF
ax.text(10.35, 3.3, "RF n78\nudara/kabel", fontsize=8.5, ha="left")

ax.text(6, 0.35, "Gambar 3.2. Topologi Jaringan Testbed 5G Privat Kampus",
        ha="center", fontsize=11)
plt.tight_layout()
plt.savefig("report/figures/gambar_3_2_topologi.png", dpi=200, bbox_inches="tight")
plt.close()
print("PNG SELESAI: report/figures/gambar_3_1_flowchart_edp.png + gambar_3_2_topologi.png")
