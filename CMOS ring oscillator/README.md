# Desain dan Simulasi CMOS Ring Oscillator
### Graciella Stephanie Manalu<br>5022241088<br>Divais Semikonduktor & Rangkaian Terintegrasi (kelas A)<br>Tugas Desain *Layout* CMOS Ring Oscillator<br>Oktober 2026
Perancangan desain skematik dan hasil simulasi rangkaian **CMOS *ring oscillator*** pada *software* **Xschem** dan simulator **Ngspice**, desain *layout* dan pemeriksaan *Design Rule Check* (DRC) pada *software* **Magic VLSI**, serta verifikasi *Layout Versus Schematic* (LVS) pada **Netgen** menggunakan **PDK SkyWater 130nm (`sky130A`)**.

---

## Alur Kerja
### Desain Skematik (Xschem)<br>
**skematik CMOS inverter $\rightarrow$ simbol CMOS inverter $\rightarrow$ 5-*stage* CMOS inverter membentuk skematik CMOS *ring oscillator* $\rightarrow$ simbol CMOS *ring oscillator* $\rightarrow$ rangkaian *testbench* CMOS *ring oscillator* $\rightarrow$ simulasi *pre-layout***
* Membuat rangkaian skematik dari modul CMOS inverter ber-*port*
  <p align="center">
    <img width="300" height="347" alt="cmos ring oscillator_inverter_schematic only_revisi" src="https://github.com/user-attachments/assets/245d386b-edd4-4928-8f94-9299c92f86c4" />
  <br>
  <em>Rangkaian Skematik CMOS Inverter sebagai Modul dengan Port</em>
  </p>
* Modul CMOS inverter ber-*port* tersebut dikonversi menjadi simbol
  <p align="center">
    <img width="545" height="146" alt="cmos ring oscillator_inverter_symbol only" src="https://github.com/user-attachments/assets/87f8e3ac-2975-456b-950f-bfd5b6907d2a" />
  <br>
  <em>Simbol Model CMOS Inverter</em>
  </p>
* Menyusun simbol CMOS inverter hasil konversi tersebut membentuk 5-*stage* CMOS inverter sehingga menjadi rangkaian skematik CMOS *ring oscillator*
  <p align="center">
    <img width="940" height="117" alt="cmos ring oscillator_ring oscillator_schematic only" src="https://github.com/user-attachments/assets/73a1de51-b100-4270-9f3e-19eab9089700" />
  <br>
  <em>Rangkaian Skematik CMOS Ring Oscillator</em>
  </p>
* Rangkaian skematik CMOS *ring oscillator* dikonversi menjadi simbol
  <p align="center">
    <img width="506" height="134" alt="cmos ring oscillator_ring oscillator_symbol only" src="https://github.com/user-attachments/assets/ba33d4e7-1703-45aa-8ac0-dfc3388fad85" />
  <br>
  <em>Simbol CMOS Ring Oscillator</em>
  </p>
* Simbol CMOS *ring oscillator* hasil konversi disusun menjadi rangkaian *testbench*
  <p align="center">
    <img width="725" height="185" alt="cmos_ring oscillator_xschem_tb schematic only" src="https://github.com/user-attachments/assets/90d7c477-baa9-41b2-bb3c-ce00d1227b84" />
  <br>
  <em>Rangkaian Skematik Testbench CMOS Ring Oscillator</em>
  </p>
* Menjalankan simulasi *pre-layout* berdasarkan rangkaian skematik *testbench* tersebut
  <p align="center">
    <img width="959" height="473" alt="cmos_ring oscillator_xschem_graph full screen" src="https://github.com/user-attachments/assets/7d86748c-ed3e-42b8-b2af-0f91f0946c0d" />
  <br>
  <em>Hasil Simulasi Pre-Layout Testbench</em>
  </p>
  <p align="center">
    <img width="412" height="365" alt="cmos_ring oscillator_xschem_detail_graph only 3" src="https://github.com/user-attachments/assets/4d011bb5-3a7c-427c-8d08-26f5749a9c06" />
  <br>
  <em>Detail Hasil Simulasi Pre-Layout Testbench</em>
  </p>
