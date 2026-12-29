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
  <em>Hasil Simulasi Testbench</em>
  </p>
  <p align="center">
    <img width="412" height="365" alt="cmos_ring oscillator_xschem_detail_graph only 3" src="https://github.com/user-attachments/assets/4d011bb5-3a7c-427c-8d08-26f5749a9c06" />
  <br>
  <em>Detail Hasil Simulasi Testbench</em>
  </p>
### Desain *Layout* dan Pemeriksaan *Error* DRC (Magic VLSI) serta Verifikasi LVS (Netgen)<br>
***layout* CMOS inverter $\rightarrow$ *layout* CMOS inverter sebagai modul dengan *port* $\rightarrow$ ekstrak untuk mendapatkan *file* SPICE-nya $\rightarrow$ cek LVS antara *file* SPICE skematik dan *layout***<br>
ss

## Dimensi dan Parameter Kunci
| Tahap / Aspek | Parameter / Aturan | Catatan |
| :--- | :--- | :--- |
| **Dimensi minimal referensi** | $W = 0.5\,\mu\text{m}$, $L = 0.15\,\mu\text{m}$ | Acuan dimensi minimal pada instruksi tugas; wajib disamakan antara skematik dan *layout* |
| **Topologi** | 5-*stage* inverter CMOS berantai | Membentuk *loop* osilasi tertutup |
| **Verifikasi** | LVS (`Netgen`) | Dilakukan pada modul inverter dan rangkaian *ring oscillator* |
| **Post-layout** | Ekstraksi RC parasitik | Simulasi lanjutan untuk evaluasi akurasi *timing* |
