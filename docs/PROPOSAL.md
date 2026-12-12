# Usulan Capstone Project (Bab I-III)

## BAB IPENDAHULUAN

### Latar Belakang

Pembelajaran teknologi komunikasi seluler modern, khususnya generasi kelima (5G), di Program Studi Teknik Elektro Universitas Udayana saat ini masih didominasi oleh pendekatan teoretis dan simulasi perangkat lunak. Pemahaman mengenai jaringan 5G hanya bertumpu pada satu mata kuliah teoretis (Sistem Komunikasi Bergerak, 3 SKS) serta kuliah tamu dari praktisi. Di sisi lain, institusi akademik umumnya sulit memperoleh akses ke infrastruktur 5G komersial milik operator karena pertimbangan keamanan informasi. Kondisi ini bermuara pada kesenjangan kompetensi (skill gap) yang signifikan pada lulusan.

Teknologi komunikasi bergerak generasi kelima (fifth generation, 5G) yang dibakukan oleh 3rd Generation Partnership Project (3GPP) membawa perubahan mendasar dalam cara jaringan seluler dibangun. Pada arsitektur 5G System, bidang kendali (control plane) dipisahkan dari bidang pengguna (user plane), dan komunikasi antarfungsi jaringan dilakukan melalui antarmuka berbasis layanan (3GPP, 2026a). Rancangan ini menuntut lulusan bidang telekomunikasi tidak hanya memahami konsep, tetapi juga mampu membangun, menelusuri gangguan, dan mengoptimalkan sistem terdistribusi yang terdiri atas banyak fungsi jaringan. Kebutuhan akan pengalaman langsung tersebut sejalan dengan pembahasan mengenai pendidikan berbasis 5G yang menyoroti teknologi pendukung, tantangan, dan solusinya (Kizilkaya et al., 2021).

Kesenjangan antara yang diajarkan di kampus dengan yang dibutuhkan industri ini merupakan masalah klasik dalam pendidikan engineering. Ekosistem open-source dalam domain 5G telah mengalami perkembangan pesat, di mana integrasi komponen seperti Open5GS (5G Core), srsRAN (Radio Access Network), dan perangkat keras SDR USRP terbukti mampu membentuk jaringan 5G Standalone (SA) end-to-end yang fungsional (Popa et al., 2026). Fleksibilitas dan akses terbuka terhadap konfigurasi parameter internal menjadikan ekosistem ini sesuai untuk lingkungan riset dan pembelajaran, karena memungkinkan peneliti serta mahasiswa melakukan eksperimen jaringan beyond-5G (B5G) (Popa et al., 2026) dan mereplikasi pengujian secara terkontrol (Mukute et al., 2024). Program studi belum memiliki sistem 5G fisik yang memungkinkan mahasiswa menjalankan prosedur inti jaringan 5G secara langsung, seperti registrasi dan otentikasi pelanggan, pembentukan sesi data, hingga pengukuran unjuk kerja pada perangkat nyata. Hasil kuesioner awal terhadap 15 mahasiswa angkatan 2023 dan 2024 yang disebarkan sejak 10 Oktober 2026 memperlihatkan bahwa 86,7% responden menilai pembelajaran jaringan saat ini didominasi pendekatan teoretis dan simulasi, sedangkan 80% responden merasa kurang percaya diri apabila diminta mengonfigurasi atau menelusuri gangguan pada perangkat jaringan secara langsung. Sebanyak 80% responden juga menyatakan bahwa pengadaan fasilitas testbed 5G mandiri di lingkungan program studi merupakan kebutuhan yang mendesak hingga sangat mendesak.

Universitas Udayana telah memiliki infrastruktur teknologi informasi dan komunikasi (TIK) yang cukup baik, antara lain backbone serat optik antargedung, managed switch Gigabit, dan access point yang mendukung standar Wi-Fi 6. Namun, kualitas layanan nirkabel belum merata, khususnya di ruang kuliah. Pengukuran penulis pada 21 Oktober 2026 sekitar pukul 13.38 WITA di Taman Internet Elektro (Gambar 1.1) memperlihatkan kuat sinyal (received signal strength indicator, RSSI) access point yang tersambung pada pita 5 GHz sebesar -81 dBm, sedangkan access point lain pada pita tersebut terbaca antara -68 dan -79 dBm. Nilai RSSI berubah antarpembaruan pemindaian. Pada pita 2,4 GHz terdeteksi 25 access point (Gambar 1.2). Uji iperf3 dengan protokol TCP selama 30 detik tidak selesai: sisi pengirim mencatat 5,75 MB (setara 1,61 Mbps), tetapi sisi penerima mencatat 0 byte dan uji berakhir dengan galat broken pipe (Gambar 1.3). Uji ulang memberikan hasil serupa dan penyebabnya belum diketahui. Uji UDP selama 30 detik menghasilkan laju terima 9,33 Mbps dengan jitter 0,381 ms dan kehilangan 9 dari 24.658 datagram atau 0,036% (Gambar 1.4). Server iperf3 berada pada jaringan lokal yang sama. Uji ping 100 paket ke alamat 192.168.0.1 pada jaringan lokal kampus menghasilkan RTT rata-rata 49 ms, median 6 ms, dan maksimum 611 ms; 13 paket melebihi 100 ms dan tidak ada paket yang hilang. Dengan demikian, latensi umumnya rendah, tetapi lonjakan latensi dan uji TCP yang terhenti menunjukkan layanan yang belum konsisten pada saat pengukuran. Wi-Fi memakai mekanisme akses jamak berbasis kontensi (carrier sense multiple access with collision avoidance, CSMA/CA) (IEEE, 2021a). Selain itu, Wi-Fi tidak memperlihatkan prosedur seluler, seperti otentikasi berbasis kartu SIM, fungsi jaringan inti, serta antarmuka N2 dan N3, sehingga tidak dapat menggantikan wahana praktik teknologi seluler.

*(gambar tidak disertakan)*

*(gambar tidak disertakan)*

Gambar 1.1 Lokasi pengukuran di lingkungan Program Studi Teknik Elektro

*(gambar tidak disertakan)*

*(gambar tidak disertakan)*

Gambar 1.2 Nilai RSSI dan Kondisi pita di frekuensi Wi-Fi 2,4 GHz dan 5 GHz

*(gambar tidak disertakan)*

Gambar 1.3 Hasil uji iperf3 TCP yang tidak selesai

*(gambar tidak disertakan)*

Gambar 1.4 Hasil uji iperf3 UDP

Perkembangan perangkat lunak bersumber terbuka membuka peluang untuk menjawab kedua persoalan di atas sekaligus. Dengan demikian, pembangunan jaringan seluler berskala terbatas tidak lagi berada di luar jangkauan institusi pendidikan. Berdasarkan uraian tersebut, diperlukan sebuah sistem layanan mobile broadband kampus yang dapat dioperasikan dan dipelajari langsung oleh mahasiswa Program Studi Teknik Elektro sebagai wahana pemahaman praktis teknologi seluler.

### Rumusan Masalah

Dari uraian latar belakang tersebut, masalah yang akan dijawab melalui Capstone Project ini dirumuskan sebagai berikut.

1. Bagaimana rancang bangun dan implementasi sistem layanan mobile broadband kampus pada Program Studi Teknik Elektro sebagai wahana pemahaman praktis teknologi seluler bagi mahasiswa?

2. Bagaimana mengintegrasikan jaringan inti, stasiun basis, perangkat SDR, dan perangkat pengguna sehingga layanan mobile broadband dari ujung ke ujung dapat berjalan?

3. Bagaimana unjuk kerja jaringan yang dibangun apabila diukur berdasarkan laju data, latensi, kehilangan paket, dan efisiensi spektral, jika dibandingkan dengan jaringan Wi-Fi kampus yang ada dan nilai teoretis 5G?

### Tujuan Capstone Project

Tujuan Capstone Project ini dirumuskan sebagai berikut.

1. Merancang dan membangun jaringan privat berbasis perangkat lunak jaringan inti dan perangkat lunak akses radio sebagai sistem layanan mobile broadband kampus pada Program Studi Teknik Elektro.

2. Mengintegrasikan seluruh komponen sehingga pengguna dapat melakukan registrasi, membentuk sesi data, dan mengakses jaringan eksternal melalui jaringan yang dibangun.

3. Mengukur dan memvalidasi unjuk kerja jaringan berdasarkan laju data, efisiensi spektral, latensi, dan kehilangan paket terhadap target pada rancangan pengujian (Subbab 3.7), serta membandingkan hasilnya dengan kondisi Wi-Fi kampus dan nilai teoretis 5G.

### Manfaat Capstone Project

Manfaat yang diharapkan dari Capstone Project ini diuraikan berikut ini.

Bagi program studi. Program studi memperoleh sistem jaringan yang dapat dipelajari dan dikembangkan lebih lanjut, serta memanfaatkan server dan backbone kampus untuk kebutuhan riset telekomunikasi. Purwarupa yang tervalidasi juga dapat menjadi dasar bagi mahasiswa berikutnya untuk menyusun modul praktikum.

Bagi mahasiswa. Mahasiswa dan pengguna lain, seperti laboran dan dosen, memperoleh sistem nyata yang dapat dipelajari secara langsung, sehingga pembelajaran teknologi seluler tidak terbatas pada teori dan simulasi.

Bagi pengelola infrastruktur kampus. Pengelola memperoleh dokumentasi arsitektur dan konfigurasi yang dapat dijadikan acuan pengembangan layanan jaringan privat di kemudian hari.

Bagi masyarakat ilmiah. Dokumentasi implementasi, termasuk kendala teknis dan batasan yang ditemui, dapat direplikasi oleh institusi pendidikan lain yang memiliki sumber daya terbatas.

### Batasan Capstone Project

Agar hasil yang diperoleh realistis dan dapat diterapkan, Capstone Project ini dibatasi oleh hal-hal berikut.

1. Lingkup layanan dibatasi pada layanan pita lebar seluler standar (mobile broadband). Pengerjaan tidak mencakup komputasi tepi (multi-access edge computing), pengirisan jaringan (network slicing), fitur RAN tingkat lanjut seperti beamforming dan MIMO precoding, serta pengujian perpindahan sel antarlokasi (inter-site handover). Pengerjaan dibatasi sampai tahap rancang bangun, yaitu terbangunnya komunikasi 5G SA bersumber terbuka yang dapat diuji.

2. Perangkat pengguna berupa smartphone 5G komersial dengan jumlah terbatas, modem 5G sebagai alternatif apabila smartphone tidak kompatibel, serta perangkat pengguna berbasis perangkat lunak (UERANSIM) sebagai jalur cadangan dan untuk pengujian banyak perangkat.

3. Pengujian dilakukan di dalam ruangan dengan penguatan pancar (Tx gain) diatur serendah mungkin sehingga cakupan sinyal terbatas pada area pengujian di Kampus Bukit Jimbaran. Bentuk izin penggunaan pita 3,5 GHz untuk pengujian dikonfirmasi bersama pembimbing sebelum pemancaran dilakukan. Apabila daya pancar minimum masih menghasilkan cakupan melebihi area pengujian, atenuator RF dipasang pada port pemancar SDR untuk meredam daya keluaran.

4. Perangkat lunak yang digunakan seluruhnya bersumber terbuka sehingga tidak memerlukan lisensi perangkat lunak berbayar.

5. Purwarupa hanya dioperasikan di lingkungan kampus dengan daya pancar rendah dan memperhatikan batas aman paparan radiasi frekuensi radio.

6. Luaran proyek berupa purwarupa jaringan beserta dokumentasi arsitektur, konfigurasi, dan prosedur penggelaran. Modul praktikum dan buku panduan operasional tidak disusun pada proyek ini; purwarupa yang tervalidasi dapat menjadi dasar penyusunannya pada tugas akhir berikutnya.

7. Pelaksanaan dibatasi oleh rentang waktu dua semester akademik.

### Pola Capstone Project

Capstone Project ini termasuk kategori Pengembangan Perangkat Lunak dan Sistem Tertanam, karena sistem yang dibangun berupa jaringan seluler berbasis perangkat lunak bersumber terbuka yang dijalankan pada mesin virtual, komputer stasiun basis, dan perangkat radio terdefinisi perangkat lunak, dengan luaran berupa purwarupa jaringan 5G privat yang dapat digelar ulang, disertai dokumentasi penggelaran dan lumbung kode konfigurasi.

Pola pengerjaan Capstone Project ini ditunjukkan pada Gambar 1.5. Gambar tersebut memuat judul, lingkup, pembagian pekerjaan kepada tiga anggota kelompok berdasarkan bagian sistem, perangkat dan metode pada setiap bagian, serta luaran akhir.

*(gambar tidak disertakan)*

Gambar 1.5 Pola pengerjaan Capstone Project

Lingkup pada Gambar 1.5 membatasi pekerjaan pada rancang bangun jaringan 5G SA privat bersumber terbuka pada pita n78 dengan lebar pita 20 MHz. Jaringan inti ditempatkan pada server di Kampus Sudirman, sedangkan pengujian radio dilakukan di Kampus Bukit Jimbaran. Komputasi tepi, pengirisan jaringan, perpindahan sel, dan modul praktikum tidak termasuk lingkup, sesuai batasan pada Subbab 1.5.

Bagian jaringan inti dan manajemen pelanggan dikerjakan oleh Anggota A pada VM-1. Pada bagian ini, fungsi bidang kendali Open5GS dipasang dengan arsitektur berbasis layanan, data pelanggan dan kredensial kartu SIM disimpan pada basis data, serta alur persinyalan registrasi dan pembentukan sesi data ditelusuri. Luarannya adalah fungsi jaringan inti yang berjalan, data pelanggan yang tersedia, serta registrasi dan otentikasi perangkat pengguna yang berhasil.

Bagian bidang pengguna dan konektivitas data dikerjakan oleh Anggota B pada VM-2. Bagian ini mencakup pemisahan bidang pengguna melalui UPF, terowongan data GTP-U, translasi alamat menuju jaringan eksternal, dan server DNS bagi perangkat pengguna, serta penelusuran alur lalu lintas data dua arah. Luarannya adalah UPF dan translasi alamat yang berjalan sehingga perangkat pengguna dapat mengakses jaringan eksternal.

Bagian jaringan akses radio dan server pengukuran dikerjakan oleh Anggota C. Di Kampus Bukit Jimbaran, stasiun basis srsRAN dijalankan pada komputer Linux fisik yang terhubung ke LibreSDR B220 Mini dengan identitas siaran sel yang disesuaikan dengan jaringan inti. Di Kampus Sudirman, VM-3 disiapkan sebagai server iperf3 dan pemantau yang terpisah dari perangkat SDR dan menjadi tujuan pengukuran unjuk kerja. Metode yang dipakai meliputi pemisahan fungsi stasiun basis secara logis, modulasi dan transmisi sinyal radio, penelusuran alur konektivitas perangkat pengguna, serta pengukuran unjuk kerja ke VM-3. Luarannya adalah stasiun basis yang terhubung ke jaringan inti, perangkat pengguna yang dapat tersambung, dan server pengukuran yang siap dipakai.

Ketiga bagian tersebut diintegrasikan menjadi satu purwarupa jaringan seluler 5G privat beserta dokumentasi penggelaran dan lumbung kode konfigurasi. Seluruh anggota bersama-sama bertanggung jawab atas pengujian unjuk kerja dan penyusunan laporan.

## BAB IITINJAUAN PUSTAKA

### Tinjauan Mutakhir

Enam penelitian terdahulu yang berkaitan langsung dengan rancangan sistem ini dirangkum pada paragraf berikut, masing-masing beserta kontribusi dan keterbatasannya.

Ferguson et al. (2025) dari University of Edinburgh membangun Campus5G, yaitu testbed 5G privat berbasis Open RAN berskala kampus. Sistem tersebut memakai srsRAN sebagai jaringan akses tervirtualisasi dan Open5GS sebagai jaringan inti, dengan unit radio komersial pada pita n77 berlebar pita 100 MHz dan konfigurasi antena 4×4. Penelitian ini menunjukkan bahwa arsitektur bersumber terbuka layak diterapkan pada skala kampus, tetapi perangkat radio yang digunakan berkelas komersial sehingga belum menggambarkan kondisi institusi yang hanya memiliki perangkat SDR kelas penelitian.

Popa et al. (2026) membangun testbed 5G SA privat untuk validasi aplikasi beyond-5G menggunakan Open5GS, srsRAN, SDR USRP N310, kartu SIM terprogram, dan CPE 5G komersial sebagai perangkat pengguna, yang ditempatkan pada ruang semi-anekoik. Validasi mencakup registrasi pelanggan, otentikasi, pembentukan sesi PDU, dan konektivitas data eksternal, kemudian unjuk kerja dievaluasi melalui laju data, block error rate, MCS, dan log gNB pada beberapa konfigurasi antena. Penelitian ini memiliki susunan komponen yang paling mirip dengan Capstone Project ini, tetapi memakai SDR kelas N-series dan kondisi pengukuran terkendali, sedangkan Capstone Project ini memakai SDR USB yang lebih terjangkau dan mengaitkan hasilnya dengan kebutuhan pembelajaran.

Nurakhov dan Marlambekov (2025) membangun testbed 5G SA yang dapat direproduksi dengan Open5GS dan srsRAN, serta menggantikan antarmuka radio dengan emulasi berbasis pustaka pesan ZeroMQ. Laju data arah turun yang dilaporkan, yaitu sekitar 847 Mbps, diperoleh pada jalur perangkat lunak tanpa perangkat radio sehingga tidak dapat dibandingkan dengan capaian pada antarmuka radio nyata. Kontribusi utamanya terletak pada pembuktian bahwa seluruh tumpukan perangkat lunak dapat direproduksi.

