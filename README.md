# 📊 Kimia Farma Performance Analytics 2020–2023

Project-Based Internship — Big Data Analytics  
**Rakamin Academy × Kimia Farma**

---

## 📌 Deskripsi Project

Project ini merupakan Final Task dari program Virtual Internship Experience (VIX) Kimia Farma x Rakamin Academy. Tujuan utama project adalah menganalisis kinerja bisnis Kimia Farma dari tahun 2020 hingga 2023 menggunakan BigQuery dan Google Looker Studio.

---

## 🎯 Objectives

- Mengimpor dataset transaksi, produk, cabang, dan inventori ke BigQuery
- Membuat tabel analisa hasil agregasi dari keempat dataset
- Membangun dashboard interaktif di Google Looker Studio untuk memvisualisasikan kinerja bisnis

---

## 🗂️ Struktur Repository

```
kimia-farma-analytics/
│
├── README.md
├── sql/
│   └── kf_analisa.sql          # Query BigQuery untuk membuat tabel analisa
└── screenshot/
    ├── bigquery_import.png     # Tampilan 4 tabel yang sudah diimport
    ├── tabel_analisa.png       # Preview tabel kf_analisa di BigQuery
    └── dashboard_looker.png    # Tampilan dashboard Looker Studio
```

---

## 🗃️ Dataset

| File | Deskripsi |
|---|---|
| `kf_final_transaction.csv` | Data transaksi penjualan obat |
| `kf_product.csv` | Data produk dan harga obat |
| `kf_kantor_cabang.csv` | Data cabang, kota, provinsi, dan rating cabang |
| `kf_inventory.csv` | Data stok inventori per cabang |

---

## ⚙️ Tools & Teknologi

- **Google BigQuery** — penyimpanan data dan pembuatan tabel analisa
- **BigQuery SQL** — query agregasi dan transformasi data
- **Google Looker Studio** — visualisasi dan dashboard interaktif

---

## 🧮 Logika Perhitungan

**Persentase Gross Laba** dihitung berdasarkan harga produk:

| Harga Produk | Persentase Laba |
|---|---|
| ≤ Rp 50.000 | 10% |
| Rp 50.001 – Rp 100.000 | 15% |
| Rp 100.001 – Rp 300.000 | 20% |
| Rp 300.001 – Rp 500.000 | 25% |
| > Rp 500.000 | 30% |

**Nett Sales** = `harga × (1 - diskon%)`  
**Nett Profit** = `nett_sales × persentase_gross_laba`

---

## 📊 Dashboard

Dashboard dibuat di Google Looker Studio dan mencakup:

- KPI Summary: Total Pendapatan, Total Transaksi, Total Nett Profit, Avg Rating
- Perbandingan pendapatan Kimia Farma dari tahun ke tahun (2020–2023)
- Top 5 total transaksi per provinsi
- Top 5 nett sales per provinsi
- Geo Map total profit per provinsi di Indonesia

🔗 **Link Dashboard:** [Klik di sini](https://datastudio.google.com/reporting/1ef9fe9c-6974-4c5c-abb0-efe2e8ae0392)

---

## 🎥 Video Presentasi

🔗 **Link Video:** [Klik di sini](_ISI_LINK_VIDEO_KAMU_)

---

## 👤 Tentang Saya

**Nama:** Naufal Faiz Nugraha 
**Program:** Virtual Internship Experience — Big Data Analytics  
**Institusi:** Rakamin Academy × Kimia Farma  
