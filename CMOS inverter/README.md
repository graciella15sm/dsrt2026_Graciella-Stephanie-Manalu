# Desain dan Simulasi Skematik CMOS Inverter Standar
### Graciella Stephanie Manalu<br>5022241088<br>Divais Semikonduktor & Rangkaian Terintegrasi (kelas A)<br>Tugas Desain CMOS Inverter<br>Oktober 2026
Desain skematik dan hasil simulasi rangkaian **CMOS inverter standar** menggunakan **PDK SkyWater 130nm (`sky130A`)** pada *software* **Xschem** dan simulator **Ngspice**.

---

## Deskripsi Proyek
Rangkaian CMOS inverter ini terdiri dari dua transistor komplementer yang disusun secara seri antara catu daya positif ($V_{DD}$ = 1.8V) dan *ground* (GND):  $V_{DD} = 1.8\text{ V}$
* **Pull-up Network (PMOS - M2):** menggunakan `pfet_01v8` yang terhubung ke $V_{DD}$.
* **Pull-down Network (NMOS - M1):** menggunakan `nfet_01v8` yang terhubung ke GND.
* Terminal *body/bulk* masing-masing transistor disambungkan langsung ke terminal *source* untuk mencegah *body effect* dan *latch-up*.

![Rangkaian Skematik Inverter CMOS](images/gambar1_skematik.png)
*Gambar 1. Rangkaian Skematik Inverter CMOS Standar di Xschem.*

---

## Spesifikasi Parameter Transistor

Untuk mengompensasi perbedaan mobilitas elektron pada NMOS ($\mu_n$) dan *hole* pada PMOS ($\mu_p$) yang bernilai sekitar $2.5 - 3$ kali, digunakan rasio lebar kanal **3:1** ($W_p / W_n = 24/8$) agar titik ambang perpindahan logika ($V_M$) berada simetris di tengah tegangan suplai ($V_{DD}/2 \approx 0.9\text{ V}$).

| Parameter | NMOS (M1) | PMOS (M2) | Keterangan |
| :--- | :---: | :---: | :--- |
| **Model** | `nfet_01v8` | `pfet_01v8` | Perangkat standar $1.8\text{ V}$ Sky130 |
| **Lebar Kanal ($W$)** | $8\text{ }\mu\text{m}$ | $24\text{ }\mu\text{m}$ | Rasio $W_p : W_n = 3 : 1$ |
| **Panjang Kanal ($L$)** | $0.15\text{ }\mu\text{m}$ | $0.15\text{ }\mu\text{m}$ | Panjang kanal minimum teknologi 130nm |
| **Jumlah Finger (`nf`)** | $1$ | $1$ | Struktur *single-finger* |
| **Multiplier (`mult`)** | $1$ | $1$ | Tanpa penggandaan paralel |

<details>
<summary>Lihat Tangkapan Layar Properti Transistor & Model</summary>

![Spesifikasi NMOS](images/gambar3_nmos.png)
*Konfigurasi properti transistor NMOS (M1).*

![Spesifikasi PMOS](images/gambar4_pmos.png)
*Konfigurasi properti transistor PMOS (M2).*

![Kode TT_MODELS](images/gambar5_tt_models.png)
*Konfigurasi pustaka model sudut proses TT (`Typical-Typical`).*

</details>

---

## Konfigurasi Simulasi (Ngspice)

Simulasi dilakukan pada sudut proses nominal **TT (*Typical-Typical*)** di suhu $27^\circ\text{C}$ dengan variasi *mismatch* lokal dinonaktifkan (`mc_mm_switch=0`). Analisis yang dijalankan adalah **DC Sweep** pada tegangan input ($V_2$) dari $0\text{ V}$ hingga $1.8\text{ V}$ dengan langkah $0.01\text{ V}$ (menghasilkan 181 titik data) serta perhitungan titik kerja DC (`op`).

```spice
.option wnflag=0
.option savecurrents
.control
save all
dc v2 0 1.8 0.01
plot in out
op
.endc