Stoian et al. (2026) membandingkan dua testbed 5G SA, yaitu prototipe berbasis SDR USRP B210 dengan srsRAN dan sistem komersial berbasis unit radio Benetel RAN550 dengan platform vBBU Accelleran, yang keduanya memakai Open5GS sebagai jaringan inti dan diukur dengan telepon seluler komersial. Penelitian ini menilai laju data dan latensi serta pertukaran antara biaya, portabilitas, dan skalabilitas antara prototipe SDR dan penggelaran komersial. Hasilnya mendukung pemilihan SDR dan perangkat lunak bersumber terbuka pada Capstone Project ini untuk skala kecil, sekaligus menunjukkan bahwa capaian prototipe SDR perlu dibaca sebagai batas kemampuan perangkat riset, bukan setara jaringan komersial.

Penelitian desain testbed 5G SA oleh Pineda et al. (2023) mengembangkan jaringan privat menggunakan Open5GS sebagai inti dan UERANSIM sebagai emulator User Equipment (UE) dan stasiun basis (gNB). Walaupun sistem ini berhasil membuktikan kelayakan rekayasa berbasis open-source dengan kinerja yang sangat tinggi secara perangkat lunak, sistem tersebut murni merupakan emulasi atau simulasi di dalam mesin virtual tanpa melibatkan perangkat keras pemancar radio (SDR) secara fisik maupun smartphone komersial. Ketiadaan lapisan radio fisik ini menjadikannya kurang ideal sebagai wahana praktik troubleshooting jaringan nirkabel di dunia nyata.

Rafi et al. (2025) melakukan analisis kinerja dan pengujian jaringan 5G Non-Standalone (NSA) komersial. Meskipun pengujian ini membuktikan tingginya throughput dan keandalan data jaringan NSA di area publik (mencapai ratusan Mbps tanpa packet loss), arsitektur NSA masih menumpangkan antarmuka radio 5G di atas jaringan inti 4G (Evolved Packet Core, EPC) yang lama. Oleh karena itu, pendekatan NSA seperti ini tidak mampu memfasilitasi kebutuhan pembelajaran mahasiswa terkait Service-Based Architecture (SBA) khas jaringan inti 5G murni yang dibutuhkan industri saat ini.

Perbandingan keenam penelitian tersebut dengan Capstone Project ini berdasarkan arsitektur jaringan, penggunaan perangkat radio fisik, pengujian dengan smartphone, dan lingkungan pengujian disajikan pada Tabel D.1 (Lampiran D). Berdasarkan perbandingan tersebut, posisi Capstone Project ini dapat diringkas sebagai berikut. Rangkaian penelitian di atas membuktikan bahwa jaringan 5G bersumber terbuka layak dibangun. Meskipun demikian, terdapat beberapa hal yang belum dijawab secara bersamaan. Pertama, penelitian yang menggunakan perangkat radio komersial belum mencerminkan kondisi institusi pendidikan dengan anggaran terbatas. Kedua, penelitian yang ditinjau belum membandingkan secara langsung jaringan 5G privat yang dibangun dengan jaringan Wi-Fi kampus pada lokasi yang sama. Ketiga, dokumentasi implementasi yang ditujukan sebagai wahana pembelajaran pada perguruan tinggi di Indonesia masih terbatas. Capstone Project ini diarahkan untuk mengisi ketiga hal tersebut melalui pembangunan jaringan 5G privat pada perangkat SDR kelas penelitian, pengukuran kondisi Wi-Fi kampus sebagai pembanding, serta dokumentasi arsitektur, konfigurasi, dan prosedur penggelaran yang dapat direproduksi. Purwarupa yang tervalidasi dapat menjadi dasar bagi mahasiswa berikutnya untuk menyusun modul praktikum, yang berada di luar lingkup Capstone Project ini.

### Landasan Teoritis

Landasan teoretis berikut disusun untuk menjelaskan konsep yang menjadi dasar perancangan, implementasi, dan pengujian jaringan.

#### 2.2.1 Teknologi Jaringan Seluler 5G

Standar jaringan seluler generasi kelima (5G) yang ditetapkan oleh 3GPP (3rd Generation Partnership Project) mendefinisikan dua jalur implementasi utama dalam penggelaran arsitekturnya, yaitu mode Non-Standalone (NSA) dan mode Standalone (SA). Sub-bab ini menguraikan karakteristik, arsitektur dasar, serta perbedaan fundamental dari kedua mode operasional tersebut. Pemahaman yang komprehensif mengenai kedua pendekatan ini menjadi landasan teoretis yang esensial untuk mengevaluasi dan menetapkan rancangan topologi jaringan yang paling sesuai dengan tujuan rekayasa pada proyek ini.

2.2.1.1 Arsitektur 5G Non-Standalone

![gambar 8](gambar/g08.png)

Gambar 2.1 Arsitektur sistem 5G Non-Standalone

(Sumber: diolah dari 3GPP, 2026j)

Dalam arsitektur 5G NSA seperti ditunjukkan pada Gambar 2.1, pemancar radio 5G tidak berdiri secara mandiri, melainkan mengandalkan jaringan inti 4G LTE (Evolved Packet Core, EPC) sebagai jangkar kendali utama (LTE-anchored) (Nurakhov & Marlambekov, 2025). Perangkat pengguna (User Equipment, UE) melakukan akses awal (initial access) serta menjalankan prosedur persinyalan Non-Access Stratum (NAS) seperti manajemen mobilitas dan manajemen sesi melalui radio 4G LTE (E-UTRA) yang terhubung langsung ke EPC (3GPP, 2026j).

Penerapan 5G NSA ini umumnya diwujudkan melalui mekanisme E-UTRA-NR Dual Connectivity (EN-DC), di mana perangkat terhubung secara bersamaan ke pemancar 4G LTE dan 5G NR. Dalam skema ini, pemancar 4G LTE bertindak sebagai Master Node (MN) yang memegang kendali sinyal dan kontrol mobilitas, sedangkan pemancar 5G NR (gNB) berfungsi sebagai Secondary Node (SN) yang bertugas menambahkan kapasitas lalu lintas dan throughput data bagi pengguna.

2.2.1.2 Arsitektur 5G Standalone

![gambar 9](gambar/g09.png)

Gambar 2.2 Arsitektur sistem 5G Standalone

(Sumber: diadaptasi dari 3GPP, 2026a)

5G Standalone (SA) merupakan arsitektur jaringan 5G murni yang beroperasi secara mandiri tanpa mengandalkan jaringan inti 4G LTE (Evolved Packet Core) sebagai jangkar kendali (Popa et al., 2026). Dalam arsitektur ini, stasiun pemancar 5G New Radio (gNB) terhubung langsung ke jaringan inti khusus 5G (5G Core Network). Jaringan 5GC mengadopsi Service-Based Architecture (SBA) berkonsep cloud-native berbasis layanan mikro, di mana fungsi-fungsi jaringan (Network Functions) saling berkomunikasi melalui Service-Based Interface (SBI) (Mukute et al., 2024). Selain itu, 5G SA menerapkan pemisahan kendali dan alur data (Control and User Plane Separation) secara tegas, yang memungkinkan skala performa throughput data dan persinyalan disesuaikan secara fleksibel dan independen.

Pengelolaan operasional 5G SA didistribusikan ke berbagai entitas NF modular di dalam jaringan inti. Entitas Access and Mobility Management Function (AMF) menangani registrasi perangkat pengguna (User Equipment, UE), kontrol akses, mobilitas, dan persinyalan NAS. Manajemen sesi PDU dan alokasi IP dikendalikan oleh Session Management Function (SMF), sedangkan User Plane Function (UPF) memproses dan meneruskan paket data pengguna ke jaringan data eksternal. Proses ini didukung oleh Authentication Server Function (AUSF) dan Unified Data Management (UDM) untuk autentikasi dan basis data pelanggan, Network Repository Function (NRF) untuk penemuan layanan NF secara otomatis, serta Network Slice Selection Function (NSSF). Komunikasi antar elemen ini dihubungkan melalui antarmuka terstandar, seperti N1 (UE-AMF), N2 (gNB-AMF), N3 (gNB-UPF), N4 (SMF-UPF), dan N6 (UPF-Data Network) (3GPP, 2026a). Fungsi jaringan inti yang digunakan dirangkum pada Tabel 2.1.

2.2.1.3 Identitas dan Kartu Pelanggan

Identitas pelanggan disimpan pada kartu pelanggan bersama kunci rahasia dan kunci operator, sedangkan data yang sama harus tersimpan pada basis data jaringan. Kesesuaian kunci pada kartu dan basis data merupakan prasyarat keberhasilan otentikasi (3GPP, 2026d). Pada pengujian dengan smartphone digunakan kartu SIM terprogram yang dapat diisi parameter jaringan privat, misalnya sysmoISIM, beserta perangkat pemrogramnya.

#### 2.2.2 Perangkat Lunak Jaringan Inti

Jaringan inti 5G SA menganut arsitektur berbasis layanan (service-based architecture, SBA). Setiap fungsi jaringan menyediakan layanannya melalui antarmuka terbuka yang dapat dipanggil fungsi lain (3GPP, 2026a). Komunikasi antarfungsi memakai protokol HTTP/2 dengan pertukaran data berformat JSON. Fungsi network repository function (NRF) berperan sebagai direktori. Setiap fungsi mendaftarkan diri kepada NRF saat dijalankan dan menemukan fungsi lain melalui proses penemuan layanan. Akibatnya, urutan penyalaan fungsi menjadi penting karena NRF harus aktif lebih dahulu sebelum fungsi lain dapat mendaftar.

Tabel 2.1 Fungsi jaringan inti 5G yang digunakan

(Sumber: diolah dari 3GPP, 2026a)

| Fungsi | Peran utama | Antarmuka utama |
|---|---|---|
| AMF (access and mobility management function) | Menangani registrasi, otentikasi, dan manajemen mobilitas; menjadi titik akhir bidang kendali dari jaringan akses | N1 ke perangkat, N2 ke stasiun basis |
| SMF (session management function) | Membentuk, memelihara, dan melepas sesi data; mengalokasikan alamat perangkat; mengendalikan UPF | N4 ke UPF |
| UPF (user plane function) | Meneruskan paket data pengguna, melakukan enkapsulasi terowongan, dan menjadi titik sambung ke jaringan data | N3 dari stasiun basis, N6 ke jaringan data |
| AUSF (authentication server function) | Melaksanakan prosedur otentikasi perangkat | Berbasis layanan |
| UDM (unified data management) dan UDR (unified data repository) | Mengelola dan menyimpan data pelanggan serta membangkitkan bahan otentikasi | Berbasis layanan |
| NRF (network repository function) | Direktori pendaftaran dan penemuan layanan antarfungsi | Berbasis layanan |
| PCF, NSSF, BSF, dan SCP | Kebijakan, pemilihan irisan jaringan, pengikatan sesi kebijakan, dan perantara komunikasi antarfungsi | Berbasis layanan |

Prosedur registrasi menuntut NRF, AMF, AUSF, UDM, dan UDR berjalan bersamaan. Kegagalan salah satu fungsi menghentikan prosedur registrasi secara keseluruhan. Hubungan antarfungsi tersebut dengan perangkat pengguna, stasiun basis, dan jaringan data digambarkan pada Gambar 2.2.

Arsitektur keamanan 5G menetapkan bahwa identitas tetap pelanggan tidak boleh dikirim dalam bentuk terbuka melalui antarmuka radio, melainkan dalam bentuk tersembunyi yang dibangkitkan dengan kriptografi kunci publik. Otentikasi bersifat timbal balik, yaitu jaringan memverifikasi perangkat dan perangkat memverifikasi jaringan, menggunakan kunci rahasia yang tersimpan pada kartu pelanggan dan basis data jaringan, dengan prosedur yang dikenal sebagai 5G-AKA (3GPP, 2026d). Dari prosedur tersebut diturunkan hierarki kunci untuk melindungi kerahasiaan dan keutuhan pesan. Ketidaksesuaian kunci antara kartu pelanggan dan basis data menyebabkan kegagalan otentikasi yang gejalanya menyerupai gangguan radio, sehingga sering menyulitkan diagnosis.

2.2.2.1 Open5GS

*(gambar tidak disertakan)*

Gambar 2.3 Open5GS

(Sumber: Open5GS, n.d.)

Open5GS (Gambar 2.3) merupakan implementasi bersumber terbuka jaringan inti generasi keempat dan kelima yang mencakup seluruh fungsi pada mode SA, memakai basis data MongoDB untuk data pelanggan, dan menyediakan antarmuka web untuk penyediaan pelanggan (Open5GS, n.d.). Setiap fungsi berjalan sebagai layanan sistem dengan berkas konfigurasi tersendiri sehingga penempatan fungsi pada mesin berbeda cukup dilakukan dengan menyesuaikan alamat pada berkas konfigurasi. Untuk kebutuhan pengoperasian minimum, platform ini tergolong hemat sumber daya komputasi karena hanya memerlukan 1 CPU, 4 GB RAM, dan 20 GB HDD (Mamushiane et al., 2023). Dalam pengujian benchmarking persinyalan control plane, Open5GS mencatatkan performa terbaik dan latensi pemrosesan registrasi User Equipment (UE) yang paling cepat. Efisiensi ini didukung oleh penggunaan system call kernel Linux yang optimal melalui mekanisme I/O multiplexing (terutama poll) serta tingkat perebutan kunci memori (futex contention) yang rendah (Mukute et al., 2024). Dilengkapi dengan antarmuka pengguna berbasis web yang memudahkan manajemen akun, Open5GS menjadi pilihan paling stabil untuk penggelaran Private 5G atau Non-Public Networks (NPN) dan laboratorium riset berbasis perangkat keras SDR.

2.2.2.2 free5GC

*(gambar tidak disertakan)*

Gambar 2.4 free5GC

(Sumber: free5GC, n.d.)

free5GC (Gambar 2.4) dirancang berarsitektur cloud-native berbasis layanan mikro sesuai Service-Based Architecture (SBA) dengan menggunakan bahasa pemrograman Go (Golang) dan mematuhi standar 3GPP Release 15. Kebutuhan sistem minimumnya meliputi 1 CPU, 4 GB RAM, dan 30 GB HDD dengan MongoDB sebagai basis data (Mamushiane et al., 2023). Dari segi performa control plane, free5GC berada pada tingkat menengah di bawah Open5GS. Pengujian panggilan sistem kernel menunjukkan bahwa free5GC menyumbang sekitar 90% dari seluruh panggilan futex pada ketiga jaringan inti yang diuji, yang menandakan adanya hambatan akibat perebutan akses memori bersama (lock contention) antar-ulir (threads) saat beban traffic meningkat. Selain itu, frekuensi panggilan penundaan nanosleep meningkat secara linier seiring bertambahnya jumlah UE yang diregistrasi, dan free5GC masih memakai panggilan sched_yield yang umumnya tidak diperlukan pada Linux (Mukute et al., 2024). Meskipun demikian, free5GC sangat populer digunakan untuk penelitian akademis terkait network slicing, eksplorasi antarmuka SBI, dan arsitektur layanan mikro.

2.2.2.3 OpenAirInterface 5G Core (OAI 5GC)

*(gambar tidak disertakan)*

Gambar 2.5 OAI 5GC

(Sumber: OpenAirInterface Software Alliance, n.d.)

OpenAirInterface 5G Core (OAI 5GC) pada Gambar 2.5 dibangun menggunakan bahasa pemrograman C++ dan C, mendukung spesifikasi 3GPP Release 16, serta mengandalkan basis data MySQL (Mukute et al., 2024). Persyaratan perangkat keras minimumnya sedikit lebih tinggi dari platform lain, yaitu membutuhkan 2 CPU, 4 GB RAM, dan 40 GB HDD (Mamushiane et al., 2023). Berdasarkan hasil pengujian macro-benchmarking, OAI 5GC mencatatkan latensi registrasi persinyalan yang paling tinggi (Mukute et al., 2024). Hal ini disebabkan oleh keterbatasan platform dalam memanfaatkan I/O multiplexing non-blocking, sehingga sistem lebih banyak menggunakan panggilan blocking read dan write yang memicu penundaan pemrosesan pada kernel Linux. Kendati demikian, keunggulan utama OAI 5GC terletak pada integrasi penuhnya dengan ekosistem OAI-RAN, yang memungkinkan pengujian dan eksperimen jaringan end-to-end secara menyeluruh di bawah satu kerangka kerja perangkat lunak yang fleksibel.

#### 2.2.3 Perangkat Lunak Akses Radio (RAN)

Stasiun basis (gNodeB) menghubungkan perangkat pengguna dengan jaringan inti. Fungsinya meliputi pengelolaan sumber daya radio, penjadwalan transmisi, adaptasi modulasi dan pengkodean, serta penerusan bidang pengguna. Berbeda dengan jaringan berbasis kontensi, penjadwalan pada stasiun basis bersifat terpusat sehingga setiap perangkat memperoleh alokasi sumber daya waktu dan frekuensi yang ditetapkan penjadwal. Wi-Fi 6 (IEEE 802.11ax) juga menyediakan akses terjadwal berbasis OFDMA yang diatur oleh access point (IEEE, 2021b). Oleh karena itu, perbedaan yang ditonjolkan pada Capstone Project ini bukan semata-mata mekanisme penjadwalan, melainkan prosedur seluler yang dapat diamati, seperti registrasi berbasis kartu SIM, otentikasi oleh jaringan inti, dan pemisahan bidang kendali dari bidang pengguna.

Radio baru 5G (new radio, NR) mendukung beberapa numerologi dengan jarak subpembawa sebesar 15 kHz dikalikan 2 pangkat indeks numerologi (3GPP, 2026f). Semakin besar indeks, semakin lebar jarak subpembawa dan semakin pendek durasi satu slot. Sumber daya radio dialokasikan dalam blok sumber daya (resource block, RB) yang masing-masing mencakup 12 subpembawa berdekatan. Pada lebar pita 20 MHz dengan jarak subpembawa 30 kHz, jumlah RB yang tersedia sebanyak 51 (3GPP, 2026e). Pada pita menengah, arah turun dan arah naik berbagi kanal yang sama dan dibedakan berdasarkan waktu. Pola yang berorientasi arah turun mengalokasikan lebih banyak slot untuk arah turun sehingga laju data arah turun meningkat dengan konsekuensi laju data arah naik menurun. Pola dupleks merupakan keputusan rancangan yang berpengaruh langsung pada hasil pengujian sehingga dicatat sebagai variabel kontrol.

