# Desain dan Simulasi Skematik CMOS Inverter
### Graciella Stephanie Manalu<br>5022241088<br>Divais Semikonduktor & Rangkaian Terintegrasi (kelas A)<br>Tugas Desain Skematik CMOS Inverter<br>Oktober 2026
Desain skematik dan hasil simulasi rangkaian **CMOS inverter standar** menggunakan **PDK SkyWater 130nm (`sky130A`)** pada *software* **Xschem** dan simulator **Ngspice**.

---

## Deskripsi Proyek
Rangkaian CMOS inverter standar ini terdiri dari dua transistor komplementer yang disusun secara seri antara catu daya positif ($V_{DD} = 1.8\text{ V}$) dan *ground* (GND):
* **Pull-up Network (PMOS - M2):** menggunakan `pfet_01v8` yang terhubung ke $V_{DD}$
* **Pull-down Network (NMOS - M1):** menggunakan `nfet_01v8` yang terhubung ke GND
* Terminal *body/bulk* (B) masing-masing transistor dihubungkan langsung ke terminal *source* (S) untuk mencegah *body effect* dan *latch-up*.

<div align="center">
  <img width="959" height="323" alt="cmos inverter_xschem_schematic only_fix" src="https://github.com/user-attachments/assets/858c62c5-19f0-460b-a1e9-1233b10e7c42" />
  <br>
  <em>Rangkaian Skematik CMOS Inverter Standar di Xschem</em>
</div>

## Spesifikasi Parameter Transistor
Untuk mengompensasi perbedaan mobilitas elektron pada NMOS ($\mu_n$) dan *hole* pada PMOS ($\mu_p$) yang bernilai sekitar $2.5 - 3$ kali, digunakan rasio lebar kanal 3:1 ($W_p / W_n = 24/8$) agar titik ambang perpindahan logika/*switching threshold* ($V_M$) berada simetris di tengah tegangan suplai ($V_{DD}/2 \approx 0.9\text{ V}$).

<div align="center">
  
| Parameter | NMOS (M1) | PMOS (M2) | Keterangan |
| :--- | :---: | :---: | :--- |
| **Model** | `nfet_01v8` | `pfet_01v8` | Perangkat standar $1.8\text{ V}$ Sky130 |
| **Lebar kanal ($W$)** | $8\text{ }\mu\text{m}$ | $24\text{ }\mu\text{m}$ | Rasio $W_p : W_n = 3 : 1$ |
| **Panjang kanal ($L$)** | $0.15\text{ }\mu\text{m}$ | $0.15\text{ }\mu\text{m}$ | Panjang kanal minimum teknologi 130nm |
| **Jumlah *finger* (`nf`)** | $1$ | $1$ | Struktur *single-finger* |
| **Multiplier (`mult`)** | $1$ | $1$ | Tanpa penggandaan paralel |
</div>

<p align="center">
  <img width="663" height="242" alt="cmos inverter_detail NMOS 2" src="https://github.com/user-attachments/assets/3333d191-225a-4722-aa4c-9c05d880827c" />
  <br>
  <em>Spesifikasi Transistor NMOS (M1)</em>
</p>

<p align="center">
  <img width="664" height="243" alt="cmos inverter_detail PMOS 2" src="https://github.com/user-attachments/assets/408b3a14-dd36-4bb4-9969-8ebc7f95ffef" />
  <br>
  <em>Spesifikasi Transistor PMOS (M2)</em>
</p>

<p align="center">
  <img width="520" height="242" alt="cmos inverter_code_TT MODELS" src="https://github.com/user-attachments/assets/57a513fe-f93b-4eff-af96-53b27f1bca5a" />
  <br>
  <em>Konfigurasi Pustaka Model Sudut Proses TT (Typical-Typical)</em>
</p>

## Konfigurasi Simulasi (Ngspice)
Simulasi dilakukan pada sudut proses nominal **TT (*Typical-Typical*)** di suhu $27^\circ\text{C}$ dengan variasi *mismatch* lokal dinonaktifkan (`mc_mm_switch=0`). Pada simulasi ini, dijalankan analisis ***DC Sweep*** pada tegangan *input* ($V_2$) dari $0\text{ V}$ hingga $1.8\text{ V}$ dengan langkah/*step* $0.01\text{ V}$ (menghasilkan 181 titik data) serta perhitungan titik kerja/*operating point* DC (`op`).

```spice
.option wnflag=0
.option savecurrents
.control
save all
dc v2 0 1.8 0.01
plot in out
op
.endc
```
<div align="center">
  <img width="237" height="218" alt="cmos inverter_code_spice" src="https://github.com/user-attachments/assets/620049d2-1ae9-4257-935e-8454f17ac940" />
  <br>
  <em>Blok Kontrol Simulasi dengan SPICE</em>
</div>

## Hasil Simulasi ***DC Sweep*** dan Analisis VTC
Simulasi *DC sweep* berjalan tanpa galat dan menghasilkan kurva *Voltage Transfer Characteristic* (VTC) sebagai berikut.
<p align="center">
  <img width="413" height="368" alt="cmos inverter_xschem_graph only 3" src="https://github.com/user-attachments/assets/efd98de0-eab6-4277-9fb0-e9c85c1cf136" />
  <br>
  <em>Hasil Simulasi Rangkaian CMOS Inverter Standar</em>
</p>

*Kurva tegangan *input* (merah) dan *output* (biru) hasil *DC Sweep*

**Ringkasan Daerah Operasi:**
* **Logika Tinggi ($0\text{ V} \le V_{in} < 0.6\text{ V}$):** NMOS *cut-off*, PMOS linear $\rightarrow$ $V_{out} = V_{OH} = 1.8\text{ V}$
* **Transisi Awal ($0.6\text{ V} \le V_{in} < 0.85\text{ V}$):** NMOS mulai saturasi, $V_{out}$ turun perlahan
* ***Switching Threshold* ($V_{in} = V_{out} \approx 0.88 - 0.90\text{ V}$):** Kedua transistor berada di daerah saturasi, menghasilkan transisi yang sangat tajam tepat di sekitar $V_{DD}/2$
* **Transisi Akhir ($0.90\text{ V} < V_{in} \le 1.2\text{ V}$):** PMOS menuju *cut-off*, NMOS linear $\rightarrow$ $V_{out}$ turun drastis mendekati $0\text{ V}$
* **Logika Rendah ($1.2\text{ V} < V_{in} \le 1.8\text{ V}$):** PMOS *cut-off*, NMOS linear $\rightarrow$ $V_{out} = V_{OL} = 0.0\text{ V}$

## Kesimpulan
Rancangan skematik CMOS Inverter standar pada PDK SkyWater 130nm dengan dimensi $W_p/L_p = 24/0.15\text{ }\mu\text{m}$ dan $W_n/L_n = 8/0.15\text{ }\mu\text{m}$ berhasil bekerja secara ideal dengan karakteristik:
* Ayunan tegangan penuh (*rail-to-rail*) dari $0\text{ V}$ hingga $1.8\text{ V}$
* Transisi logika yang tajam
* Titik *switching threshold* ($V_M$) yang simetris di sekitar $0.88\text{ V} - 0.90\text{ V}$ sehingga memberikan *noise margin* yang baik

## Cara Menjalankan Proyek
1. Pastikan lingkungan kerja **Xschem**, **Ngspice**, dan **SkyWater 130nm PDK** (`sky130A`) sudah terinstal.
2. Buka file `CMOS_inverter.sch` menggunakan Xschem.
3. Klik menu **Netlist** lalu **Simulate** untuk menjalankan analisis *DC Sweep* dan menampilkan grafik VTC di Ngspice.
