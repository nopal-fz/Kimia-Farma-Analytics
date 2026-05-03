-- ============================================================
-- Project  : Rakamin_KF_Analytics
-- Dataset  : kimia_farma
-- Tabel    : kf_analisa
-- Deskripsi: Tabel analisa kinerja bisnis Kimia Farma 2020-2023
-- ============================================================

CREATE OR REPLACE TABLE `rakamin-kf-analytics-494906.kimia_farma.kf_analisa` AS

SELECT
    --  Identitas Transaksi 
    ft.transaction_id,
    ft.date,

    --  Info Cabang 
    ft.branch_id,
    kc.branch_name,
    kc.kota,
    kc.provinsi,
    kc.rating AS rating_cabang,

    --  Info Customer & Produk
    ft.customer_name,
    ft.product_id,
    pd.product_name,

    --  Harga & Diskon
    pd.price AS actual_price,
    ft.discount_percentage,

    --  Persentase Gross Laba (berdasarkan harga produk)
    CASE
        WHEN pd.price <= 50000 THEN 0.10
        WHEN pd.price > 50000  AND pd.price <= 100000  THEN 0.15
        WHEN pd.price > 100000 AND pd.price <= 300000  THEN 0.20
        WHEN pd.price > 300000 AND pd.price <= 500000  THEN 0.25
        ELSE 0.30
    END AS persentase_gross_laba,

    --  Nett Sales: harga setelah diskon
    ROUND(
        pd.price * (1 - ft.discount_percentage / 100),
        2
    ) AS nett_sales,

    --  Nett Profit: nett_sales × persentase_gross_laba 
    ROUND(
        pd.price * (1 - ft.discount_percentage / 100)
        *
        CASE
            WHEN pd.price <= 50000 THEN 0.10
            WHEN pd.price > 50000  AND pd.price <= 100000  THEN 0.15
            WHEN pd.price > 100000 AND pd.price <= 300000  THEN 0.20
            WHEN pd.price > 300000 AND pd.price <= 500000  THEN 0.25
            ELSE 0.30
        END,
        2
    ) AS nett_profit,

    --  Rating Transaksi ─
    ft.rating AS rating_transaksi

FROM `rakamin-kf-analytics-494906.kimia_farma.kf_final_transaction` ft

-- JOIN cabang untuk nama, kota, provinsi, rating cabang
LEFT JOIN `rakamin-kf-analytics-494906.kimia_farma.kf_kantor_cabang` kc
    ON ft.branch_id = kc.branch_id

-- JOIN produk untuk nama produk dan harga
LEFT JOIN `rakamin-kf-analytics-494906.kimia_farma.kf_product` pd
    ON ft.product_id = pd.product_id;

-- Cek 10 baris pertama
SELECT * FROM `rakamin-kf-analytics-494906.kimia_farma.kf_analisa` LIMIT 10;

-- Cek total baris
SELECT COUNT(*) AS total_rows FROM `rakamin-kf-analytics-494906.kimia_farma.kf_analisa`;

-- Cek rentang tanggal
SELECT MIN(date) AS tgl_awal, MAX(date) AS tgl_akhir
FROM `rakamin-kf-analytics-494906.kimia_farma.kf_analisa`;