Laju data yang dapat dicapai bergantung pada indeks modulasi dan pengkodean (modulation and coding scheme, MCS) yang dipilih penjadwal berdasarkan laporan kualitas kanal dari perangkat (3GPP, 2026g). Orde modulasi menentukan jumlah bit per simbol, yaitu 2 bit untuk QPSK, 4 bit untuk 16-QAM, 6 bit untuk 64-QAM, dan 8 bit untuk 256-QAM. Orde yang lebih tinggi menaikkan laju data tetapi menuntut kualitas kanal yang lebih baik. Penggunaan beberapa antena pancar dan terima dapat mengirim beberapa aliran data paralel pada sumber daya yang sama (penggandaan ruang), tetapi peningkatan tersebut tidak otomatis tercapai karena bergantung pada keragaman ruang kanal dan dukungan perangkat pengguna.

2.2.3.1 OpenAirInterface (OAI-RAN)

*(gambar tidak disertakan)*

Gambar 2.6 OAI-RAN

(Sumber: OpenAirInterface Software Alliance, n.d.)

OpenAirInterface (OAI-RAN) pada Gambar 2.6 adalah platform RAN open-source berlisensi OAI Public License yang menyediakan dukungan protokol 3GPP paling luas, mencakup pita frekuensi FR1 (sub-6 GHz) dan FR2 (mmWave) dengan Sub-Carrier Spacing (SCS) hingga 120 kHz (Mamushiane et al., 2023). OAI-RAN mengimplementasikan seluruh lapisan protocol stack secara penuh dan mendukung konfigurasi antena SISO serta MIMO. Dalam pengujian tertentu dengan parameter yang dioptimalkan, OAI mampu mencapai throughput hingga 1 Gbps DL dengan latensi RTT yang rendah. Kendati demikian, OAI-RAN memiliki tingkat kompleksitas konfigurasi sistem yang tinggi, terutama ketika diintegrasikan dengan pemrosesan radio real-time (Mamushiane et al., 2023).

2.2.3.2 srsRAN

*(gambar tidak disertakan)*

Gambar 2.7 srsRAN

(Sumber: srsRAN Project, n.d.)

srsRAN Project (Gambar 2.7) merupakan implementasi bersumber terbuka stasiun basis 5G yang dapat berjalan di atas perangkat SDR, dikonfigurasi melalui berkas berformat YAML yang memuat parameter jaringan inti, perangkat radio, dan sel (srsRAN Project, n.d.). srsRAN berlisensi GNU AGPLv3 dan ditulis dalam bahasa C dan C++. Perangkat lunak ini mendukung penggelaran berbasis Split-8 menggunakan perangkat SDR USRP maupun O-RAN Split-7.2 melalui proyek srsRAN Project (Zhou et al., 2025). Keunggulan utama srsRAN terletak pada dokumentasi yang sangat baik, kode yang modular, serta proses penggelaran yang cepat dan relatif mudah dibandingkan platform open-source lainnya. Pada pengujian dengan USRP B210 berlebar pita 20 MHz dan smartphone komersial, srsRAN mencatat laju data arah turun rata-rata 28 Mbps (Stoian et al., 2026). Dengan USRP N310 di dalam ruang semi-anekoik pada pita n78, laju data arah turun maksimum mencapai sekitar 92 Mbps pada konfigurasi antena 1×1 dan 192 Mbps pada 4×4 (Popa et al., 2026).

#### 2.2.4 Software-Defined Radio (SDR)

Software-Defined Radio memindahkan sebagian besar pemrosesan sinyal dari perangkat keras khusus ke perangkat lunak pada prosesor umum, sedangkan perangkat keras menangani penguatan, penapisan, konversi frekuensi, dan konversi analog-digital (Akeela & Dezfouli, 2018). Keleluasaan ini memungkinkan parameter seperti frekuensi tengah dan lebar pita diubah tanpa mengganti perangkat keras, tetapi konsekuensinya beban pemrosesan berpindah ke prosesor induk. Kekurangan sumber daya prosesor tampak sebagai kegagalan memenuhi tenggat pemrosesan sinyal, yang pada jaringan seluler berwujud penurunan laju data atau putusnya sambungan.

2.2.4.1 LibreSDR B220 Mini

*(gambar tidak disertakan)*

(a)

![gambar 16](gambar/g16.jpg)

(b)

Gambar 2.8 a) Papan LibreSDR B220 Mini dan b) susunannya dengan komputer induk

(Sumber: a) LibreSDR, n.d.; b) diolah dari Analog Devices, n.d.)

LibreSDR B220 Mini (Gambar 2.8) merupakan SDR berbiaya terjangkau berantarmuka USB 3.0 yang rancangannya mengacu pada USRP B210. Perangkat ini memakai transceiver AD9361 dengan dua kanal pancar dan dua kanal terima, rentang frekuensi 70 MHz hingga 6 GHz, dan lebar pita kanal hingga 56 MHz (Analog Devices, n.d.). Panduan penjual menyebutkan FPGA Artix-7 XC7A200T, antarmuka USB 3.0 Type-C, serta masukan acuan 10 MHz atau PPS (LibreSDR, n.d.). Perangkat ini dipasarkan sebagai perangkat yang kompatibel dengan pustaka UHD, tetapi lembar data resminya belum ditemukan dan laporan penggunaannya bersama srsRAN baru berupa laporan informal pengguna, belum berupa publikasi ilmiah, sehingga pengenalan perangkat oleh UHD diverifikasi lebih dahulu pada fase verifikasi perangkat. Karena memakai transceiver yang sama, unjuk kerjanya dapat diperkirakan dari USRP B210. Dengan srsRAN dan Open5GS pada pita n78 berlebar pita 20 MHz, Stoian et al. (2026) mencatat laju data arah turun rata-rata 28 Mbps (maksimum 41 Mbps), arah naik rata-rata 14,4 Mbps, dan latensi rata-rata 47,4 ms menggunakan smartphone komersial. Pada konfigurasi serupa dengan MIMO 2×2 dan modul 5G, Zhou et al. (2025) mencatat RTT rata-rata 32,87 ms untuk arsitektur Split-8. Karena seluruh pemrosesan baseband dijalankan oleh prosesor komputer induk tanpa akselerator perangkat keras, penalaan komputer induk, seperti pengaturan CPU governor pada mode performance, dianjurkan (Ettus Research, n.d.-b).

Perangkat USRP B-series memakai transceiver terintegrasi dari Analog Devices (Analog Devices, n.d.) dengan varian yang perlu dibedakan karena menentukan batas kemampuan sistem, seperti ditunjukkan Tabel 2.2.

Tabel 2.2 Perbandingan varian transceiver terintegrasi

(Sumber: Analog Devices, n.d.)

| Varian | Kanal | Rentang frekuensi | Lebar pita maksimum |
|---|---|---|---|
| AD9361 | 2 pancar, 2 terima | 70 MHz hingga 6 GHz | 56 MHz |
| AD9363 | 2 pancar, 2 terima | 325 MHz hingga 3,8 GHz | 20 MHz |
| AD9364 | 1 pancar, 1 terima | 70 MHz hingga 6 GHz | 56 MHz |

2.2.4.2 USRP N310

*(gambar tidak disertakan)*

Gambar 2.9 USRP N310

(Sumber: Ettus Research, n.d.-c)

USRP N310 (Gambar 2.9) merupakan platform SDR kelas menengah hingga tinggi (networked SDR) yang dirancang untuk eksperimen radio berkinerja tinggi pada lingkungan laboratorium maupun pengujian Over-The-Air (OTA). Perangkat ini terhubung ke komputer induk (host) menggunakan antarmuka jaringan berkecepatan tinggi 2x 10 GbE SFP+ (FPGA XG). Salah satu keunggulan teknis utama USRP N310 adalah tersedianya perangkat GPSDO (GPS-Disciplined Oscillator) terintegrasi yang menghasilkan sinyal acuan 10 MHz REF clock dan PPS, sehingga mampu menekan kesalahan frekuensi pembawa (carrier frequency error) dan frequency drift saat terhubung dengan perangkat pengguna (COTS UE) komersial. Dari sisi kapasitas radio, USRP N310 memiliki empat kanal pancar dan empat kanal terima dengan lebar pita sesaat hingga 100 MHz per kanal pada rentang 10 MHz hingga 6 GHz (Ettus Research, n.d.-c). Dengan OAI pada lebar pita 60 MHz, USRP N310 dilaporkan mencapai laju data arah turun maksimum 390 Mbps dengan RTT rata-rata sekitar 20 ms (Sahbafard et al., 2023, dalam Stoian et al., 2026).

2.2.4.3 USRP X310

*(gambar tidak disertakan)*

Gambar 2.10 USRP X310

(Sumber: Ettus Research, n.d.-d)

USRP X310 (Gambar 2.10) merupakan kategori SDR high-performance yang terhubung ke komputer induk (host) menggunakan antarmuka bus PCIe atau 10 GbE (Ettus Research, n.d.-d). Penggunaan jalur PCIe atau 10 GbE ini memungkinkan transfer data sampel I/Q berkecepatan tinggi dengan latensi antarmuka fronthaul yang jauh lebih rendah dibanding antarmuka USB. Perangkat kelas ini dilengkapi dengan dual RF chains independen, yang memberikan fleksibilitas untuk mengoperasikan dua node pemancar secara simultan pada satu unit SDR (seperti mengombinasikan pemancar 4G LTE eNodeB dan 5G NR gNodeB pada skenario 5G NSA) (Mamushiane et al., 2023). Meskipun membutuhkan investasi biaya perangkat keras dan daya komputasi server yang lebih besar, arsitektur fisik USRP X310 memberikan stabilitas koneksi radio dan kepatuhan waktu persinyalan yang lebih baik untuk pengujian jaringan privat berkapasitas tinggi.

2.2.4.4 Radio Unit Komersial

*(gambar tidak disertakan)*

*(gambar tidak disertakan)*

(b)

Gambar 2.11 a) RAN550 dan b) RAN650

(Sumber: Benetel, n.d.)

Radio Unit (RU) komersial seperti Benetel RAN550 atau RAN650 (Gambar 2.11) merupakan perangkat radio kelas industri yang dibangun menggunakan arsitektur perangkat keras khusus berbasis ASIC atau FPGA (Ferguson et al., 2025). Berbeda dengan SDR, RU komersial mematuhi standar antarmuka O-RAN Split-7.2x (eCPRI atau Open Fronthaul) secara native melalui sambungan serat optik dan umumnya memiliki sertifikasi ketahanan fisik untuk penggelaran di luar ruangan (outdoor-rated). Perangkat ini mendukung lebar pita lebar penuh hingga 100 MHz pada pita n78 serta konfigurasi antena 4×4 MIMO. Dalam pengujian laboratorium yang diintegrasikan dengan virtualized baseband software (seperti Accelleran), RU komersial Benetel RAN550 dengan perangkat lunak baseband Accelleran pada lebar pita 100 MHz mencatat laju data arah turun rata-rata 296,4 Mbps (maksimum 490 Mbps), arah naik rata-rata 32,6 Mbps, dan latensi rata-rata 43,4 ms (Stoian et al., 2026). Pada pengujian lain dengan RAN550 berlebar pita 40 MHz, RTT ujung ke ujung rata-rata sebesar 16,5 ms (median 17,7 ms, persentil ke-99 55,1 ms), sekitar separuh RTT unit radio berbasis USRP B210 pada pengujian yang sama, yaitu 32,9 ms (Zhou et al., 2025). Walaupun memiliki karakter fixed-function proprietary (sehingga fungsi Low-PHY tidak dapat dimodifikasi bebas oleh peneliti), RU komersial menawarkan kestabilan tinggi tanpa memberikan beban pemrosesan baseband tambahan pada server DU.

#### 2.2.5 Spektrum Frekuensi

Penggelaran infrastruktur jaringan bergerak seluler generasi kelima (5G) berbasis perangkat lunak menawarkan efisiensi biaya dan fleksibilitas tinggi bagi pengembangan riset akademis serta jaringan privat industri. Namun, dari sudut pandang hukum dan teknik telekomunikasi di Indonesia, setiap aktivitas transmisi nirkabel yang memancarkan gelombang elektromagnetik ke udara wajib tunduk pada kerangka hukum yang ditetapkan oleh Kementerian Komunikasi dan Digital (Komdigi), sebelumnya Kementerian Komunikasi dan Informatika. Pemahaman mendalam mengenai ketentuan perizinan spektrum frekuensi radio sangat krusial untuk memastikan pelaksanaan capstone project memenuhi standar legalitas, tidak menimbulkan gangguan radio yang merugikan (harmful interference), serta berjalan secara efisien tanpa kendala sanksi administratif.

Berdasarkan Peraturan Menteri Komunikasi dan Informatika Nomor 7 Tahun 2021 tentang Penggunaan Spektrum Frekuensi Radio, kegiatan uji coba dan riset yang tidak bersifat komersial dapat memperoleh izin penggunaan spektrum tersendiri. Ketentuan ini membuka peluang bagi perguruan tinggi untuk mencoba teknologi telekomunikasi yang belum dipakai secara luas. Sesuai Lampiran II Permenkominfo No. 2 Tahun 2023, beberapa kelompok perangkat dan pita frekuensi yang relevan untuk jaringan lokal dan capstone project meliputi:

Radio Local Area Network (RLAN):

Pita 2400 MHz hingga 2483,5 MHz: Daya pancar maksimum Effective Isotropic Radiated Power (EIRP) sebesar 500 mW (27 dBm) untuk penggunaan indoor dengan bandwidth maksimum 40 MHz.

Pita 5150 hingga 5350 MHz: Daya pancar maksimum EIRP sebesar 200 mW (23 dBm) dengan bandwidth maksimum hingga 160 MHz (khusus penggunaan indoor).

Pita 5725 hingga 5825 MHz: Daya pancar maksimum EIRP sebesar 200 mW (23 dBm) untuk indoor (bandwidth 80 MHz), atau hingga 4 Watt (36 dBm) untuk penggunaan outdoor atau backhaul dengan bandwidth 20 MHz.

International Mobile Telecommunications (IMT) Berbasis Izin Kelas :

Pita 5150 hingga 5250 MHz dan 5250 hingga 5350 MHz: Daya pancar maksimum 200 mW (23 dBm) dengan bandwidth 20 MHz (terbatas untuk indoor).

Pita 5725 hingga 5825 MHz: Daya pancar 200 mW (indoor) hingga 4 Watt (outdoor) dengan bandwidth 20 MHz.

Low Power Wide Area Network (LPWAN) dan Short Range Devices (SRD):

Pita 920 hingga 923 MHz (LoRaWAN): Daya pancar maksimum Gateway sebesar 400 mW (26 dBm) dan End Node sebesar 100 mW (20 dBm).

Pita 433,05 hingga 434,79 MHz: Daya pancar maksimum 16,4 mW (12,15 dBm).

Spesifikasi teknis 3GPP TS 38.104 mendefinisikan alokasi pita frekuensi 5G New Radio (NR) ke dalam dua rentang utama (3GPP, 2026e):

Frequency Range 1 (FR1, sub-6 GHz): Mencakup rentang frekuensi 410 MHz hingga 7125 MHz. Di dalam FR1, pita frekuensi Band n78 (3,3 GHz hingga 3,8 GHz, TDD) dan Band n77 (3,3 GHz hingga 4,2 GHz, TDD) merupakan standar de facto global untuk penggelaran Private 5G dan testbed riset.

Frequency Range 2 (FR2, mmWave): Mencakup rentang frekuensi 24,25 GHz hingga 71 GHz (FR2-1: 24,25 hingga 52,6 GHz dan FR2-2: 52,6 hingga 71 GHz), contohnya Band n257 (28 GHz) dan Band n258 (24 GHz).

Penggunaan spektrum frekuensi radio di Indonesia diatur melalui mekanisme perizinan oleh pemerintah. Berdasarkan Peraturan Menteri Komunikasi dan Informatika Nomor 2 Tahun 2023, pita frekuensi tertentu seperti pita Industrial, Scientific, and Medical (ISM 2,4 GHz dan 5 GHz) masuk dalam kategori izin kelas, yang memungkinkan penggunaan perangkat telekomunikasi tanpa memerlukan izin stasiun radio individual sepanjang memenuhi standar teknis dan batasan daya pancar yang ditetapkan. Di sisi lain, pita frekuensi seluler berlisensi seperti pita 3,5 GHz (n78) maupun pita gelombang milimeter 26 GHz (n258) tidak termasuk dalam skema izin kelas, sehingga pengoperasiannya secara komersial maupun eksperimental tunduk pada ketentuan perizinan dan tata kelola spektrum sebagaimana diatur dalam Peraturan Menteri Komunikasi dan Informatika Nomor 7 Tahun 2021.

2.2.5.1 Penomoran Kanal dan Pita Frekuensi

Frekuensi tengah kanal ditentukan melalui nomor kanal radio absolut (NR-ARFCN). Untuk rentang 3000 MHz hingga 24250 MHz, pemetaan mengikuti Persamaan (1) (3GPP, 2026e).

F = 3000 + 0,015 × (N − 600000) (1)

dengan F adalah frekuensi dalam megahertz dan N adalah nomor kanal (3GPP, 2026e). Sebagai contoh, nomor kanal 636000 dipetakan ke frekuensi 3000 + 0,015 × 36000 = 3540 MHz. Pita n78 mencakup rentang 3300 MHz hingga 3800 MHz dengan dupleks pembagian waktu (TDD), dan menjadi pilihan utama penggelaran 5G berkapasitas tinggi di banyak negara karena menyeimbangkan cakupan dan kapasitas.

