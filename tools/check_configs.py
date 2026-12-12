#!/usr/bin/env python3
"""
VALIDATOR KONSISTENSI CONFIG — cek silang file config lab-kit/repo sebelum deploy.
Mencegah bug klasik: PLMN/TAC/subnet/dnn tidak sinkron antar file.

Pemakaian:
  python tools/check_configs.py <root>          # root = lab_kit ATAU capstone5g-repo
Butuh: pip install pyyaml
Output ASCII-safe (aman untuk terminal Windows cp1252).
"""
import sys, os, re
import yaml

def load(path):
    try:
        with open(path, encoding="utf-8") as f:
            return yaml.safe_load(f), None
    except Exception as e:
        return None, str(e)

def walk_find(d, key):
    out = []
    if isinstance(d, dict):
        for k, v in d.items():
            if k == key:
                out.append(v)
            out += walk_find(v, key)
    elif isinstance(d, list):
        for it in d:
            out += walk_find(it, key)
    return out

def first_existing(*cands):
    for pth in cands:
        if os.path.exists(pth):
            return pth
    return cands[-1]

def collect_files(root):
    layouts = [
        {"amf": ("vm1", "configs"), "smf": ("vm1", "configs"), "upf": ("vm2", "configs"),
         "gnb": ("vm3", "configs")},
        {"amf": ("vm1-core", "configs"), "smf": ("vm1-core", "configs"),
         "upf": ("vm2-upf", "configs"), "gnb": ("vm3-ran", "configs")},
    ]
    names = {
        "amf": "amf.yaml",
        "smf": "smf.yaml",
        "upf": "upf.yaml",
        "gnb": "gnb_sa_band78_20mhz.yaml",
    }
    files = {}
    for key in names:
        cands = [os.path.join(root, *lay[key], names[key]) for lay in layouts]
        files[key] = first_existing(*cands)
    files["ueransim_gnb"] = first_existing(os.path.join(root, "ue", "config-open5gs-gnb.example.yml"))
    files["ueransim_ue"]  = first_existing(os.path.join(root, "ue", "config-open5gs-ue.example.yml"))
    return files

def main(root):
    files = collect_files(root)
    cfg, errs, warns = {}, [], []
    for name, path in files.items():
        if not os.path.exists(path):
            print(f"[SKIP] {name}: {path} tidak ada")
            continue
        d, e = load(path)
        if e:
            errs.append(f"{name}: YAML ERROR -> {e}")
            continue
        cfg[name] = d
        print(f"[OK]   {name} ter-parse valid")

    def get(name, *keys):
        out = cfg.get(name)
        for k in keys:
            if isinstance(out, dict):
                out = out.get(k)
            else:
                return None
        return out if out not in ("", {}, [], None) else None

    # --- ARFCN -> frekuensi
    arfcn = get("gnb", "cell_cfg", "dl_arfcn")
    if isinstance(arfcn, int) and arfcn > 600000:
        freq = 3000 + 0.015 * (arfcn - 600000)
        tag = "[OK target 3540 MHz]" if abs(freq - 3540.0) < 0.01 else "[WARN] BUKAN 3540 MHz!"
        print(f"[INFO] gNB dl_arfcn={arfcn} -> {freq:.2f} MHz {tag}")

    # --- srate satuan MHz
    srate = get("gnb", "ru_sdr", "srate")
    if srate is not None:
        try:
            v = float(srate)
            if not (0 < v < 100):
                errs.append("gnb ru_sdr.srate harus dalam MHz (mis. 23.04), bukan Hz!")
        except (TypeError, ValueError):
            errs.append(f"gnb ru_sdr.srate bukan angka: {srate!r}")

    # --- PLMN konsisten di semua file yang relevan
    plmn_sets = {}
    amf_plmn = set()
    for blk in walk_find(cfg.get("amf") or {}, "plmn_id"):
        if isinstance(blk, dict) and blk.get("mcc") is not None:
            amf_plmn.add((str(blk["mcc"]), str(blk["mnc"])))
    if amf_plmn:
        plmn_sets["AMF"] = amf_plmn
    gp = str(get("gnb", "cell_cfg", "plmn") or "")
    if len(gp) in (5, 6):
        plmn_sets["gNB-srsRAN"] = {(gp[:3], gp[3:])}
    ug_mcc, ug_mnc = str(get("ueransim_gnb", "mcc") or ""), str(get("ueransim_gnb", "mnc") or "")
    if ug_mcc and ug_mnc != "None":
        plmn_sets["nr-gNB-UERANSIM"] = {(ug_mcc, ug_mnc)}
    ue_mcc, ue_mnc = str(get("ueransim_ue", "mcc") or ""), str(get("ueransim_ue", "mnc") or "")
    if ue_mcc and ue_mnc != "None":
        plmn_sets["UE-UERANSIM"] = {(ue_mcc, ue_mnc)}
    vals = set().union(*plmn_sets.values()) if plmn_sets else set()
    if len(vals) > 1:
        errs.append(f"PLMN TIDAK SINKRON: {plmn_sets}")
    elif vals:
        print(f"[OK]   PLMN konsisten: {sorted(vals)}")

    # --- TAC
    tacs = {str(x) for x in [walk_find(cfg.get("amf") or {}, "tac")[:1],
                             get("gnb", "cell_cfg", "tac"),
                             get("ueransim_gnb", "tac")] if x is not None for x in ([x] if not isinstance(x, list) else x)}
    if len(tacs) > 1:
        errs.append(f"TAC TIDAK SINKRON: {tacs}")
    elif tacs:
        print(f"[OK]   TAC konsisten: {tacs}")

    # --- subnet UE pool smf vs upf
    def norm_subnet(x):
        m = re.search(r"(\d+\.\d+\.\d+\.\d+/\d+)", str(x))
        return m.group(1) if m else None
    sub_smf = {norm_subnet(x) for x in walk_find(cfg.get("smf") or {}, "subnet")} - {None}
    sub_upf = {norm_subnet(walk_find(cfg.get("upf") or {}, "session"))} - {None}
    if sub_smf and sub_upf and not (sub_smf & sub_upf):
        errs.append(f"SUBNET UE POOL beda: smf={sub_smf} vs upf={sub_upf}")
    elif sub_smf or sub_upf:
        print(f"[OK]   Subnet UE pool konsisten: {sub_smf or sub_upf}")

    # --- AMF addr target dari gNB & UERANSIM vs listen AMF
    amf_listen = [a for a in walk_find(cfg.get("amf") or {}, "address")]
    for src in ("gnb", "ueransim_gnb"):
        tgt = get(src, "amf", "addr") or get(src, "amfConfigs")
        if isinstance(tgt, list):
            tgt = next((t.get("address") for t in tgt if isinstance(t, dict)), None)
        if tgt and amf_listen and tgt not in [str(a) for a in amf_listen]:
            warns.append(f"{src} menunjuk AMF {tgt}; AMF listen={amf_listen} (pastikan salah satu cocok)")

    print("\n===== HASIL =====")
    for w in warns:
        print("[WARN]", w)
    if errs:
        print("MASALAH DITEMUKAN:")
        for e in errs:
            print(" -", e)
        sys.exit(1)
    print("Semua cek konsistensi lolos. CATATAN: verifikasi IP aktual server tetap wajib hari pertama.")

if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else ".")