### Desain *Layout* dan Pemeriksaan *Error* DRC (Magic VLSI) serta Verifikasi LVS (Netgen)<br>
***layout* CMOS inverter $\rightarrow$ *layout* CMOS inverter sebagai modul dengan *port* $\rightarrow$ ekstrak untuk mendapatkan *file* SPICE-nya $\rightarrow$ cek LVS antara *file* SPICE skematik dan *layout***<br>
***routing* 5 modul CMOS inverter tanpa *port* $\rightarrow$ *layout* CMOS *ring oscillator* $\rightarrow$ ekstrak untuk mendapatkan *file* SPICE-nya $\rightarrow$ cek LVS antara *file* SPICE skematik dan *layout***
* Membuat desain *layout* CMOS inverter tanpa *port* berdasarkan rangkaian skematik CMOS inverter<br>
  (*port* = *net* = label)
  <p align="center">
    <img width="185" height="353" alt="layout inverter_7b_revisi fix bgt" src="https://github.com/user-attachments/assets/7704cd04-a25f-4a88-ba3c-25b14a947d53" />
  <br>
  <em>Desain Layout CMOS Inverter Tanpa Port</em>
  </p>
  <p align="center">
    <img width="959" height="472" alt="layout inverter_7a_revisi fix bgt" src="https://github.com/user-attachments/assets/d9522634-0521-40f4-bf9a-e7cd703e26b3" />
  <br>
  <em>Desain Layout CMOS Inverter Tanpa Port Lolos DRC</em>
  </p>
* Membuat desain *layout* CMOS inverter sebagai modul dengan *port*
  <p align="center">
    <img width="118" height="301" alt="layout inverter_6b" src="https://github.com/user-attachments/assets/ff2e5a84-9d8d-4eee-a2be-41378bc6122e" />
  <br>
  <em>Desain Layout CMOS Inverter sebagai Modul dengan Port</em>
  </p>
  <p align="center">
    <img width="959" height="472" alt="layout inverter_6a" src="https://github.com/user-attachments/assets/bdc3e50f-7e0b-4d37-9866-d2b4fa216cad" />
  <br>
  <em>Desain Layout CMOS Inverter sebagai Modul dengan Port Lolos DRC</em>
  </p>
* Mengekstrak desain *layout* CMOS inverter sebagai modul dengan *port* untuk mendapatkan *file* SPICE-nya
  <p align="center">
    <img width="959" height="473" alt="extract layout magic   lvs ext2spice" src="https://github.com/user-attachments/assets/8fa8449f-3acb-43f2-a31b-7d946aeea8d2" />
  <br>
  <em>Mengekstrak Desain Layout CMOS Inverter sebagai Modul dengan Port menjadi File SPICE</em>
  </p>
* Mengambil *file* SPICE dari desain skematik CMOS inverter dan desain *layout* CMOS inverter sebagai modul dengan *port*
  <p align="center">
    <img width="959" height="562" alt="isi file spice CMOSRingOscillator_inverter fix" src="https://github.com/user-attachments/assets/0e639656-8bd4-4aac-bf7d-2b0e372ebea4" />
  <br>
  <em>Isi File SPICE Desain Skematik CMOS Inverter</em>
  </p>
  <p align="center">
    <img width="959" height="562" alt="isi file spice CMOS_inverter fix" src="https://github.com/user-attachments/assets/308dc16d-750e-4539-997e-e37dc8e0d9e0" />
  <br>
  <em>Isi File SPICE Desain Layout CMOS Inverter sebagai Modul dengan Port</em>
  </p>
* Melakukan verifikasi *Layout Versus Schematic* (LVS) dengan membandingkan *file* SPICE antara desain skematik dan *layout* yang telah diambil
  <p align="center">
    <img width="959" height="563" alt="AFTERR~1" src="https://github.com/user-attachments/assets/4df81f77-8db5-4fd6-9010-ec69a8fb615c" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Inverter sebagai Modul dengan Port (Bagian 1/4)</em>
  </p>
  <p align="center">
    <img width="959" height="565" alt="AFTERR~2" src="https://github.com/user-attachments/assets/1fb02032-089f-4e19-8b05-a699c021aec8" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Inverter sebagai Modul dengan Port (Bagian 2/4)</em>
  </p>
  <p align="center">
    <img width="959" height="563" alt="AFTERR~3" src="https://github.com/user-attachments/assets/b09143c4-ce89-4d07-bacd-96eb63ef8da1" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Inverter sebagai Modul dengan Port (Bagian 3/4)</em>
  </p>
  <p align="center">
    <img width="959" height="563" alt="AFTERR~4" src="https://github.com/user-attachments/assets/78b7f18d-79b4-42f1-9648-63887ccedf34" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Inverter sebagai Modul dengan Port (Bagian 4/4)</em>
  </p>