#### 2.2.6 Virtualisasi

Virtualisasi adalah teknik yang memisahkan perangkat lunak dari perangkat keras fisik tempat perangkat lunak itu berjalan. Satu server fisik dibagi menjadi beberapa mesin virtual (virtual machine, VM) yang masing-masing memiliki prosesor, memori, penyimpanan, dan antarmuka jaringan virtual serta menjalankan sistem operasinya sendiri secara terisolasi. Pada jaringan seluler, pendekatan ini memungkinkan fungsi jaringan yang sebelumnya berupa perangkat keras khusus dijalankan sebagai perangkat lunak pada server komoditas (Mijumbi et al., 2016). Spesifikasi arsitektur 5G juga menyatakan bahwa fungsi jaringan dapat diimplementasikan sebagai elemen jaringan pada perangkat keras khusus, sebagai perangkat lunak pada perangkat keras khusus, atau sebagai fungsi tervirtualisasi pada platform yang sesuai, misalnya infrastruktur awan (3GPP, 2026a).

2.2.6.1 Hipervisor dan Mesin Virtual

Pembagian sumber daya fisik kepada mesin virtual dilakukan oleh hipervisor (hypervisor). Hipervisor tipe 1 (bare-metal) dipasang langsung pada perangkat keras tanpa sistem operasi perantara, sedangkan hipervisor tipe 2 (hosted) berjalan sebagai aplikasi di atas sistem operasi induk sehingga memiliki latensi yang lebih tinggi daripada hipervisor tipe 1 (VMware, n.d.-a). VMware ESXi merupakan contoh hipervisor tipe 1 (VMware, n.d.-a) yang mengelola prosesor virtual (vCPU), memori, penyimpanan, virtual switch, dan port group bagi setiap mesin virtual.

Infrastruktur yang digunakan pada Capstone Project ini adalah server Cisco HyperFlex HXAF220C-M5SX dengan hipervisor VMware ESXi di data center CVU, Kampus Sudirman, Denpasar. HyperFlex tergolong infrastruktur hiperkonvergen (hyperconverged infrastructure), yaitu sistem yang menyatukan komputasi, penyimpanan, dan jaringan dalam satu klaster yang terdiri atas sedikitnya tiga node dan dihubungkan melalui fabric interconnect (Cisco Systems, 2021). Dengan struktur tersebut, mesin virtual dapat dibuat, dihentikan, dan dipulihkan dari salinan tanpa mengubah perangkat keras.

2.2.6.2 Virtualisasi Fungsi Jaringan

Konsep virtualisasi fungsi jaringan (network function virtualization, NFV) membagi sistem menjadi tiga bagian, yaitu fungsi jaringan tervirtualisasi (virtualized network function, VNF) berupa perangkat lunak yang menjalankan fungsi jaringan, infrastruktur NFV (NFVI) berupa sumber daya komputasi, penyimpanan, dan jaringan beserta lapisan virtualisasinya, serta komponen manajemen dan orkestrasi (MANO) yang mengatur siklus hidup VNF (Mijumbi et al., 2016). Manfaat utamanya adalah penurunan biaya perangkat keras, kecepatan penggelaran, dan kemampuan menggelar ulang sistem dari berkas konfigurasi, sedangkan tantangannya adalah menjaga unjuk kerja fungsi jaringan agar mendekati perangkat keras khusus (Mijumbi et al., 2016).

Pada Capstone Project ini, fungsi jaringan inti Open5GS berperan sebagai VNF, sedangkan tiga mesin virtual di atas ESXi berperan sebagai NFVI. Stasiun basis srsRAN tidak divirtualisasi, melainkan dijalankan pada komputer fisik di lokasi pengujian karena harus terhubung langsung dengan SDR melalui USB 3.0 dan memenuhi tenggat pemrosesan lapisan fisik. Komponen orkestrasi otomatis tidak digunakan karena skala sistem kecil, sehingga penggelaran dilakukan secara manual melalui berkas konfigurasi. Penempatan fungsi ditunjukkan pada Gambar 2.12.

![gambar 21](gambar/g21.png)

Gambar 2.12 Lapisan virtualisasi dan penempatan fungsi sistem 5G SA privat

2.2.6.3 Alokasi Sumber Daya Mesin Virtual

Setiap mesin virtual memperoleh jatah prosesor virtual, memori, dan penyimpanan dari sumber daya fisik yang dipakai bersama. Apabila beberapa mesin virtual meminta prosesor fisik pada saat yang sama, hipervisor menjadwalkan permintaan tersebut secara bergiliran sehingga dapat timbul tundaan; menjaga unjuk kerja di bawah pembagian sumber daya ini merupakan salah satu tantangan utama virtualisasi fungsi jaringan (Mijumbi et al., 2016). Tundaan ini tidak berarti bagi fungsi jaringan inti yang memproses pesan persinyalan, tetapi berpengaruh pada stasiun basis karena pemrosesan lapisan fisik harus selesai dalam tenggat setiap slot. Dokumentasi srsRAN menyarankan pengaturan CPU governor pada mode performance serta profil penalaan berbasis waktu nyata (real-time) untuk menghindari pelanggaran tenggat tersebut (srsRAN Project, n.d.), dan Ettus Research memberikan anjuran serupa untuk komputer induk USRP (Ettus Research, n.d.-b).

Alokasi 2 vCore, memori 4 GB, dan penyimpanan 30 GB per mesin virtual memenuhi kebutuhan minimum Open5GS (Mamushiane et al., 2023). Untuk memberi ruang bagi pengujian banyak perangkat, pemantauan, dan pengembangan lanjutan, penambahan alokasi diajukan secara resmi kepada Direktorat Transformasi Digital Universitas Udayana (Subbab 3.6.1). Beban terberat, yaitu pemrosesan lapisan fisik stasiun basis, berada pada komputer fisik. Penggunaan prosesor komputer stasiun basis dan VM-2 dipantau selama pengujian dan dilaporkan bersama hasil unjuk kerja. Hubungan antarmesin virtual memakai virtual switch sehingga antarmuka N4 dan N6 dapat dipisahkan ke dalam port group yang berbeda.

2.2.6.4 Penempatan Stasiun Basis di Luar Mesin Virtual

Untuk menjalankan stasiun basis di dalam mesin virtual, hipervisor harus meneruskan SDR yang terpasang pada server fisik ke mesin virtual (USB passthrough). Pada VMware vSphere 7.0 ke atas, penerusan perangkat USB 3.x dilakukan melalui pengendali USB virtual xHCI, sedangkan pada versi 6.5 perangkat USB 3.0 berkecepatan superspeed dari host belum didukung untuk sistem operasi tamu Linux (VMware, n.d.-b). Selain itu, SDR harus terpasang pada node server di data center sehingga pengujian radio harus dilakukan di lokasi server. Pengiriman cuplikan mentah dari SDR ke server juga tidak dipilih karena pada laju cuplik 23,04 juta cuplikan per detik dibutuhkan sekitar 550 hingga 740 Mbps per arah, bergantung pada format cuplikan 12 atau 16 bit. Aliran tersebut juga harus tiba tepat waktu pada setiap slot, sehingga jalur antarkampus yang dipakai bersama dan berlatensi tidak tetap tidak dapat menjaminnya. Alokasi 2 vCore pada mesin virtual yang berbagi prosesor dengan mesin virtual lain juga belum memadai untuk pemrosesan lapisan fisik stasiun basis. Oleh karena itu, stasiun basis dijalankan pada komputer fisik bersistem operasi Linux di lokasi pengujian, sedangkan jaringan inti tetap berada pada mesin virtual. Konsekuensinya, antarmuka N2 dan N3 melintasi jaringan antarkampus sehingga keterjangkauan port, laju, MTU, dan latensi jalur tersebut perlu diverifikasi sebelum implementasi.

#### 2.2.7 Evaluasi Kinerja dan Pengujian

Pengujian pada subbab ini dilakukan pada antarmuka arsitektur 5G SA yang posisinya terhadap perangkat pengguna, stasiun basis, dan fungsi jaringan inti ditunjukkan pada Gambar 2.2. Antarmuka N1 menghubungkan perangkat pengguna dan AMF secara logis untuk pertukaran pesan lapisan bukan akses (non-access stratum, NAS). Antarmuka N2 menghubungkan stasiun basis dengan AMF menggunakan protokol NGAP yang berjalan di atas protokol transmisi kendali aliran (stream control transmission protocol, SCTP) (3GPP, 2026i). Antarmuka N3 menyalurkan bidang pengguna dari stasiun basis ke UPF dalam bentuk terenkapsulasi menggunakan GTP-U, yaitu protokol yang membungkus setiap paket pengguna dengan kepala tambahan berisi pengenal terowongan (3GPP, 2026c). Antarmuka N4 menghubungkan SMF dengan UPF menggunakan protokol PFCP untuk menyampaikan aturan penanganan paket (3GPP, 2026b). Antarmuka N6 menghubungkan UPF dengan jaringan data eksternal. Penambahan kepala GTP-U memperpanjang paket sehingga ukuran unit transmisi maksimum (MTU) pada antarmuka terowongan perlu disesuaikan agar tidak terjadi fragmentasi yang menurunkan unjuk kerja.

2.2.7.1 Prosedur Registrasi

Prosedur registrasi diawali dengan pencarian sel dan sinkronisasi perangkat terhadap sinyal siaran stasiun basis, dilanjutkan pembacaan informasi sistem dan prosedur akses acak. Setelah sambungan kendali sumber daya radio terbentuk, perangkat mengirim permintaan registrasi yang diteruskan stasiun basis kepada AMF. AMF melaksanakan otentikasi bersama, mengaktifkan pengamanan lapisan NAS, lalu menerima registrasi. Setelah itu perangkat meminta pembentukan sesi data. Permintaan diteruskan AMF kepada SMF, yang memilih UPF, mengalokasikan alamat perangkat, dan memasang aturan penanganan paket pada UPF melalui PFCP, kemudian terowongan GTP-U dibentuk antara stasiun basis dan UPF. Waktu total rangkaian ini menjadi salah satu parameter yang diukur pada pengujian. Urutan prosedur disederhanakan pada Gambar 2.13.

![gambar 22](gambar/g22.png)

Gambar 2.13 Urutan registrasi dan pembentukan sesi PDU

(Sumber: disederhanakan dari 3GPP, 2026a, 2026d)

2.2.7.2 Pengukuran Laju Data

Laju data puncak dapat diperkirakan melalui hubungan yang ditetapkan 3GPP pada TS 38.306 (3GPP, 2026h) seperti ditunjukkan Persamaan (2).

R = v × Qm × f × Rmax × (N_PRB × 12 / Ts) × (1 − OH) (2)

dengan R laju data (bit/s), v jumlah lapisan ruang, Qm orde modulasi, f faktor penskalaan (bernilai 1), Rmax laju pengkodean maksimum (948/1024 ≈ 0,9258), N_PRB jumlah RB, Ts durasi simbol OFDM rata-rata, dan OH proporsi overhead (0,14 untuk arah turun pada FR1). Untuk jarak subpembawa 30 kHz, Ts = 10⁻³ / (14 × 2¹) ≈ 35,714 µs.

Substitusi untuk satu lapisan ruang dengan 51 RB menghasilkan nilai sebagaimana Tabel 2.3, dengan asumsi seluruh slot dialokasikan untuk arah turun, kemudian disesuaikan dengan proporsi 0,7 untuk pola dupleks yang berorientasi arah turun.

Tabel 2.3 Perkiraan laju data puncak arah turun (satu lapisan ruang, 51 RB, 20 MHz)

| Orde modulasi | Qm | R (seluruh slot arah turun) | R (proporsi arah turun 0,7) |
|---|---|---|---|
| 64-QAM | 6 | 81,9 Mbps | 57,3 Mbps |
| 256-QAM | 8 | 109,2 Mbps | 76,4 Mbps |

Hasil tersebut merupakan batas atas teoretis. Laju data yang terukur lazimnya lebih rendah karena keterbatasan prosesor komputer stasiun basis, kualitas kanal, dan kemampuan perangkat pengguna. Oleh karena itu target laju data lebih dari 30 Mbps ditetapkan secara konservatif, yaitu sekitar separuh dari perkiraan teoretis pada 64-QAM.

Batas atas laju data pada kanal berderau dinyatakan oleh Persamaan (3).

C = B × log₂(1 + S/N) (3)

dengan C kapasitas kanal (bit/s), B lebar pita (Hz), dan S/N nisbah daya sinyal terhadap derau. Persamaan ini memperlihatkan bahwa peningkatan kualitas sinyal menaikkan kapasitas secara logaritmik, sedangkan penambahan lebar pita menaikkannya secara linier.

Laju data (throughput) menyatakan jumlah data yang berhasil disalurkan per satuan waktu. Latensi menyatakan waktu tempuh paket, dan pada penelitian ini diukur sebagai waktu tempuh pulang-pergi (round trip time, RTT). Selain nilai rata-rata, persentil atas penting karena mencerminkan pengalaman terburuk yang masih lazim dialami. Kehilangan paket menyatakan proporsi paket yang tidak sampai, dan ketersediaan menyatakan proporsi waktu layanan dapat digunakan terhadap total waktu pengamatan. Pengukuran laju data memakai iperf3 dengan protokol TCP dan UDP, pengukuran latensi dan kehilangan paket memakai perintah ping dengan jumlah paket yang memadai, dan verifikasi isi lalu lintas memakai Wireshark untuk menangkap dan membedah paket pada antarmuka yang diamati.

2.2.7.3 Parameter Unjuk Kerja dan Dasar Target

Unjuk kerja sistem dinilai melalui parameter yang diuji pada Subbab 3.7.1 hingga 3.7.6. Efisiensi spektral η (bit/s/Hz) dihitung dari laju data terukur R (bit/s) terhadap lebar pita kanal B (Hz) seperti pada Persamaan (4).

η = R / B (4)

Kehilangan paket L dihitung dari jumlah paket terkirim dan jumlah paket yang memperoleh balasan seperti pada Persamaan (5), dengan N kirim jumlah paket terkirim dan N terima jumlah paket yang memperoleh balasan. Ketersediaan A dihitung dari jumlah pemeriksaan berkala yang berhasil terhadap jumlah seluruh pemeriksaan seperti pada Persamaan (6).

L = (Nkirim − Nterima) / Nkirim × 100% (5)

A = Nberhasil / Ntotal × 100% (6)

Karena jaringan inti berada di lokasi yang berbeda dengan lokasi pengujian, RTT dari perangkat pengguna ke server pengukuran (RTT total) memuat RTT jalur antarkampus (RTT jalur). RTT segmen jaringan 5G diperkirakan dengan Persamaan (7) menggunakan nilai rata-rata kedua pengukuran. Selain rata-rata, dilaporkan pula median serta persentil ke-95 dan ke-99, yaitu nilai yang tidak dilampaui oleh 95% dan 99% sampel.

RTT5G ≈ RTTtotal − RTTjalur (7)

Target setiap parameter beserta dasarnya ditunjukkan pada Tabel 2.4. Target laju data diturunkan dari perkiraan teoretis pada Tabel 2.3. Target RTT mengacu pada hasil srsRAN dengan arsitektur Split-8 pada pita n78 berlebar pita 20 MHz, yaitu 32,87 ms (Zhou et al., 2025). Target kehilangan paket disetarakan dengan laju galat paket 10⁻³ yang ditetapkan 3GPP untuk layanan video percakapan, yaitu 5QI 2 (3GPP, 2026a). Laju galat paket pada standar tersebut diukur pada lapisan sambungan, bukan kehilangan paket ujung ke ujung, sehingga hanya dipakai sebagai acuan orde besaran. Parameter yang belum memiliki acuan sebanding, yaitu waktu registrasi dan ketersediaan, ditetapkan pada dokumen B-200.

Tabel 2.4 Parameter unjuk kerja, target, dan dasar penetapan

| Kode | Parameter | Target | Dasar penetapan | Subbab uji |
|---|---|---|---|---|
| V1 | Waktu registrasi | Ditetapkan pada B-200 | Belum ada acuan yang sebanding; nilai awal diukur pada tahap verifikasi | 3.7.1 |
| V2 | Laju data arah turun dan efisiensi spektral | Lebih dari 30 Mbps, setara sekurang-kurangnya 1,5 bit/s/Hz | Sekitar separuh perkiraan teoretis 57,3 Mbps (Tabel 2.3); USRP B210 pada 20 MHz mencatat rata-rata 28 Mbps (Stoian et al., 2026) | 3.7.2 |
| V3 | Latensi RTT segmen jaringan 5G | Rata-rata kurang dari 35 ms | Split-8, n78, 20 MHz: 32,87 ms (Zhou et al., 2025) | 3.7.3 |
| V4 | Kehilangan paket | Kurang dari 0,1% | Setara laju galat paket 10⁻³ pada 5QI 2 (3GPP, 2026a) | 3.7.3 |
| V5 | Jumlah perangkat simultan | Seluruh perangkat yang tersedia teregistrasi dan menyalurkan data | Jumlah perangkat pengguna yang tersedia | 3.7.4 |
| V6 | Keberhasilan otentikasi dan kerahasiaan | Seluruh percobaan otentikasi berhasil; SUPI tidak terbaca dan pesan NAS terenkripsi pada N2 | Prosedur 5G-AKA, penyembunyian identitas, dan pengamanan NAS (3GPP, 2026d) | 3.7.5 |
| V7 | Ketersediaan layanan | Ditetapkan pada B-200 | Usulan awal 99% selama 24 jam (Subbab 3.6.4) | 3.7.6 |

