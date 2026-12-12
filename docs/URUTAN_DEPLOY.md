# URUTAN DEPLOY RESMI (berurutan, jangan loncat)

Prasyarat : audit_vm.sh tiap VM -> catat IP aktual -> sesuaikan configs -> tools/check_configs.py PASS
VM-1      : vm1-core/install_open5gs.sh -> salin configs/*.yaml ke /etc/open5gs/ -> start_core.sh
            -> provisioning 5 subscriber -> apply_reliability.sh -> verify_core.sh PASS
JALUR-B   : ue/ueransim_dual_path.md -> UE dapat 10.45.0.x  (regresi tanpa RF)
VM-2      : vm2-upf/setup_nat_ipforward.sh (gtp5g+ogstun MTU1400+NAT) -> upf.yaml -> restart
            -> verify_upf.sh PASS -> dari UE: ping -I uesimtun0 8.8.8.8 SUKSES
VM-3      : vm3-ran/install_deps.sh (benchmark_rate bersih) -> build_srsran.sh
            -> run_gnb.sh (ARFCN 636000) -> verify_ran.sh -> attach HP/SIM fisik
PENGUKURAN: tests/v1..v7 -> v8 72 jam -> collect_evidence.sh tiap milestone -> tools/make_graphs.py

Opsional VM-1 : backup_mongodb.sh (rutin), firewall_allow.sh (bila UFW aktif)
Fallback VM-3 : configs/gnb_zmq_fallback.yaml (uji tanpa USRP, perlu srsUE dari srsRAN 4G)