* Menyusun 5 *layout* modul CMOS inverter ber-*port* hingga membentuk CMOS *ring oscillator*
  <p align="center">
    <img width="959" height="472" alt="layout_ringoscillator 1" src="https://github.com/user-attachments/assets/2d2720f0-8195-48f9-8537-263c892bc155" />
  <br>
  <em>Susunan Lima Layout CMOS Inverter sebagai Modul dengan Port</em>
  </p>
* Melakukan *routing* dan pengeditan desain *layout* CMOS *ring oscillator*
  <p align="center">
    <img width="789" height="308" alt="layout_ringoscillator_fix_2b" src="https://github.com/user-attachments/assets/3166bb18-b3f8-487e-8f3f-26780a24614a" />
  <br>
  <em>Desain Layout CMOS Ring Oscillator (Versi grid on)</em>
  </p>
  <p align="center">
    <img width="785" height="308" alt="layout_ringoscillator_fix_2c" src="https://github.com/user-attachments/assets/b52010a5-1f1a-47cf-9f90-ae5a7c863d15" />
  <br>
  <em>Desain Layout CMOS Ring Oscillator (Versi grid off)</em>
  </p>
  <p align="center">
    <img width="959" height="470" alt="layout_ringoscillator_fix_2a" src="https://github.com/user-attachments/assets/7a0078af-43d9-4798-b18e-90410eb4c294" />
  <br>
  <em>Desain Layout CMOS Ring Oscillator Lolos DRC</em>
  </p>
* Mengekstrak desain *layout* CMOS *ring oscillator* untuk mendapatkan *file* SPICE-nya
  <p align="center">
    <img width="959" height="473" alt="extract layout ring oscillator ke spice" src="https://github.com/user-attachments/assets/cb2c717e-b759-49da-b7e2-ac6f44febc32" />
  <br>
  <em>Mengekstrak Desain Layout CMOS Ring Oscillator menjadi File SPICE</em>
  </p>
* Mengambil *file* SPICE dari desain skematik dan *layout* CMOS *ring oscillator*
  <p align="center">
    <img width="959" height="470" alt="schematic ring oscillator_edit netlist" src="https://github.com/user-attachments/assets/63bc8308-ed4c-4c5d-ae04-cc7e585ab3bd" />
  <br>
  <em>Isi File SPICE Desain Skematik CMOS Ring Oscillator</em>
  </p>
  <p align="center">
    <img width="959" height="562" alt="isi file spice CMOS-RingOscillator-layout" src="https://github.com/user-attachments/assets/8f958792-36da-4dfc-a0e3-6996fd978d60" />
  <br>
  <em>Isi File SPICE Desain Layout CMOS Ring Oscillator</em>
  </p>
* Melakukan verifikasi *Layout Versus Schematic* (LVS) dengan membandingkan *file* SPICE antara desain skematik dan *layout* yang telah diambil
  <p align="center">
    <img width="959" height="563" alt="LVS_RingOscillator_results 1" src="https://github.com/user-attachments/assets/63865394-21ac-469b-b4f7-aae9ebf6b9d5" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Ring Oscillator (Bagian 1/4)</em>
  </p>
  <p align="center">
    <img width="959" height="562" alt="LVS_RingOscillator_results 2" src="https://github.com/user-attachments/assets/37186ac5-38a5-4a08-a793-ef79c8c8700f" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Ring Oscillator (Bagian 2/4)</em>
  </p>
  <p align="center">
    <img width="959" height="563" alt="LVS_RingOscillator_results 3" src="https://github.com/user-attachments/assets/c3d98c04-0a2c-410b-82a1-62d014d172d3" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Ring Oscillator (Bagian 3/4)</em>
  </p>
  <p align="center">
    <img width="959" height="563" alt="LVS_RingOscillator_results 4" src="https://github.com/user-attachments/assets/407c577d-e6b6-4e9f-9378-657941f069f9" />
  <br>
  <em>Hasil Verifikasi LVS CMOS Ring Oscillator (Bagian 4/4)</em>
  </p>
### Simulasi *Post-Layout* (Xschem)<br>
**Menjalankan simulasi dengan hasil ekstraksi parasitik (*parasitic resistance* dan *parasitic capacitance*) untuk melihat efek realistis di luar skematik ideal**
* Mengekstrak kembali desain *layout* CMOS *ring oscillator* dengan `ext2spice rthresh 0` dan `ext2spice cthresh 0`
  <p align="center">
    <img width="959" height="472" alt="extract file layout lagi_4" src="https://github.com/user-attachments/assets/ddaece90-02d7-4c7f-830d-e9ffd9084523" />
  <br>
  <em>Mengekstrak Ulang Desain Layout CMOS Ring Oscillator menjadi File SPICE</em>
  </p>