Target pada Tabel 2.4 dinilai terhadap hasil pengujian dengan kriteria penerimaan pada Tabel 3.11, dan hasil penilaiannya dilaporkan pada dokumen B-400.

Untuk menyimpulkan apakah hasil pengujian sudah memadai, nilai setiap parameter dibandingkan dengan nilai acuan (baseline) pada Tabel 2.5. Nilai acuan terdiri atas tiga jenis, yaitu nilai teoretis 5G pada konfigurasi yang sama (Tabel 2.3 dan standar 3GPP), hasil implementasi sejenis berbasis srsRAN dan SDR pada lebar pita 20 MHz, serta kondisi Wi-Fi kampus dari pengukuran awal pada Subbab 1.1. Nilai teoretis menunjukkan batas atas yang dapat dicapai konfigurasi, nilai implementasi sejenis menunjukkan capaian yang wajar untuk perangkat riset, sedangkan kondisi Wi-Fi kampus menjadi pembanding layanan yang tersedia saat ini. Waktu registrasi, jumlah perangkat simultan, keberhasilan otentikasi, dan ketersediaan belum memiliki nilai acuan yang sebanding sehingga tidak dimuat pada Tabel 2.5.

Tabel 2.5 Nilai acuan (baseline) pembanding hasil pengujian

| Kode | Parameter | Acuan teoretis | Acuan implementasi sejenis | Kondisi Wi-Fi kampus (Subbab 1.1) |
|---|---|---|---|---|
| V2 | Laju data arah turun | 57,3 Mbps (Tabel 2.3) | 28 Mbps, USRP B210, 20 MHz (Stoian et al., 2026) | UDP 9,33 Mbps; uji TCP tidak selesai |
| V2 | Efisiensi spektral | Sekitar 2,9 bit/s/Hz (57,3 Mbps dibagi 20 MHz) | Sekitar 1,4 bit/s/Hz (28 Mbps dibagi 20 MHz) | Tidak dihitung karena lebar kanal tidak tercatat |
| V3 | Latensi RTT | Tidak ada nilai teoretis yang sebanding | 32,87 ms, Split-8, n78, 20 MHz (Zhou et al., 2025) | Rata-rata 49 ms, median 6 ms, maksimum 611 ms |
| V4 | Kehilangan paket | Laju galat paket 10⁻³ pada 5QI 2 (3GPP, 2026a) | Tidak digunakan | UDP 0,036%; ping 0 dari 100 paket |

2.2.7.4 Keterbatasan Antarmuka USB dan Pustaka Pengendali Perangkat

Antarmuka USB 3.0 membatasi laju cuplik total yang dapat dipertahankan. Apabila dua kanal dipakai bersamaan, laju cuplik per kanal turun kira-kira setengahnya sehingga penggunaan dua lapisan ruang dan lebar pita besar saling menukar. LibreSDR B220 Mini tidak memiliki GPSDO bawaan, sehingga apabila tidak ada sumber acuan eksternal, ketepatan frekuensinya bergantung pada osilator internal yang ketelitiannya tidak tercantum pada dokumentasi resmi. Sebagai pembanding, USRP B200mini dari kelas yang sama berketelitian ±2,0 ppm (Ettus Research, n.d.-a), setara sekitar ±7 kHz pada frekuensi 3,54 GHz, jauh lebih besar daripada batas galat frekuensi stasiun basis area lokal sebesar ±0,1 ppm atau sekitar ±350 Hz (3GPP, 2026e). Dokumentasi srsRAN menganjurkan sumber jam eksternal, misalnya GPSDO, karena ketidaktepatan jam internal dapat menyebabkan smartphone komersial tidak melihat atau tidak dapat tersambung ke jaringan (srsRAN Project, n.d.). Sebagai mitigasi, pengujian awal dilakukan dengan osilator internal dan tingkat keberhasilan registrasi dicatat. Apabila sambungan gagal atau tidak stabil setelah penyebab lain disingkirkan, sumber acuan eksternal 10 MHz digunakan. Perangkat dikendalikan melalui pustaka UHD (USRP hardware driver) yang menyediakan antarmuka pemrograman baku, memuat berkas konfigurasi perangkat keras terprogram, serta menyalurkan aliran cuplikan antara perangkat lunak dan perangkat keras. Karena LibreSDR B220 Mini bukan produk Ettus Research, image FPGA bawaan UHD untuk USRP B210 tidak dapat dipakai; image FPGA khusus B220 Mini (XC7A200T dan AD9361) yang dipublikasikan komunitas dinamai ulang menjadi usrp_b210_fpga.bin (bkerler, n.d.; LibreSDR, n.d.). Identifikasi dan verifikasi perangkat kemudian dilakukan dengan perintah uhd_usrp_probe.

## BAB III METODE PENGERJAAN CAPSTONE PROJECT

### Rancangan Alur Pengerjaan

Pengerjaan mengikuti tahapan rekayasa yang berurutan dengan kemungkinan pengulangan pada tahap perancangan dan pengujian apabila hasil evaluasi menuntut penyesuaian. Seluruh pengerjaan dibagi menjadi enam fase seperti terlihat pada Gambar 3.1.

![gambar 23](gambar/g23.png)

Gambar 3.1 Diagram alir pengerjaan Capstone Project

Fase pertama, identifikasi masalah dan penetapan kebutuhan.

Fase ini menghasilkan dokumen identifikasi masalah (B-100) yang memuat analisis kondisi kekinian, penelusuran akar masalah, batasan, dan pernyataan masalah rekayasa kompleks.

Fase kedua, studi literatur dan penelusuran standar. Penelusuran dilakukan terhadap standar 3GPP, dokumentasi resmi perangkat lunak dan perangkat keras, peraturan penggunaan spektrum, serta publikasi ilmiah tentang testbed sejenis. Keluarannya berupa landasan teoretis dan rentang target unjuk kerja yang realistis.

Fase ketiga, perancangan dan penetapan spesifikasi. Fase ini menghasilkan dokumen spesifikasi dan perancangan desain (B-200) yang memuat spesifikasi terukur, matriks pengambilan keputusan, topologi, konfigurasi, dan rancangan pengujian. Dokumen ini harus disetujui pembimbing sebelum implementasi dimulai.

Fase keempat, verifikasi perangkat dan penyiapan lingkungan. Fase ini mencakup verifikasi spesifikasi mesin virtual, pengujian perangkat SDR dengan uhd_usrp_probe, penyiapan akses jarak jauh ke server, serta pengujian keterjangkauan port dan latensi jaringan antarkampus antara komputer stasiun basis dan mesin virtual.

Fase kelima, implementasi dan integrasi bertahap. Implementasi dimulai dari jaringan inti, dilanjutkan bidang pengguna, kemudian jaringan akses radio. Urutan ini dipilih agar setiap tahap dapat diverifikasi sendiri sebelum tahap berikutnya ditambahkan, sehingga sumber kegagalan mudah dilokalisasi.

Fase keenam, pengujian, analisis, dan pelaporan. Pengujian dilakukan sesuai rancangan, datanya dianalisis, dan hasilnya dilaporkan pada dokumen realisasi (B-300), dokumen pengujian dan validasi (B-400), serta laporan akhir.

### Lokasi dan Waktu Pengerjaan

Pengerjaan dilakukan di lingkungan Program Studi Teknik Elektro, Fakultas Teknik, Universitas Udayana. Jaringan inti dan server pengukuran dijalankan pada mesin virtual di server VMware ESXi berbasis Cisco HyperFlex HXAF220C-M5SX yang berada di data center CVU, Kampus Sudirman, Denpasar. Pengujian radio dan pembandingan dengan Wi-Fi kampus dilakukan di Kampus Bukit Jimbaran menggunakan komputer stasiun basis yang terhubung ke mesin virtual melalui jaringan antarkampus. Akses ke mesin virtual dilakukan melalui jaringan kampus atau aplikasi akses jarak jauh. Pelaksanaan berlangsung selama dua semester akademik dengan rincian pada Tabel 3.1.

Tabel 3.1 Fase, kegiatan, dan keluaran pengerjaan

| Fase | Kegiatan utama | Perkiraan durasi | Keluaran |
|---|---|---|---|
| 1 | Identifikasi masalah dan penetapan kebutuhan | 2 minggu | Dokumen B-100 |
| 2 | Studi literatur dan penelusuran standar | 3 minggu | Landasan teoretis dan rentang target |
| 3 | Perancangan dan penetapan spesifikasi | 3 minggu | Dokumen B-200 disetujui pembimbing |
| 4 | Verifikasi perangkat dan penyiapan lingkungan | 2 minggu | Laporan verifikasi perangkat |
| 5a | Implementasi jaringan inti | 3 minggu | Fungsi jaringan inti berjalan, pelanggan terdaftar |
| 5b | Implementasi bidang pengguna dan konektivitas | 2 minggu | Perangkat memperoleh alamat dan akses jaringan eksternal |
| 5c | Implementasi jaringan akses radio | 4 minggu | Stasiun basis terhubung ke jaringan inti, perangkat teregistrasi |
| 6a | Pengujian dan pengambilan data | 4 minggu | Dataset seluruh parameter uji |
| 6b | Analisis, laporan, dan seminar | 4 minggu | Dokumen B-300, B-400, laporan akhir |

Satu kegiatan berada di luar kendali kelompok dan berpotensi menggeser jadwal, yaitu kedatangan perangkat pendukung (atenuator, kabel koaksial, dan kartu SIM) serta pemrograman kartu SIM yang memerlukan data kredensial kartu dari pemasok. Untuk menekan dampaknya, tahap implementasi jaringan inti dan bidang pengguna dirancang agar dapat dikerjakan tanpa menunggu perangkat radio. Daftar komponen beserta perkiraan biayanya ditunjukkan pada Tabel C.1 (Lampiran C).

### Jenis, Sumber, dan Teknik Pengumpulan Data

#### 3.3.1 Jenis Data

Data yang dikumpulkan terdiri atas dua jenis. Data primer diperoleh langsung dari sistem yang dibangun, meliputi catatan sistem tiap fungsi jaringan, hasil pengukuran laju data, latensi, dan kehilangan paket, tangkapan lalu lintas, serta hasil pengukuran jaringan Wi-Fi kampus sebagai pembanding. Data sekunder diperoleh dari sumber terpublikasi, meliputi standar 3GPP, dokumentasi resmi perangkat lunak dan perangkat keras, peraturan perundang-undangan, serta hasil penelitian terdahulu yang digunakan sebagai pembanding capaian.

#### 3.3.2 Sumber Data

Sumber data primer adalah tiga mesin virtual, komputer stasiun basis, perangkat SDR, smartphone 5G, jaringan antarkampus, dan jaringan Wi-Fi kampus di lokasi pengujian. Sumber data sekunder adalah dokumen standar, dokumentasi resmi, lembar data produsen, basis data peraturan resmi, dan basis data publikasi ilmiah.

#### 3.3.3 Teknik Pengumpulan Data

Pengumpulan data primer dilakukan melalui pengukuran langsung dengan prosedur yang sama untuk setiap sesi. Setiap pengukuran diulang beberapa kali pada kondisi yang sama sehingga sebaran nilai dapat dianalisis, dan seluruh nilai dicatat, bukan hanya nilai rata-rata atau nilai terbaik. Setiap berkas data mentah disimpan bersama keterangan waktu, konfigurasi, dan kondisi kanal. Pengumpulan data sekunder dilakukan melalui penelusuran langsung pada sumber primer, dan angka yang dikutip hanya diambil dari dokumen aslinya.

3.3.3.1 Kuesioner

Kuesioner disebarkan kepada mahasiswa Program Studi Teknik Elektro angkatan 2023 dan 2024 sejak 10 Oktober 2026 untuk mengetahui pengalaman belajar teknologi seluler dan kebutuhan wahana praktik. Sebanyak 15 responden telah mengisi kuesioner, dan hasilnya digunakan sebagai data awal kebutuhan pada latar belakang.

3.3.3.2 Wawancara dan Bimbingan

Wawancara dilakukan dengan dosen Program Studi Teknik Elektro pada 29 Oktober 2026 untuk menggali kondisi pembelajaran, ketersediaan infrastruktur server, dan batasan pengerjaan. Hasil wawancara digunakan untuk menetapkan lingkup, batasan, dan alokasi mesin virtual. Bimbingan pada 28 November 2026 menetapkan penempatan stasiun basis pada PC laboratorium di Kampus Bukit Jimbaran, akses internet untuk pengujian, serta pengajuan kebutuhan server dan jaringan melalui program studi.

3.3.3.3 Observasi dan Pengukuran Jaringan Wi-Fi Kampus

Observasi dilakukan dengan mengamati langsung kondisi jaringan nirkabel di lingkungan Teknik Elektro, meliputi kuat sinyal pada pita 2,4 GHz dan 5 GHz serta jumlah access point yang saling tumpang tindih, kemudian dilanjutkan dengan pengukuran laju data menggunakan iperf3 dan latensi menggunakan ping. Pengukuran awal dilakukan pada 21 Oktober 2026 di Taman Internet Elektro dengan server iperf3 pada jaringan lokal yang sama; berkas log tersedia untuk satu uji TCP, satu uji UDP, dan satu uji ping 100 paket. Data ini menjadi pembanding unjuk kerja jaringan yang dibangun sebagaimana dijelaskan pada Subbab 3.7.7.

3.3.3.4 Pengukuran Unjuk Kerja Sistem

Data unjuk kerja diambil dari sistem yang dibangun menggunakan iperf3 untuk laju data, ping untuk latensi dan kehilangan paket, catatan sistem (log) AMF, SMF, dan gNB untuk waktu registrasi dan keberhasilan otentikasi, tangkapan paket menggunakan tcpdump dan Wireshark untuk memeriksa pesan pada antarmuka N2 dan N3, pemantau beban prosesor pada komputer stasiun basis dan setiap mesin virtual, serta pengukuran latensi jalur antarkampus. Prosedur dan format pencatatan setiap pengukuran dijelaskan pada Subbab 3.7.

3.3.3.5 Studi Literatur dan Dokumentasi

Data sekunder dikumpulkan dari standar 3GPP, dokumentasi resmi Open5GS, srsRAN Project, dan UHD, lembar data perangkat, Peraturan Menteri Komunikasi dan Informatika, serta jurnal ilmiah. Angka yang dikutip diambil dari dokumen aslinya dan dicantumkan sumbernya.

### Variabel dan Parameter Uji

#### 3.4.1 Variabel Bebas

Variabel bebas, yaitu variabel yang nilainya diatur untuk diamati pengaruhnya, ditunjukkan pada Tabel 3.2.

Tabel 3.2 Variabel bebas pengujian

| Variabel bebas | Nilai yang diuji | Alasan |
|---|---|---|
| Protokol pengukuran | TCP dan UDP | Memperlihatkan perilaku laju data pada dua jenis lalu lintas |
| Tabel modulasi | 64-QAM dan 256-QAM | Menunjukkan pengaruh orde modulasi terhadap laju data |
| Pola dupleks TDD | Berimbang dan berorientasi arah turun | Menentukan pembagian kapasitas arah turun dan arah naik |
| Jumlah perangkat pengguna aktif | Satu hingga tiga | Menguji pembagian sumber daya radio |
| Kondisi kanal | Penguatan pancar minimum, tanpa dan dengan atenuator | Mengamati pengaruh pembatasan daya pancar terhadap unjuk kerja |

#### 3.4.2 Variabel Terikat

Variabel terikat, yaitu variabel yang nilainya diamati akibat pengaturan variabel bebas, meliputi waktu registrasi, laju data arah turun dan naik, efisiensi spektral, latensi (rata-rata, median, persentil ke-95, dan persentil ke-99), kehilangan paket, jumlah perangkat yang terlayani bersamaan, keberhasilan otentikasi, kerahasiaan lalu lintas, dan ketersediaan layanan. Definisi operasional variabel terikat disajikan pada Tabel 3.3.

Tabel 3.3 Definisi operasional variabel terikat

| Variabel | Definisi operasional | Satuan | Instrumen dan cara ukur |
|---|---|---|---|
| Waktu registrasi | Selang waktu sejak AMF menerima permintaan registrasi hingga sesi data terbentuk | ms | Selisih penanda waktu pada tangkapan paket N2 di VM-1 |
| Laju data arah turun dan naik | Jumlah data per satuan waktu pada lapisan transport | Mbps | iperf3, durasi 60 detik, TCP dan UDP |
| Efisiensi spektral | Laju data lapisan transport dibagi lebar pita kanal | bit/s/Hz | Laju data iperf3 dibagi 20 MHz |
| Latensi rata-rata, median, dan persentil | Waktu tempuh pulang-pergi paket dari perangkat pengguna ke server pengukuran (VM-3), jalur antarkampus, dan perkiraan segmen jaringan 5G | ms | ping 1.000 paket, interval 0,2 detik |
| Kehilangan paket | Proporsi paket yang tidak sampai terhadap total paket terkirim | % | ping 10.000 paket |
| Jumlah perangkat simultan | Banyaknya perangkat yang teregistrasi dan menyalurkan data bersamaan | unit | Log AMF dan verifikasi lalu lintas per perangkat |
| Keberhasilan otentikasi | Proporsi percobaan otentikasi yang berhasil | % | Log AMF dan AUSF |
| Kerahasiaan lalu lintas | Ada atau tidaknya identitas permanen pelanggan dan pesan NAS dalam bentuk terbuka pada antarmuka N2 | kualitatif | tcpdump dan Wireshark pada antarmuka N2 (VM-1) |
| Ketersediaan | Proporsi pemeriksaan yang menunjukkan seluruh layanan berjalan | % | Skrip pemantau periodik |

#### 3.4.3 Variabel Kontrol

