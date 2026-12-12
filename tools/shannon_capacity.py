#!/usr/bin/env python3
"""
KALKULATOR KAPASITAS TEORETIS 5G NR (untuk analisis Bab IV / B-400 metrik V2)
Menghitung estimasi throughput DL/UL maksimum berdasarkan:
bandwidth, SCS, pola TDD, jumlah layer MIMO, dan efisiensi spektral MCS (3GPP TS 38.214 tabel CQI->SE).

Cara pakai:
  python shannon_capacity.py --bw 20 --scs 30 --dl_slots 7 --ul_slots 2 --period 10 --layers_dl 1 --mcs_se_dl 6.6
  python shannon_capacity.py --bw 20 --scs 30 --dl_slots 7 --ul_slots 2 --period 10 --layers_dl 2 --mcs_se_dl 7.4

Catatan nilai SE (bit/s/Hz) umum (approx):
  QPSK ~1.18 | 16QAM ~2.4 | 64QAM ~4.0 | 64QAM hi ~4.8 | 256QAM ~6.6 | 256QAM max ~7.4
  (sesuai efisiensi kode maksimum tabel MCS Index 28/27 dst.)
Hasil adalah ESTIMASI atas (belum termasuk overhead kontrol PDCCH/SSB/reference signal,
umumnya hasil nyata 70-85% dari angka ini).
"""
import argparse

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--bw", type=float, default=20.0, help="channel bandwidth MHz")
    ap.add_argument("--scs", type=int, default=30, help="subcarrier spacing kHz")
    ap.add_argument("--period", type=float, default=10, help="periode pola TDD slot (ms)")
    ap.add_argument("--dl_slots", type=float, default=7, help="slot DL per periode")
    ap.add_argument("--ul_slots", type=float, default=2, help="slot UL per periode")
    ap.add_argument("--layers_dl", type=int, default=1, help="jumlah layer DL (MIMO)")
    ap.add_argument("--layers_ul", type=int, default=1)
    ap.add_argument("--mcs_se_dl", type=float, default=6.6, help="efisiensi spektral DL bit/s/Hz (256QAM ~6.6)")
    ap.add_argument("--mcs_se_ul", type=float, default=4.0, help="UL (64QAM ~4.0)")
    ap.add_argument("--overhead_pct", type=float, default=25, help="overhead kontrol/SSB/RS %%")
    ap.add_argument("--dl_frac", type=float, default=None,
                    help="override fraksi waktu DL 0-1 (default: hanya slot DL penuh = LOWER BOUND; nyata lebih tinggi karena slot flexible dipakai DL)")
    args = ap.parse_args()

    # jumlah PRB utk BW & SCS (TS 38.101-1, N RB nominal)
    nrb_map = {20: {15: 106, 30: 51}, 40: {30: 106}, 50: {30: 133}}
    nrb = None
    for bw_key in sorted(nrb_map, reverse=True):
        if args.bw >= bw_key:
            nrb = nrb_map[bw_key].get(args.scs)
            break
    if nrb is None:
        nrb = int((args.bw * 1000 / args.scs) * 0.9)  # fallback approx

    # fraksi waktu DL/UL dari pola TDD
    slot_ms = 1.0 * 15.0 / args.scs          # 30kHz -> 0.5 ms per slot
    slots_per_period = args.period / slot_ms
    dl_frac = args.dl_slots / slots_per_period if args.dl_frac is None else args.dl_frac
    ul_frac = args.ul_slots / slots_per_period

    # Bandwidth efektif terpakai = jumlah PRB x 12 subcarrier x SCS (Hz)
    bw_eff = nrb * 12 * args.scs * 1000.0
    raw_dl = bw_eff * args.mcs_se_dl * args.layers_dl   # bps saat 100% waktu DL
    raw_ul = bw_eff * args.mcs_se_ul * args.layers_ul

    eff = 1 - args.overhead_pct/100.0
    dl_mbps = raw_dl * dl_frac * eff / 1e6
    ul_mbps = raw_ul * ul_frac * eff / 1e6

    print(f"Konfigurasi : BW={args.bw} MHz SCS={args.scs} kHz TDD D{args.dl_slots}/U{args.ul_slots}/per{args.period:.0f}ms")
    print(f"              layers DL={args.layers_dl} SE_DL={args.mcs_se_dl} | layers UL={args.layers_ul} SE_UL={args.mcs_se_ul}")
    print(f"PRB         : ~{nrb} RB | fraksi waktu DL={dl_frac:.2f} UL={ul_frac:.2f}"
          + (" (LOWER BOUND: hanya slot DL penuh; nyata lebih tinggi via slot flexible)" if args.dl_frac is None else ""))
    print(f"Teoretis DL : {raw_dl*dl_frac/1e6:8.1f} Mbps bruto -> {dl_mbps:7.1f} Mbps setelah overhead {args.overhead_pct:.0f}%")
    print(f"Teoretis UL : {raw_ul*ul_frac/1e6:8.1f} Mbps bruto -> {ul_mbps:7.1f} Mbps setelah overhead")
    print(f"\nBandingkan dengan hasil iperf3 V2 -> selisih = bahan analisis kritis Bab IV.")
    print(f"Benchmark publik pembanding: B200mini SISO BW20 ~38 Mbps | B210 2x2 qam256 BW30 ~180-200 Mbps")

if __name__ == "__main__":
    main()