* Mengambil *file* SPICE hasil ekstraksi dari desain *layout* CMOS *ring oscillator*
  <p align="center">
    <img width="959" height="563" alt="isi file spice CMOS-RingOscillator-layout-1_after edit 1" src="https://github.com/user-attachments/assets/038e5154-bd98-4cf3-a8ef-8b95af193c02" />
  <br>
  <em>Isi File SPICE Desain Layout CMOS Ring Oscillator (Bagian 1/2)</em>
  </p>
  <p align="center">
    <img width="959" height="563" alt="isi file spice CMOS-RingOscillator-layout-1_after edit 2" src="https://github.com/user-attachments/assets/deb6772b-e387-4f76-b83d-628ef25b89ea" />
  <br>
  <em>Isi File SPICE Desain Layout CMOS Ring Oscillator (Bagian 2/2)</em>
  </p>
* Mengedit bagian tertentu pada *file* SPICE desain skematik *testbench* CMOS *ring oscillator* berdasarkan *file* SPICE hasil ekstrak ulang dari desain *layout* CMOS *ring oscillator*
  <p align="center">
    <img width="959" height="562" alt="isi file spice CMOS-RingOscillator-postlayout-tb_after edit 1" src="https://github.com/user-attachments/assets/1f650029-cfa5-4b2f-8b4e-857ffca73de8" />
  <br>
  <em>Isi File SPICE Desain Skematik Testbench CMOS Ring Oscillator Post-Layout (Bagian 1/3)</em>
  </p>
  <p align="center">
    <img width="959" height="562" alt="isi file spice CMOS-RingOscillator-postlayout-tb_after edit 2" src="https://github.com/user-attachments/assets/1137b51b-45e0-4ee6-8094-767367695214" />
  <br>
  <em>Isi File SPICE Desain Skematik Testbench CMOS Ring Oscillator Post-Layout (Bagian 2/3)</em>
  </p>
  <p align="center">
    <img width="959" height="563" alt="isi file spice CMOS-RingOscillator-postlayout-tb_after edit 3" src="https://github.com/user-attachments/assets/cab11042-3b99-4eff-91c6-54a15768fa1e" />
  <br>
  <em>Isi File SPICE Desain Skematik Testbench CMOS Ring Oscillator Post-Layout (Bagian 3/3)</em>
  </p>
* Menjalankan simulasi *post-layout* berdasarkan rangkaian skematik *testbench* dengan *file* SPICE yang telah diedit
  <p align="center">
    <img width="959" height="561" alt="running postlayout sim_5_skrip plot Python" src="https://github.com/user-attachments/assets/f73abacc-0cd6-4d02-b5bf-c03180185cdb" />
  <br>
  <em>Skrip Python untuk Memperjelas Hasil Simulasi Post-Layout Testbench</em>
  </p>
  <p align="center">
    <img width="959" height="470" alt="running postlayout sim_7_compare wave result" src="https://github.com/user-attachments/assets/f197a62c-2a0c-4498-8eeb-f49ed34ef4ce" />
  <br>
  <em>Hasil Simulasi Post-Layout Testbench</em>
  </p>
  <p align="center">
    <img width="405" height="266" alt="running postlayout sim_7_post layout wave result" src="https://github.com/user-attachments/assets/f41d0ca8-8acf-4169-a241-0872925db8e3" />
  <br>
  <em>Detail Hasil Simulasi Post-Layout Testbench</em>
  </p>

## Dimensi dan Parameter Kunci
| Tahap / Aspek | Parameter / Aturan | Catatan |
| :--- | :--- | :--- |
| **Dimensi minimal referensi** | $W = 0.5\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$ | Acuan dimensi minimal pada instruksi tugas; wajib disamakan antara skematik dan *layout* |
| **Topologi** | 5-*stage* inverter CMOS berantai | Membentuk *loop* osilasi tertutup |
| **Verifikasi** | LVS (`Netgen`) | Dilakukan pada modul inverter dan rangkaian *ring oscillator* |
| **Post-layout** | Ekstraksi RC parasitik | Simulasi lanjutan untuk evaluasi akurasi *timing* |