Variabel kontrol, yaitu variabel yang dijaga tetap, meliputi frekuensi tengah kanal, lebar pita, jarak subpembawa, identitas jaringan, kode area pelacakan, pengenal sel, alokasi sumber daya mesin virtual, spesifikasi komputer stasiun basis, versi seluruh perangkat lunak, serta penguatan pancar dan terima pada SDR. Seluruh variabel kontrol dicatat pada lembar kondisi pengujian dan diverifikasi sebelum setiap sesi pengukuran. Perubahan pada salah satu variabel kontrol mengharuskan pengulangan rangkaian pengukuran pada kondisi tersebut. Nilai setiap variabel kontrol ditunjukkan pada Tabel 3.4.

Tabel 3.4 Nilai variabel kontrol pengujian

| Variabel kontrol | Nilai | Satuan |
|---|---|---|
| Frekuensi tengah kanal | 3540 (NR-ARFCN 636000) | MHz |
| Lebar pita kanal | 20 | MHz |
| Jarak subpembawa | 30 | kHz |
| Jumlah blok sumber daya | 51 | RB |
| Identitas jaringan (PLMN) | MCC 001, MNC 01 (kode jaringan uji) | tanpa satuan |
| Kode area pelacakan (TAC) | 1, sama pada AMF dan gNB | tanpa satuan |
| Pengenal sel fisik (PCI) | 1 | tanpa satuan |
| Alokasi tiap mesin virtual | 2 prosesor virtual, memori 4, penyimpanan 30 (nilai saat ini; dicatat ulang bila penambahan disetujui) | vCore, GB, GB |
| Komputer stasiun basis | Prosesor, memori, dan sistem operasi Linux dicatat saat verifikasi perangkat | tanpa satuan |
| Versi perangkat lunak | Ubuntu 24.04 LTS; versi Open5GS, srsRAN Project, dan UHD dicatat saat instalasi | tanpa satuan |
| Penguatan pancar SDR | Nilai minimum yang masih memungkinkan registrasi, ditetapkan saat verifikasi perangkat | dB |
| Penguatan terima SDR | Ditetapkan saat verifikasi perangkat | dB |

### Analisis Pengambilan Keputusan

Pemilihan komponen dilakukan dengan membandingkan alternatif terhadap kriteria berbobot. Penilaian memakai skala 1 sampai 5 dengan total bobot 100, dan skor akhir merupakan jumlah perkalian bobot dengan nilai (nilai maksimum 500). Nilai pada tabel merupakan penilaian penulis berdasarkan studi literatur dan dokumentasi resmi, dan akan dikonfirmasi bersama pembimbing pada dokumen B-200.

#### 3.5.1 Pemilihan Mode 5G

Penetapan mode arsitektur jaringan merupakan keputusan fundamental yang menentukan topologi sistem, kebutuhan perangkat keras pemancar, serta alokasi sumber daya komputasi pada pembangunan purwarupa jaringan 5G privat. Mengacu pada tinjauan standar 3GPP pada Sub-bab 2.2.1, terdapat dua pendekatan arsitektur utama yang dapat diimplementasikan, yaitu mode Non-Standalone (NSA) dan mode Standalone (SA). Untuk memastikan rancangan sistem selaras dengan tujuan penyediaan wahana praktik rekayasa serta batasan infrastruktur yang tersedia, kedua alternatif mode tersebut dievaluasi secara sistematis menggunakan matriks pengambilan keputusan berdasarkan pertimbangan aspek teknis, ekonomi, dan ketersediaan.

Tabel 3.5 Matriks Keputusan Mode 5G

| Kriteria | Bobot | 5G NSA | 5G SA |
|---|---|---|---|
| Kesesuaian untuk penggunaan jaringan privat | 30 | 3 | 5 |
| Jumlah fitur dan layanan lanjutan yang tersedia | 25 | 2 | 4 |
| Biaya modal awal | 20 | 4 | 2 |
| Keamanan dan kontrol data | 15 | 2 | 4 |
| Performa dan latensi data | 10 | 4 | 3 |
| Skor tertimbang | 100 | 290 | 380 |

Dominasi bobot pada Tabel 3.5, yaitu pada kriteria kesesuaian untuk penggunaan jaringan privat (30%) dan jumlah fitur serta layanan lanjutan yang tersedia (25%) ditetapkan secara sengaja agar selaras dengan akar permasalahan dan luaran utama Capstone Project ini. Tujuan utama proyek ini bukan untuk menggantikan infrastruktur operator telekomunikasi makro komersial, melainkan membangun purwarupa jaringan 5G privat mandiri berskala kampus yang dapat digelar ulang sebagai wahana praktik edukasi mahasiswa. Oleh karena itu, faktor utama yang menentukan keberhasilan rekayasa adalah kemandirian arsitektur (stand-alone deployment) agar sistem dapat beroperasi secara terisolasi di lingkungan laboratorium tanpa bergantung pada jaringan jangkar 4G eksisting, serta ketersediaan fungsi-fungsi inti 5G secara utuh (Service-Based Architecture, seperti AMF, SMF, dan UPF) agar proses pada jaringan dapat diamati secara utuh. Sementara itu, kriteria biaya modal awal (20%) serta performa dan latensi data (10%) diberikan porsi bobot yang lebih rendah karena kebutuhan tersebut telah terakomodasi melalui pemanfaatan perangkat lunak bersumber terbuka (open-source).

Berdasarkan hasil evaluasi pada Tabel 3.5, arsitektur 5G Standalone (SA) terpilih sebagai mode jaringan utama dengan memperoleh total skor tertimbang sebesar 380, mengungguli mode 5G Non-Standalone (NSA) yang memperoleh skor 290. Dominasi skor 5G SA terlihat paling signifikan pada dua kriteria dengan bobot tertinggi, yakni kesesuaian untuk penggunaan jaringan privat (bobot 30, skor 5 berbanding 3) serta jumlah fitur dan layanan lanjutan yang tersedia (bobot 25, skor 4 berbanding 2). Keunggulan ini didasari oleh kemampuan 5G SA dalam mengoperasikan jaringan inti 5G murni (Service-Based Architecture) secara mandiri tanpa ketergantungan pada infrastruktur jangkar 4G LTE (Evolved Packet Core). Kemandirian ini memfasilitasi pembelajaran serta praktik troubleshooting end-to-end pada fungsi inti 5G (seperti AMF, SMF, dan UPF) serta menjamin aspek keamanan dan kontrol data lokal secara penuh (bobot 15, skor 4 berbanding 2). Sebaliknya, mode 5G NSA tercatat memiliki skor lebih tinggi pada aspek biaya modal awal (bobot 20, skor 4 berbanding 2) dan performa serta latensi data (bobot 10, skor 4 berbanding 3). Keunggulan tersebut relevan dalam skenario migrasi jaringan operator komersial yang memanfaatkan infrastruktur menara 4G eksisting. Namun, dalam konteks pembangunan purwarupa testbed mandiri dari nol, ketergantungan NSA pada dua teknologi radio sekaligus justru mempersulit arsitektur jaringan privat yang ringkas dan dapat digelar ulang pada mesin virtual. Oleh karena itu, dengan mempertimbangkan keunggulan mutlak pada kesesuaian arsitektur privat, kelengkapan fitur inti, dan kemandirian kontrol data, mode 5G SA ditetapkan sebagai keputusan desain yang paling optimal untuk proyek ini.

#### 3.5.2 Pemilihan Jaringan Inti

Perbandingan perangkat lunak jaringan inti ditunjukkan pada Tabel 3.6. Ketiga perangkat lunak tersebut juga pernah dibandingkan pada aspek kinerja bidang kendali oleh Mukute et al. (2024), sehingga penelitian tersebut digunakan sebagai rujukan pembanding. Open5GS memperoleh skor tertinggi karena kebutuhan sumber dayanya rendah, dokumentasi dan antarmuka penyediaan pelanggannya jelas, serta komunitasnya aktif. free5GC lengkap secara fitur tetapi membutuhkan sumber daya mesin virtual yang lebih besar, sedangkan OpenAirInterface CN5G memiliki konfigurasi dan ketergantungan yang lebih rumit untuk skala laboratorium pembelajaran.

Tabel 3.6 Matriks keputusan perangkat lunak jaringan inti

| Kriteria | Bobot | Open5GS | free5GC | OAI CN5G |
|---|---|---|---|---|
| Kelengkapan dokumentasi | 25 | 4 | 3 | 3 |
| Kematangan dan kestabilan | 20 | 4 | 4 | 3 |
| Kemudahan penyediaan data pelanggan | 15 | 5 | 4 | 3 |
| Keaktifan komunitas | 15 | 5 | 4 | 3 |
| Kebutuhan sumber daya komputasi | 15 | 4 | 3 | 3 |
| Kejelasan lisensi | 10 | 4 | 5 | 3 |
| Skor tertimbang | 100 | 430 | 370 | 300 |

Pembobotan kriteria pada Tabel 3.6 menitikberatkan pada aspek kelengkapan dokumentasi (25%) dan kematangan arsitektur (20%) karena testbed ini ditujukan sebagai wahana pembelajaran praktis mahasiswa yang menuntut stabilitas tinggi dan kemudahan instalasi. Open5GS memperoleh skor tertinggi (430) karena keunggulan antarmuka WebUI berbasis Node.js yang sangat memudahkan penyediaan (provisioning) data pelanggan (IMSI, K, OPc, dan DNN) secara visual tanpa harus melakukan manipulasi basis data mentah secara manual. Selain itu, implementasi Open5GS yang ditulis dalam bahasa C efisien dalam konsumsi sumber daya komputasi dan memori Linux kernel, sehingga ideal dijalankan pada mesin virtual kampus berkapasitas 2 vCore dan RAM 4 GB. Sebaliknya, free5GC memerlukan konsumsi sumber daya VM yang lebih besar dan mengalami overhead futex contention saat beban persinyalan bertambah, sedangkan OpenAirInterface (OAI) CN5G memiliki kurva pembelajaran serta dependensi konfigurasi berkas yang relatif rumit untuk penggelaran awal skala laboratorium pendidikan.

#### 3.5.3 Pemilihan Jaringan Akses Radio

Perbandingan perangkat lunak stasiun basis ditunjukkan pada Tabel 3.7. srsRAN Project dipilih karena arsitekturnya modular, dukungan terhadap pustaka UHD terdokumentasi baik, dan log NGAP serta GTP-U mudah diperiksa untuk keperluan pembelajaran.

Tabel 3.7 Matriks keputusan perangkat lunak stasiun basis

| Kriteria | Bobot | srsRAN Project | OAI gNB |
|---|---|---|---|
| Dokumentasi untuk SDR USRP dan pita n78 | 25 | 5 | 3 |
| Kemudahan kompilasi dan pemasangan | 20 | 4 | 2 |
| Unjuk kerja terdokumentasi publik | 20 | 4 | 4 |
| Kemudahan inspeksi log protokol | 20 | 5 | 3 |
| Kebutuhan sumber daya komputasi | 15 | 4 | 3 |
| Skor tertimbang | 100 | 445 | 300 |

Evaluasi perangkat lunak gNodeB pada Tabel 3.7 memprioritaskan ketersediaan dokumentasi integrasi terhadap radio SDR pada pita n78 (25%), kemudahan proses instalasi dan kompilasi (20%), serta transparansi inspeksi log protokol (20%). srsRAN Project terpilih dengan skor tertinggi (445) karena arsitekturnya yang sepenuhnya modular berbasis C++, dukungan pustaka UHD driver yang sangat matang untuk perangkat Ettus USRP, serta penerapan berkas konfigurasi terpusat berbasis format YAML yang terstruktur rapi. Keunggulan terpenting srsRAN untuk tujuan instruksional adalah format pencatatan log protokol persinyalan (RRC, NGAP, dan penanganan bidang pengguna GTP-U) yang detail dan mudah dibaca, sehingga sangat memudahkan mahasiswa dalam menganalisis prosedur registrasi dan melakukan debugging paket riil via Wireshark. Sementara itu, OAI gNB memiliki performa transmisi yang setara, namun kurva kompilasi kodenya jauh lebih curam dan rentan terhadap konflik dependensi pustaka sistem operasi.

#### 3.5.4 Pemilihan Perangkat SDR

Perbandingan perangkat radio ditunjukkan pada Tabel 3.8. LibreSDR B220 Mini dipilih karena harganya jauh lebih rendah daripada USRP buatan Ettus Research, memakai transceiver AD9361 yang sama dengan USRP B210, antarmukanya USB 3.0 sehingga tidak membutuhkan kartu jaringan khusus pada komputer induk, dan ukurannya portabel. USRP seri N membutuhkan antarmuka 10 GbE SFP+ dan harganya jauh lebih tinggi, USRP seri X berada di luar anggaran, sedangkan unit radio komersial dengan antarmuka O-RAN 7.2x tidak memberi akses ke lapisan fisik bagi mahasiswa.

Tabel 3.8 Matriks keputusan perangkat radio

| Kriteria | Bobot | LibreSDR B220 Mini | USRP N310 atau N320 | USRP X310 atau X410 | RU komersial |
|---|---|---|---|---|---|
| Harga terhadap anggaran | 30 | 5 | 2 | 1 | 1 |
| Kemudahan antarmuka dan portabilitas | 20 | 5 | 2 | 2 | 2 |
| Akses terhadap lapisan fisik | 20 | 5 | 5 | 5 | 1 |
| Dukungan UHD dan srsRAN | 15 | 4 | 4 | 4 | 2 |
| Kecukupan untuk lebar pita 20 MHz | 15 | 5 | 5 | 5 | 5 |
| Skor tertimbang | 100 | 485 | 335 | 305 | 195 |

Penilaian alternatif perangkat radio pada Tabel 3.8 didominasi oleh kesesuaian harga terhadap ketersediaan anggaran riset laboratorium (30%), kemudahan antarmuka fisik (20%), dan keterbukaan akses ke parameter lapisan fisik radio (20%). LibreSDR B220 Mini memperoleh skor tertinggi (485) karena faktor efisiensi biaya serta kepraktisan antarmuka USB 3.0 (plug-and-play) yang kompatibel langsung dengan komputer induk (host) tanpa memerlukan kartu jaringan optik khusus (NIC 10 GbE SFP+) maupun generator pewaktu eksternal (PTP Grandmaster) yang mahal. Nilai dukungan UHD dan srsRAN diberi 4 karena kompatibilitasnya dengan UHD dinyatakan penjual, bukan dukungan resmi Ettus Research. Frekuensi operasionalnya yang menjangkau hingga 6 GHz telah memenuhi syarat pengujian pita n78 (3,5 GHz) pada lebar pita 20 MHz. Sebagai perbandingan, USRP Seri N dan Seri X memiliki unjuk kerja pemrosesan dan lebar pita yang lebih tinggi namun harganya melampaui alokasi dana laboratorium kampus, sedangkan Radio Unit (RU) komersial O-RAN memiliki arsitektur firmware tertutup yang tidak memungkinkan mahasiswa mengeksplorasi lapisan fisik radio secara leluasa.

#### 3.5.5 Pemilihan Spektrum Frekuensi

Penetapan pita frekuensi kerja merupakan keputusan krusial yang menentukan kompatibilitas perangkat keras pemancar, dukungan perangkat pengguna komersial, serta kepatuhan hukum terhadap regulasi telekomunikasi nasional. Mengacu pada pemetaan alokasi frekuensi standar 3GPP dan regulasi spektrum di Indonesia, terdapat beberapa kandidat rentang frekuensi yang dapat dipertimbangkan dalam penggelaran jaringan nirkabel, yakni pita tidak berlisensi (unlicensed ISM band), pita gelombang milimeter (Frequency Range 2, mmWave), serta pita menengah (Frequency Range 1, C-Band). Untuk memperoleh konfigurasi frekuensi yang mampu beroperasi secara stabil dalam batas kemampuan perangkat keras serta aman dari potensi interferensi luar ruangan, ketiga alternatif spektrum tersebut dievaluasi secara sistematis menggunakan matriks pengambilan keputusan berdasarkan aspek teknis, ekonomi, dan ketersediaan.

Tabel 3.9 Matriks keputusan spektrum frekuensi

| Kriteria | Bobot | Pita n78 (3,5GHz) | Pita n258 (26GHz) | Pita ISM (2,4 GHz dan 5 GHz) |
|---|---|---|---|---|
| Kecocokan dengan perangkat SDR | 30 | 5 | 1 | 4 |
| Kecocokan dengan perangkat 5G komersial | 25 | 5 | 2 | 1 |
| Kompatibilitas konfigurasi software | 20 | 5 | 2 | 2 |
| Kepatuhan terhadap regulasi | 15 | 3 | 3 | 5 |
| Efisiensi biaya perangkat pendukung | 10 | 4 | 1 | 5 |
| Skor tertimbang | 100 | 460 | 175 | 310 |

