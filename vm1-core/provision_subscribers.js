// PROVISIONING SUBSCRIBER — SKEMA RESMI Open5GS v2.x (riset: misc/db/open5gs-dbctl, Agustus 2026)
// ==================================================================================================
// METODE 1 (PALING MUDAH — REKOMENDASI): pakai tool resmi open5gs-dbctl
//   sudo apt install -y git
//   git clone https://github.com/open5gs/open5gs.git && sudo cp open5gs/misc/db/open5gs-dbctl /usr/bin/
//   open5gs-dbctl add 510110000000011 <K_32HEX> <OPC_32HEX>
//   open5gs-dbctl add 510110000000020 <K> <OPC>
//   open5gs-dbctl add 510110000000030 <K> <OPC>
//   open5gs-dbctl add 510110000000040 <K> <OPC>   # wajib utk V5
//   open5gs-dbctl add 510110000000050 <K> <OPC>   # wajib utk V5
//   open5gs-dbctl static_ip 510110000000011 10.45.0.100     # (opsional) IP statis
//
// METODE 2: WebUI http://<ip-vm1>:9999 -> menu Subscriber -> + -> isi IMSI, K, OPc, AMF=8000
//           (setelah ubah profil via WebUI, restart AMF agar berlaku)
//
// METODE 3: skrip mongosh di bawah ini (skema identik dbctl resmi). Jalankan:
//   mongosh mongodb://localhost:27017/open5gs --file provision_subscribers.js
//
// ATURAN KUNCI (kesalahan fatal di dokumen dosen: blok security TIDAK ADA):
//   * K & OPc WAJIB ada dan HARUS sama dengan kredensial UE
//     - UERANSIM: bebas menentukan sendiri (32 hex), samakan di ue.yaml
//     - SysmoISIM-SJA5: baca dari kartu via pySim (python3 pySim-read.py -p0 ...), JANGAN dikarang
//   * amf default "8000"; sqn mulai 0

const subs = [
  { imsi: "510110000000011", k: "<ISI_K_32HEX>", opc: "<ISI_OPC_32HEX>", ip4: "10.45.0.100" },
  { imsi: "510110000000020", k: "<ISI_K_32HEX>", opc: "<ISI_OPC_32HEX>", ip4: null },
  { imsi: "510110000000030", k: "<ISI_K_32HEX>", opc: "<ISI_OPC_32HEX>", ip4: null },
  { imsi: "510110000000040", k: "<ISI_K_32HEX>", opc: "<ISI_OPC_32HEX>", ip4: null },   // V5 multi-UE
  { imsi: "510110000000050", k: "<ISI_K_32HEX>", opc: "<ISI_OPC_32HEX>", ip4: null },   // V5 multi-UE
];

subs.forEach(s => {
  const session = {
    name: "internet",
    type: NumberInt(3),            // 3 = IPv4v6 (dbctl resmi memakai 3)
    qos: {
      index: NumberInt(9),
      arp: {
        priority_level: NumberInt(8),
        pre_emption_capability: NumberInt(1),
        pre_emption_vulnerability: NumberInt(2),
      },
    },
    ambr: {
      downlink: { value: NumberInt(1000000000), unit: NumberInt(0) }, // 1 Gbps
      uplink:   { value: NumberInt(1000000000), unit: NumberInt(0) },
    },
    pcc_rule: [],
  };
  if (s.ip4) session.ue = { ipv4: s.ip4 };

  db.subscribers.insertOne({
    _id: new ObjectId(),
    schema_version: NumberInt(1),
    imsi: s.imsi,
    msisdn: [],
    imeisv: [],
    mme_host: [],
    mm_realm: [],
    purge_flag: [],
    slice: [ { sst: NumberInt(1), default_indicator: true,
               session: [ Object.assign({ _id: new ObjectId() }, session) ],
               _id: new ObjectId() } ],
    security: { k: s.k, op: null, opc: s.opc, amf: "8000" },   // <- BLOK YANG HILANG DI DOKUMEN DOSEN
    ambr: { downlink: { value: NumberInt(1000000000), unit: NumberInt(0) },
            uplink:   { value: NumberInt(1000000000), unit: NumberInt(0) } },
    access_restriction_data: 32,
    network_access_mode: 0,
    subscriber_status: 0,
    operator_determined_barring: 0,
    subscribed_rau_tau_timer: 12,
    __v: 0,
  });
});

print("=== Total subscriber:", db.subscribers.countDocuments({}), "===");
db.subscribers.find({}, { _id: 0, imsi: 1, "security.k": 1, "security.opc": 1,
                          "slice.session.name": 1, "slice.session.ue.ipv4": 1 }).forEach(printjson);