Berdasarkan hasil evaluasi pada Tabel 3.9, Pita n78 (3,5 GHz) terpilih sebagai spektrum frekuensi operasi utama dengan memperoleh total skor tertimbang tertinggi sebesar 460, mengungguli Pita izin kelas (ISM) dengan skor 310 serta Pita n258 (26 GHz) yang hanya memperoleh skor 175. Keunggulan Pita n78 terletak pada pemenuhan kriteria teknis dan ketersediaan perangkat dengan bobot tertinggi, yakni kecocokan dengan perangkat SDR (bobot 30, skor 5), kecocokan dengan perangkat 5G komersial (bobot 25, skor 5), serta kompatibilitas konfigurasi software (bobot 20, skor 5). Frekuensi 3,5 GHz berada tepat di tengah rentang kerja perangkat keras LibreSDR B220 Mini (70 MHz hingga 6 GHz), menggunakan mode Time Division Duplex (TDD) yang efisien untuk satu unit radio, serta didukung secara bawaan (native) oleh modem smartphone 5G komersial maupun profil konfigurasi srsRAN. Sebaliknya, Pita n258 (26 GHz, mmWave) digugurkan karena melampaui batas spesifikasi frekuensi perangkat LibreSDR B220 Mini serta menuntut pengadaan perangkat pemancar gelombang milimeter yang melanggar batasan efisiensi biaya perangkat pendukung (bobot 10, skor 1). Sementara itu, meskipun Pita izin kelas (ISM 2,4 GHz dan 5 GHz) memperoleh skor tertinggi pada aspek kepatuhan terhadap regulasi (bobot 15, skor 5) karena bersifat bebas lisensi, pita ini tidak dapat dipilih karena secara teknis tidak didukung oleh modem seluler standar pada smartphone komersial untuk memindai sinyal 3GPP 5G NR (skor 1). Sebagai bentuk mitigasi terhadap perolehan skor moderat pada aspek kepatuhan terhadap regulasi untuk Pita n78 (skor 3) yang merupakan spektrum berlisensi, pengoperasian sistem dalam proyek ini dibatasi secara ketat hanya pada skenario pengujian dalam ruangan tertutup (indoor laboratory) dengan pengaturan daya pancar (Tx Gain) rendah pada perangkat lunak srsRAN. Apabila daya pancar minimum masih menghasilkan cakupan melebihi area pengujian, atenuator RF dipasang pada port pemancar SDR untuk meredam daya keluaran sebelum diteruskan ke antena. Langkah rekayasa ini memastikan sinyal tetap terisolasi di area pengujian dan tidak menimbulkan interferensi terhadap jaringan telekomunikasi komersial di luar gedung.

### Perancangan Sistem

#### 3.6.1 Arsitektur Umum Sistem

Sistem ditempatkan pada dua lokasi, seperti ditunjukkan pada Gambar 3.2. Di Kampus Sudirman terdapat tiga mesin virtual yang saat ini masing-masing berspesifikasi 2 vCore, memori 4 GB, penyimpanan 30 GB, dan sistem operasi Ubuntu 24 LTS. VM-1 menjalankan fungsi bidang kendali Open5GS, yaitu NRF, SCP, AMF, SMF, AUSF, UDM, UDR, PCF, NSSF, dan BSF, beserta basis data MongoDB untuk data pelanggan (Open5GS, n.d.). VM-2 menjalankan UPF yang memproses bidang pengguna dan translasi alamat (network address translation, NAT) menuju jaringan eksternal. VM-3 menjalankan server pengukuran iperf3 dan perkakas pemantau. Di Kampus Bukit Jimbaran, stasiun basis srsRAN dijalankan pada PC laboratorium program studi yang dipasang sistem operasi Linux (Ubuntu), terhubung ke LibreSDR B220 Mini melalui USB 3.0 dan pustaka UHD, serta tersambung dengan kabel LAN ke switch jaringan kampus di laboratorium. Kebutuhan sumber daya setiap mesin virtual, kebutuhan jaringan antarkampus, dan akses internet untuk pengujian dirumuskan dalam dokumen spesifikasi teknis yang diajukan secara resmi melalui program studi kepada Direktorat Transformasi Digital Universitas Udayana.

Smartphone terhubung melalui antarmuka radio ke stasiun basis melalui antena yang terpasang pada SDR. Pesan bidang kendali diteruskan ke VM-1 melalui antarmuka N2 (SCTP port 38412), sedangkan lalu lintas data disalurkan ke VM-2 melalui terowongan GTP-U pada antarmuka N3 (UDP port 2152), lalu diteruskan melalui antarmuka N6 ke server pengukuran VM-3 dan ke internet melalui jaringan kampus. Akses internet bagi perangkat pengguna dibuka untuk keperluan pengujian sesuai izin pengelola jaringan kampus. Gambar 3.2 menunjukkan topologi logis, bukan susunan fisik switch dan router kampus. VM-1 dan VM-2 terhubung melalui antarmuka N4 (UDP port 8805). Jalur N2 dan N3 memakai sambungan kabel LAN, bukan Wi-Fi, agar hasil pengukuran 5G tidak dibatasi jaringan Wi-Fi. Keterjangkauan port, laju, MTU, dan latensi jalur antarkampus diverifikasi sebelum implementasi, dan latensi jalur tersebut diukur serta dilaporkan terpisah. UERANSIM juga dijalankan pada laptop uji di lokasi pengujian untuk menguji fungsi jaringan inti tanpa perangkat radio.

![gambar 24](gambar/g24.png)

Gambar 3.2 Topologi sistem 5G SA privat pada dua lokasi kampus

#### 3.6.2 Perangkat Pengguna

Perangkat pengguna yang tersedia adalah iPhone 12 mini, iPhone 16 Pro, dan Samsung A34. Dokumentasi srsRAN mencatat bahwa kompatibilitas perangkat pengguna komersial dengan jaringan privat berbeda antarmodel, dan beberapa smartphone Android memutus sambungan apabila layanan IMS tidak tersedia (srsRAN Project, n.d.). Karena itu, dukungan pita n78 dan mode SA pada setiap tipe, serta kesesuaian dengan jaringan privat, diverifikasi sebelum pengujian dilakukan, dan perangkat yang tidak kompatibel dicatat sebagai temuan, bukan dianggap kegagalan sistem. Sebagai jalur cadangan, perangkat pengguna berbasis perangkat lunak UERANSIM dijalankan pada laptop uji di lokasi pengujian untuk memverifikasi registrasi, sesi data, dan pengujian banyak perangkat tanpa bergantung pada smartphone maupun perangkat radio. Hasil kedua jalur dilaporkan terpisah. Berdasarkan spesifikasi produsen untuk iPhone dan basis data spesifikasi GSMArena untuk Samsung, ketiga perangkat mendukung pita n78, yaitu iPhone 12 mini model A2176 (Apple, n.d.-b), iPhone 16 Pro model A3293 dan A3296 (Apple, n.d.-c), serta Samsung Galaxy A34 5G model SM-A346E yang juga mendukung mode SA (GSMArena, n.d.). Nomor model tersebut sesuai dengan unit yang dipakai tim. Untuk iPhone, Apple mensyaratkan iOS 17 atau lebih baru, kartu SIM yang disiapkan khusus untuk jaringan privat, mode 5G SA yang diaktifkan secara manual, serta penyamaran identitas pelanggan (Apple, n.d.-a). Oleh karena itu, Samsung Galaxy A34 dijadikan perangkat pengguna utama, sedangkan iPhone diuji sebagai perangkat tambahan. UERANSIM merupakan implementasi bersumber terbuka perangkat pengguna dan stasiun basis 5G berbasis perangkat lunak (UERANSIM, n.d.). Perangkat lunak ini memungkinkan prosedur registrasi dan pembentukan sesi data diuji tanpa perangkat radio, sehingga dapat dijadikan jalur cadangan ketika smartphone belum kompatibel dan dapat menjalankan banyak perangkat pengguna sekaligus dengan mudah. Hasil pada jalur ini tidak mewakili kondisi radio nyata sehingga dilaporkan terpisah dari hasil smartphone. Apabila smartphone yang tersedia tidak dapat tersambung ke jaringan, modem 5G yang mendukung pita n78 pada mode SA digunakan sebagai perangkat pengguna alternatif. Dokumentasi srsRAN mencantumkan modul Simcom SIM8262E-M2 dan Telit FN990A28 sebagai perangkat yang telah diuji pada pita n78 dengan lebar pita 20 MHz (srsRAN Project, n.d.).

#### 3.6.3 Parameter Konfigurasi

Parameter konfigurasi yang direncanakan ditunjukkan pada Tabel 3.10.

Tabel 3.10 Rancangan parameter konfigurasi

| Parameter | Nilai rencana | Keterangan |
|---|---|---|
| Mode operasi | Standalone | Menampilkan seluruh prosedur 5G |
| Pita frekuensi | n78 | Pita menengah dengan TDD |
| Frekuensi tengah | 3540 MHz | Nomor kanal 636000 |
| Lebar pita | 20 MHz | Menekan beban prosesor dan laju cuplik; AD9361 mendukung hingga 56 MHz |
| Jarak subpembawa | 30 kHz | Numerologi indeks 1 |
| Jumlah RB | 51 | Konsekuensi lebar pita dan jarak subpembawa |
| Pola TDD | Berorientasi arah turun | Menyesuaikan lalu lintas akses data |
| Jumlah lapisan ruang | 1 | Keterbatasan USB 3.0 dan lingkup |
| Identitas jaringan (PLMN) | MCC 001, MNC 01 | Sama dengan Tabel 3.4 |
| Kode area pelacakan | 1 | Sama pada AMF dan stasiun basis |
| Rentang alamat perangkat | 10.45.0.0/16 | Bawaan Open5GS pada antarmuka ogstun |
| Alamat AMF (N2) | Alamat VM-1 pada jaringan kampus, SCTP port 38412 | Harus terjangkau dari Kampus Bukit Jimbaran |
| Alamat GTP-U UPF (N3) | Alamat VM-2 pada jaringan kampus, UDP port 2152 | Harus terjangkau dari Kampus Bukit Jimbaran |
| MTU antarmuka ogstun dan jalur N3 | Ditetapkan setelah uji jalur antarkampus | Menghindari fragmentasi akibat kepala GTP-U |

Seluruh parameter diperiksa konsistensinya antarberkas konfigurasi sebelum penggelaran, karena ketidakcocokan satu parameter antarberkas merupakan penyebab kegagalan yang sulit didiagnosis.

#### 3.6.4 Perhitungan Perancangan

Perkiraan laju data puncak dihitung dengan Persamaan (2) dan hasilnya ditunjukkan pada Tabel 2.3. Pada konfigurasi satu lapisan, 64-QAM, 51 RB, dan proporsi arah turun 0,7 diperoleh perkiraan 57,3 Mbps sehingga target lebih dari 30 Mbps memiliki margin sekitar 47%. Dibagi lebar pita 20 MHz, nilai tersebut setara efisiensi spektral sekitar 2,9 bit/s/Hz, sedangkan target 30 Mbps setara 1,5 bit/s/Hz. Karena lebar pita 20 MHz jauh lebih sempit daripada lebar pita kanal 5G pada umumnya, laju data absolut tidak dapat dibandingkan langsung dengan 5G komersial, sehingga hasil pengukuran juga dilaporkan sebagai efisiensi spektral dan dibandingkan dengan nilai teoretis tersebut.

Kebutuhan laju cuplik sebanding dengan lebar pita kanal. Pada lebar pita 20 MHz, laju cuplik yang dibutuhkan berada pada kisaran 23 juta cuplikan per detik per kanal. Nilai ini jauh di bawah batas antarmuka USB 3.0 untuk satu kanal. Pengujian laju cuplik tetap dilakukan pada fase verifikasi perangkat sebelum konfigurasi ditetapkan.

Untuk ketersediaan, apabila target sebesar 99% diamati selama 24 jam, toleransi waktu henti adalah 1% dari 24 jam, yaitu sekitar 14,4 menit. Dengan interval pemeriksaan 60 detik, hal ini berarti tidak lebih dari 14 pemeriksaan yang boleh menunjukkan kegagalan. Nilai target ketersediaan final ditetapkan pada B-200.

#### 3.6.5 Rancangan Keandalan dan Keamanan

Seluruh fungsi jaringan dijalankan sebagai layanan sistem dengan konfigurasi pemulihan otomatis apabila terjadi kegagalan proses. Skrip pemantau merekam status layanan beserta penanda waktu pada interval tetap sehingga waktu dan durasi kegagalan dapat direkonstruksi untuk analisis akar masalah. Kredensial kartu pelanggan disimpan terpisah dari lumbung kode publik, dan data tangkapan lalu lintas disaring sebelum dilampirkan pada laporan karena berpotensi memuat informasi sensitif.

### Rencana Pengujian

Pengujian dilakukan bertahap, dimulai dari jalur yang tidak bergantung pada perangkat radio, dilanjutkan pengujian bidang pengguna, kemudian jalur radio, dan diakhiri pengujian ketersediaan serta perbandingan dengan Wi-Fi kampus. Pengujian radio dilakukan di Kampus Bukit Jimbaran, sedangkan jaringan inti dan server pengukuran berada di Kampus Sudirman. Target setiap parameter beserta dasar penetapannya diuraikan pada Subbab 2.2.7.3 (Tabel 2.4), sedangkan target dan kriteria penerimaan yang dipakai untuk menilai hasil ditunjukkan pada Tabel 3.11.

Tabel 3.11 Ringkasan rancangan pengujian

| Kode | Pengujian | Target | Pengulangan | Kriteria penerimaan |
|---|---|---|---|---|
| V1 | Waktu registrasi | Ditetapkan pada B-200 | 10 kali | Mayoritas percobaan memenuhi ambang, sebaran dilaporkan |
| V2 | Laju data dan efisiensi spektral | Lebih dari 30 Mbps (arah turun), setara sekurang-kurangnya 1,5 bit/s/Hz | 5 kali per konfigurasi | Median memenuhi target |
| V3 | Latensi RTT segmen jaringan 5G | Rata-rata kurang dari 35 ms, tidak termasuk jalur antarkampus | 1.000 paket, 3 sesi | Rata-rata segmen 5G memenuhi target; rata-rata, median, persentil ke-95 dan ke-99 RTT total dan jalur antarkampus dilaporkan |
| V4 | Kehilangan paket | Kurang dari 0,1% | 10.000 paket | Proporsi kehilangan memenuhi target |
| V5 | Jumlah perangkat simultan | Dicatat dari hasil pengujian | 3 kali | Seluruh perangkat teregistrasi dan menyalurkan data |
| V6 | Keberhasilan otentikasi dan kerahasiaan lalu lintas | Tanpa kegagalan otentikasi; SUPI tidak terbaca dan pesan NAS terenkripsi pada N2 | 20 percobaan, 3 tangkapan | Tidak ditemukan kegagalan otentikasi, SUPI terbuka, atau pesan NAS terbuka pada N2 |
| V7 | Ketersediaan layanan | Ditetapkan pada B-200 | 1 kali, 24 jam | Proporsi pemeriksaan berhasil memenuhi ambang |
| V8 | Perbandingan dengan Wi-Fi kampus | Unjuk kerja 5G lebih baik | 3 sesi per jaringan | Laju data, latensi, dan stabilitas dibandingkan pada lokasi sama |

Pengujian radio dilakukan di dalam ruangan dengan penguatan pancar diatur serendah mungkin sehingga cakupan sinyal terbatas pada area pengujian. Apabila cakupan masih melebihi area pengujian, atenuator RF dipasang pada port pemancar SDR. Sambungan berkabel langsung ke smartphone tidak dapat dilakukan karena smartphone komersial tidak memiliki port antena eksternal, sehingga pengujian dengan smartphone selalu dilakukan melalui udara dengan daya terbatas. Kondisi pengujian tersebut dinyatakan secara terbuka pada penyajian hasil.

#### 3.7.1 Pengujian Waktu Registrasi (V1)

Perangkat dilepas dari jaringan lalu diminta registrasi ulang. Penanda awal dan akhir diambil pada VM-1 dari tangkapan paket antarmuka N2, yaitu saat AMF menerima NGAP Initial UE Message yang membawa permintaan registrasi dan saat AMF menerima NGAP PDU Session Resource Setup Response. Nilai ini tidak mencakup prosedur radio sebelum permintaan tiba di AMF. Untuk keperluan penelusuran log, seluruh mesin disinkronkan ke server NTP yang sama dan selisih jamnya dicatat. Prosedur diulang sepuluh kali dengan jeda yang cukup agar kondisi awal setiap percobaan setara. Format pencatatan ditunjukkan pada Tabel 3.12.

Tabel 3.12 Rencana Pengukuran Waktu Registrasi

| No | Penanda Awal: NGAP Initial UE Message (N2) | Penanda Akhir: PDU Session Resource Setup Response (N2) | Waktu Registrasi (ms) | Status |
|---|---|---|---|---|
| 1 |  |  |  |  |
| 2 |  |  |  |  |
| 3 |  |  |  |  |
| 4 |  |  |  |  |
| 5 |  |  |  |  |
| 6 |  |  |  |  |
| 7 |  |  |  |  |
| 8 |  |  |  |  |
| 9 |  |  |  |  |
| 10 |  |  |  |  |

#### 3.7.2 Pengujian Laju Data dan Efisiensi Spektral (V2)

iperf3 dijalankan sebagai server pada VM-3 dan sebagai klien pada perangkat pengguna. Sebelum pengukuran, akses ke jaringan eksternal diverifikasi dari perangkat pengguna dengan ping ke alamat di luar jaringan kampus dan resolusi nama domain untuk memastikan Tujuan 2 tercapai. Pengukuran arah turun dan arah naik dilakukan terpisah selama 60 detik dengan protokol TCP dan UDP, diulang lima kali untuk setiap konfigurasi. Seluruh nilai dicatat bersama penggunaan prosesor pada komputer stasiun basis dan VM-2 karena keterbatasan prosesor merupakan penyebab lazim penurunan laju data. Format pencatatan ditunjukkan pada Tabel 3.13.

Tabel 3.13 Rencana Pengukuran Laju Data dan Efisiensi Spektral (Konfigurasi: TCP dan UDP)

| No | Laju Data Arah Turun (Mbps) | Efisiensi Spektral Arah Turun (bit/s/Hz) | Laju Data Arah Naik (Mbps) | Beban Prosesor Komputer Stasiun Basis (%) |
|---|---|---|---|---|
| 1 |  |  |  |  |
| 2 |  |  |  |  |
| 3 |  |  |  |  |
| 4 |  |  |  |  |
| 5 |  |  |  |  |

#### 3.7.3 Pengujian Latensi RTT dan Kehilangan Paket (V3 dan V4)

Latensi diukur dengan ping 1.000 paket berinterval 0,2 detik dari perangkat pengguna ke VM-3 (RTT total). Pada sesi yang sama, RTT jalur antarkampus diukur dari komputer stasiun basis ke VM-3 melalui kabel LAN. RTT segmen jaringan 5G diperkirakan dengan Persamaan (7), dan nilai inilah yang dibandingkan dengan target rata-rata kurang dari 35 ms. Target tersebut mengacu pada hasil pengujian srsRAN dengan arsitektur Split-8 pada pita n78 berlebar pita 20 MHz, yaitu 32,87 ms (Zhou et al., 2025). Pengujian rujukan memakai MIMO 2×2 dan modul 5G, sehingga kondisinya tidak sama dengan penelitian ini dan target tidak terjamin tercapai. Untuk setiap ukuran dilaporkan nilai minimum, rata-rata, median, maksimum, serta persentil ke-95 dan ke-99. Kehilangan paket diukur dengan sepuluh ribu paket sambil mencatat paket yang tidak memperoleh balasan. Format pencatatan ditunjukkan pada Tabel 3.14 dan Tabel 3.15.

Tabel 3.14 Rencana Pengukuran Latensi RTT (1.000 Paket per Sesi)

| Sesi dan Ukuran | Minimum (ms) | Rata-Rata (ms) | Median (ms) | Persentil ke-95 (ms) | Persentil ke-99 (ms) |
|---|---|---|---|---|---|
| 1: Total (perangkat pengguna ke VM-3) |  |  |  |  |  |
| 1: Jalur antarkampus |  |  |  |  |  |
| 1: Segmen 5G (perkiraan) |  |  |  |  |  |
| 2: Total (perangkat pengguna ke VM-3) |  |  |  |  |  |
| 2: Jalur antarkampus |  |  |  |  |  |
| 2: Segmen 5G (perkiraan) |  |  |  |  |  |
| 3: Total (perangkat pengguna ke VM-3) |  |  |  |  |  |
| 3: Jalur antarkampus |  |  |  |  |  |
| 3: Segmen 5G (perkiraan) |  |  |  |  |  |

Tabel 3.15 Rencana Pengukuran Kehilangan Paket (10.000 Paket)

| Jumlah Paket Terkirim | Jumlah Paket Diterima | Jumlah Paket Hilang | Proporsi Kehilangan Paket (%) | Status Target (< 0,1%) |
|---|---|---|---|---|
| 10.000 |  |  |  |  |

#### 3.7.4 Pengujian Jumlah Perangkat Simultan (V5)

Perangkat pengguna diaktifkan bertahap dan pada setiap penambahan dicatat keberhasilan registrasi serta laju data masing-masing perangkat. Pengujian ini diharapkan memperlihatkan pembagian sumber daya radio, yaitu laju data per perangkat menurun seiring bertambahnya perangkat aktif. Kriteria penerimaan difokuskan pada keberhasilan seluruh perangkat memperoleh layanan. Untuk setiap perangkat dijalankan satu proses server iperf3 pada VM-3 dengan port yang berbeda. Format pencatatan ditunjukkan pada Tabel 3.16.

Tabel 3.16 Rencana Pengukuran Kapasitas Perangkat Simultan

| No | Jumlah Perangkat Aktif | Status Registrasi Seluruh Perangkat | Laju Data Perangkat 1 (Mbps) | Laju Data Perangkat 2 (Mbps) | Laju Data Perangkat-n (Mbps) | Total Laju Data Sel (Mbps) |
|---|---|---|---|---|---|---|
| 1 |  |  |  |  |  |  |
| 2 |  |  |  |  |  |  |
| 3 |  |  |  |  |  |  |

#### 3.7.5 Pengujian Keberhasilan Otentikasi dan Kerahasiaan Lalu Lintas (V6)

Keberhasilan otentikasi diuji dengan mengulang registrasi sebanyak 20 kali dan memeriksa log AMF dan AUSF. Kerahasiaan lalu lintas diuji dengan menangkap paket pada antarmuka N2 di VM-1 menggunakan tcpdump, lalu dibedah dengan Wireshark. Pemeriksaan difokuskan pada identitas pelanggan yang harus dikirim dalam bentuk tersembunyi (SUCI), bukan identitas permanen (SUPI), serta pesan NAS yang harus terenkripsi setelah prosedur pengamanan. Karena itu, skema perlindungan SUCI selain null-scheme digunakan pada kartu dan UDM, dan algoritma enkripsi NAS selain NEA0 dipilih pada AMF (3GPP, 2026d). Data pengguna pada antarmuka N3 dikirim dalam terowongan GTP-U tanpa enkripsi karena IPsec tidak diterapkan, sehingga kerahasiaan lalu lintas N3 berada di luar lingkup pengujian dan dicatat sebagai batasan. Format pencatatan ditunjukkan pada Tabel 3.17 dan Tabel 3.18.

Tabel 3.17 Rencana Pengujian Keberhasilan Otentikasi

| No | Status Log AMF | Status Log AUSF | Hasil Otentikasi (Berhasil atau Gagal) |
|---|---|---|---|
| 1 |  |  |  |
| 2 |  |  |  |
| 3 |  |  |  |
| _ |  |  |  |
| 20 |  |  |  |

Tabel 3.18 Rencana Pengujian Kerahasiaan Lalu Lintas pada Antarmuka N2 (Wireshark)

| No | Antarmuka | Status Identitas Pelanggan (SUCI atau SUPI Terbuka) | Status Pesan NAS (Terenkripsi atau Terbuka) |
|---|---|---|---|
| 1 | N2 |  |  |
| 2 | N2 |  |  |
| 3 | N2 |  |  |

#### 3.7.6 Pengujian Ketersediaan Layanan (V7)

Skrip pemantau dijalankan berturut-turut selama periode pengamatan dengan interval pemeriksaan 60 detik. Setiap pemeriksaan mencatat status seluruh fungsi jaringan, antarmuka bidang pengguna, dan keberhasilan uji sambungan sederhana. Setiap kegagalan dicatat beserta waktu dan durasinya. Komputer stasiun basis dan SDR dibiarkan menyala selama periode pengamatan 24 jam, sehingga ruang dan izin penggunaan di lokasi pengujian perlu disiapkan. Format pencatatan ditunjukkan pada Tabel 3.19.

Tabel 3.19 Rencana Pengujian Ketersediaan Layanan selama 24 Jam

| Komponen atau Fungsi yang Dipantau | Total Pemeriksaan | Jumlah Berhasil | Jumlah Gagal | Total Durasi Gagal (Menit) | Proporsi Ketersediaan (%) |
|---|---|---|---|---|---|
| Fungsi Jaringan Inti | 1.440 |  |  |  |  |
| Bidang Pengguna (UPF dan Antarmuka Data) | 1.440 |  |  |  |  |
| Jaringan Akses Radio (srsRAN dan SDR) | 1.440 |  |  |  |  |
| Keberhasilan Uji Sambungan (Ping) | 1.440 |  |  |  |  |

#### 3.7.7 Perbandingan dengan Wi-Fi kampus

Pengukuran iperf3 dan ping diulang pada jaringan Wi-Fi kampus menggunakan server pengukuran yang sama, yaitu VM-3, sehingga kedua jaringan diukur dengan alat dan metode setara. Prosedur ini berbeda dari pengukuran awal pada B-100 yang memakai server pada jaringan lokal yang sama. Kedua jaringan diukur pada lokasi, rentang waktu, perangkat, server iperf3, dan titik jarak yang sama, pada jam sibuk dan jam sepi. Kuat sinyal, lebar kanal, dan jumlah pengguna yang diketahui dicatat. Latensi Wi-Fi dibandingkan dengan RTT total 5G dari perangkat pengguna ke VM-3. Hasil menggambarkan kondisi layanan saat pengujian, bukan perbandingan kemampuan teknologi. Format pencatatan ditunjukkan pada Tabel 3.20.

Tabel 3.20 Rencana Pengukuran Perbandingan dengan Wi-Fi Kampus

| No | Jenis Jaringan | Laju Data Turun (Mbps) | Laju Data Naik (Mbps) | Latensi Rata-Rata dan Median (ms) | Kehilangan Paket (%) |
|---|---|---|---|---|---|
| 1 | 5G Privat |  |  |  |  |
|  | Wi-Fi Kampus |  |  |  |  |
| 2 | 5G Privat |  |  |  |  |
|  | Wi-Fi Kampus |  |  |  |  |
| 3 | 5G Privat |  |  |  |  |
|  | Wi-Fi Kampus |  |  |  |  |

#### 3.7.8 Pencatatan dan Pengolahan Data

Data mentah disimpan dalam berkas terpisah per sesi dengan penamaan yang memuat kode pengujian, konfigurasi, dan penanda waktu, disertai lembar keterangan seluruh variabel kontrol yang berlaku. Pengolahan data dilakukan dengan skrip agar dapat diulang dan diperiksa. Hasil akhir disajikan pada dokumen B-400 dalam bentuk tabel perbandingan antara target dan capaian aktual, disertai grafik dan analisis kegagalan apabila terdapat parameter yang tidak memenuhi target. Untuk latensi, RTT total, RTT jalur antarkampus, dan perkiraan RTT segmen jaringan 5G disajikan terpisah.

## DAFTAR PUSTAKA

3GPP. (2026a). TS 23.501 V19.9.0: System architecture for the 5G System (5GS). 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/123500_123599/123501/

3GPP. (2026b). TS 29.244 V19.6.0: Interface between the Control Plane and the User Plane nodes. 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/129200_129299/129244/

3GPP. (2026c). TS 29.281 V19.2.0: GPRS Tunnelling Protocol User Plane (GTPv1-U). 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/129200_129299/129281/

3GPP. (2026d). TS 33.501 V19.7.0: Security architecture and procedures for 5G System. 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/133500_133599/133501/

3GPP. (2026e). TS 38.104 V19.6.0: NR; Base Station (BS) radio transmission and reception. 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/138100_138199/138104/

3GPP. (2026f). TS 38.211 V19.5.0: NR; Physical channels and modulation. 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/138200_138299/138211/

3GPP. (2026g). TS 38.214 V19.5.0: NR; Physical layer procedures for data. 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/138200_138299/138214/

3GPP. (2026h). TS 38.306 V19.4.0: NR; User Equipment (UE) radio access capabilities. 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/138300_138399/138306/

3GPP. (2026i). TS 38.413 V19.4.0: NG-RAN; NG Application Protocol (NGAP). 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/138400_138499/138413/

3GPP. (2026j). TS 37.340 V19.2.0: NR; Multi-connectivity; Overall description; Stage-2. 3rd Generation Partnership Project. https://www.etsi.org/deliver/etsi_ts/137300_137399/137340/

Akeela, R., & Dezfouli, B. (2018). Software-defined radios: Architecture, state-of-the-art, and challenges. Computer Communications, 128, 106–125. https://doi.org/10.1016/j.comcom.2018.07.012

Analog Devices. (n.d.). AD9361: RF agile transceiver. https://www.analog.com/en/products/ad9361.html

Apple. (n.d.-a). Apple Platform Deployment: Private cellular networks for Apple devices. https://support.apple.com/guide/deployment/depac6747317/web

Apple. (n.d.-b). iPhone 12 mini technical specifications. https://support.apple.com/kb/SP829

Apple. (n.d.-c). iPhone technical specifications. https://support.apple.com/specs/iphone

Benetel. (n.d.). RAN550 and RAN650 radio units. https://benetel.com/

bkerler. (n.d.). LibreSDR_UHD_B220_Mini_FPGA [Kode sumber]. GitHub. https://github.com/bkerler/LibreSDR_UHD_B220_Mini_FPGA

Cisco Systems. (2021). Cisco HyperFlex HX220c M5, HX220c M5 All Flash, and HX220c M5 All NVMe nodes data sheet. https://www.cisco.com/c/en/us/products/collateral/hyperconverged-infrastructure/hyperflex-hx-series/hx220c-m5-ds.html

Ettus Research. (n.d.-a). USRP B200mini data sheet. https://www.ettus.com/wp-content/uploads/2019/01/USRP_B200mini_Data_Sheet.pdf

Ettus Research. (n.d.-b). USRP host performance tuning tips and tricks. https://kb.ettus.com/USRP_Host_Performance_Tuning_Tips_and_Tricks

Ettus Research. (n.d.-c). USRP N310. https://www.ettus.com/all-products/usrp-n310/

Ettus Research. (n.d.-d). USRP X310. https://www.ettus.com/all-products/x310-kit/

Ferguson, A. E., Pawar, U., Wang, T., & Marina, M. K. (2025). Campus5G: A campus scale private 5G Open RAN testbed. arXiv:2506.23740. https://arxiv.org/abs/2506.23740

free5GC. (n.d.). free5GC. https://free5gc.org/

free5GC. (n.d.). free5GC. https://free5gc.org/

GSMArena. (n.d.). Samsung Galaxy A34 full phone specifications. https://www.gsmarena.com/samsung_galaxy_a34-12074.php

IEEE. (2021a). IEEE standard for information technology—Telecommunications and information exchange between systems—Local and metropolitan area networks—Specific requirements—Part 11: Wireless LAN medium access control (MAC) and physical layer (PHY) specifications (IEEE Std 802.11-2020). IEEE.

IEEE. (2021b). IEEE standard for information technology—Telecommunications and information exchange between systems—Local and metropolitan area networks—Specific requirements—Part 11: Wireless LAN medium access control (MAC) and physical layer (PHY) specifications, Amendment 1: Enhancements for high-efficiency WLAN (IEEE Std 802.11ax-2021). IEEE. https://doi.org/10.1109/IEEESTD.2021.9442429

Kizilkaya, B., Zhao, G., Sambo, Y. A., Li, L., & Imran, M. A. (2021). 5G-enabled education 4.0: Enabling technologies, challenges, and solutions. IEEE Access, 9, 166962–166969. https://doi.org/10.1109/ACCESS.2021.3136361

LibreSDR. (n.d.). Quick start guide: B210/B220mini [Panduan pengguna]. Manuals+. https://manuals.plus/m/92e692249dc5388461973d35c92baea84671d1c2b13865edf96588e0419bcf04

Mamushiane, L., Lysko, A., Kobo, H., & Mwangama, J. (2023). Deploying a stable 5G SA testbed using srsRAN and Open5GS: UE integration and troubleshooting towards network slicing. 2023 International Conference on Artificial Intelligence, Big Data, Computing and Data Communication Systems (icABCD), 1–10. https://doi.org/10.1109/icABCD59051.2023.10220512

Mijumbi, R., Serrat, J., Gorricho, J.-L., Bouten, N., De Turck, F., & Boutaba, R. (2016). Network function virtualization: State-of-the-art and research challenges. IEEE Communications Surveys & Tutorials, 18(1), 236–262. https://doi.org/10.1109/COMST.2015.2477041

Mukute, T., Mamushiane, L., Lysko, A. A., Modroiu, E.-R., Magedanz, T., & Mwangama, J. (2024). Control plane performance benchmarking and feature analysis of popular open-source 5G core networks: OpenAirInterface, Open5GS, and free5GC. IEEE Access, 12, 113336–113360. https://doi.org/10.1109/ACCESS.2024.3441725

Nurakhov, Y., & Marlambekov, D. (2025). Implementation of a reproducible 5G standalone testbed using open-source components. Journal of Problems in Computer Science and Information Technologies, 3(4). https://doi.org/10.26577/jpcsit202544

Open5GS. (n.d.). Open5GS documentation. https://open5gs.org/open5gs/docs/

OpenAirInterface Software Alliance. (n.d.). OpenAirInterface. https://openairinterface.org/

Peraturan Menteri Komunikasi dan Informatika Republik Indonesia Nomor 2 Tahun 2023 tentang Penggunaan Spektrum Frekuensi Radio Berdasarkan Izin Kelas.

Peraturan Menteri Komunikasi dan Informatika Republik Indonesia Nomor 7 Tahun 2021 tentang Penggunaan Spektrum Frekuensi Radio. Berita Negara Republik Indonesia Tahun 2021 Nomor 305.

Pineda, D., Harrilal-Parchment, R., Akkaya, K., Ibrahim, A., & Perez-Pons, A. (2023). Design and analysis of an open-source SDN-based 5G standalone testbed. IEEE INFOCOM 2023 Workshops (INFOCOM WKSHPS), 1–6. https://doi.org/10.1109/INFOCOMWKSHPS57453.2023.10225862

Popa, V., Petrariu, A. I., Maftei, A. A., Mutescu, P. M., Lavric, A., Mihai, R. M., & Sultanoiu, C. P. (2026). Over-the-air performance evaluation of an open-source private 5G SA network for B5G experimentation. Sensors, 26(17), 5355. https://doi.org/10.3390/s26175355

Rafi, M., Pamungkas, M. P., & Yusnita, S. (2025). Analisis performa 5G NSA ISP Telkomsel di Sumatera Barat. Jupiter: Publikasi Ilmu Keteknikan Industri, Teknik Elektro dan Informatika, 3(1), 239–250. https://doi.org/10.61132/jupiter.v3i1.758

srsRAN Project. (n.d.). srsRAN Project documentation. https://docs.srsran.com/

Stoian, T.-C., Mihai, R.-M., Svertoka, E., Martian, A., & Pațachia-Sultanoiu, C. (2026). Open vs. commercial 5G SA deployments: Performance assessment. Technologies, 14(3), 177. https://doi.org/10.3390/technologies14030177

UERANSIM. (n.d.). UERANSIM: Open source 5G UE and RAN (gNodeB) implementation. https://github.com/aligungr/UERANSIM

VMware. (n.d.-a). What is a bare metal hypervisor? https://www.vmware.com/topics/bare-metal-hypervisor

VMware. (n.d.-b). vSphere virtual machine administration: USB configuration from an ESXi host to a virtual machine (vSphere 8.0). https://docs.vmware.com/en/VMware-vSphere/8.0/vsphere-vm-administration/GUID-EC20F765-4C1A-4D04-881A-945702328FEB.html

Zhou, Z., Khooi, X. Z., Permal, S. K., & Chan, M. C. (2025). ProtO-RU: An O-RAN Split-7.2 radio unit using SDRs. arXiv:2512.02398. https://arxiv.org/abs/2512.02398
