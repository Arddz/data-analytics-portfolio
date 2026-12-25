# Dashboard Quick E-Commerce

Dashboard Power BI 3 halaman untuk memantau performa bisnis quick e-commerce: transaksi, merchant & hub distribusi, serta pengantaran & pembayaran. Periode data: Januari sampai April 2021.

## Tujuan

- Memantau volume order, pendapatan, dan completion rate
- Mengidentifikasi kota, jam, dan channel dengan kontribusi terbesar
- Menilai performa merchant dan hub distribusi
- Menganalisis kecepatan pengantaran dan biaya per metode pembayaran

## Tools

- Power BI Desktop
- DAX

## Halaman Dashboard

### 1. Transaksi

![Transaksi](screenshots/01-transaksi.png)

KPI: Total Order, AVG Ongkir, Total Pendapatan, Completion Rate.
Visual: Order Bulanan (order vs pendapatan), Total Order Per Kota, Jumlah Order Berdasarkan Jam Pemesanan, Proporsi Pesanan Berdasarkan Channel.

### 2. Merchant dan Hub Distribusi

![Merchant dan Hub](screenshots/02-merchant-hub.png)

KPI: Total Hub, Total Merchant, AVG Biaya Langganan, Total Pendapatan.
Visual: Top 7 Merchant dengan Transaksi Tertinggi, Performa Merchant, Jumlah Order Berdasarkan Kategori Bisnis, Top 4 Hub Teraktif.

### 3. Pengantaran dan Pembayaran

![Pengantaran dan Pembayaran](screenshots/03-pengantaran-pembayaran.png)

KPI: Total Biaya Transaksi, % Total Pendapatan, AVG Jarak Tempuh (KM), AVG Lama Pengiriman, AVG Lama Penyelesaian.
Visual: Status Pemesanan, Lama Penyelesaian Pesanan per Tanggal, Rata-rata Jarak Tempuh Berdasarkan Lama Pengiriman, Top 5 Biaya Transaksi per Metode Pembayaran, Total Order Berdasarkan Metode Pembayaran.

## Insight Utama

**Transaksi**
1. Total 369K order dengan pendapatan Rp38,8 juta dan completion rate 95,4%.
2. Order naik tajam dari Februari ke Maret 2021 (sekitar 73K ke 112K), lalu relatif stabil di April. Pendapatan ikut memuncak di Maret tapi turun lebih dalam di April.
3. Bandung (168K) dan Jakarta (138K) mendominasi, sedangkan Surabaya (34K) dan Yogyakarta (29K) jauh tertinggal.
4. Ada tiga puncak jam order: jam 15 (sekitar 50K), jam 22 (sekitar 49K), dan jam 23 (sekitar 46K). Jam 0 juga cukup tinggi (sekitar 27K), sementara jam 2 sampai 12 sangat sepi.
5. 90,29% order datang dari External Marketplace dan hanya 9,71% dari Internal Platform.

**Merchant dan Hub**
1. Ada 32 hub dan 951 merchant. Dimsum Daily menjadi merchant dengan transaksi tertinggi.
2. Food & Beverage menyumbang 87,2% order (322K), Retail Goods 12,8% (47K).
3. Hanya 29,03% order yang masuk kategori Efisien. Sisanya terbagi ke Merchant Lambat (24,5%), Driver Lambat (24,39%), dan Lambat (22,09%).
4. Jakarta Central Warehouse adalah hub paling aktif (45K order), hampir dua kali lipat hub kedua.

**Pengantaran dan Pembayaran**
1. E-Wallet dominan: 312K order dan Rp678K dari total biaya transaksi Rp753K (sekitar 90%). Biaya transaksi setara 1,94% dari total pendapatan.
2. Rata-rata lama pengiriman 46,85 dan lama penyelesaian 156,57. Penyelesaian pesanan terlihat lebih lama di awal bulan lalu menurun.

## Rekomendasi

- Siapkan kapasitas kurir di jam 15, 22, dan 23.
- Telusuri penyebab 71% order yang tergolong lambat, terutama sisi merchant dan driver.
- Negosiasikan biaya E-Wallet atau dorong metode dengan biaya lebih rendah.
- Dorong Internal Platform untuk mengurangi ketergantungan pada marketplace eksternal.
- Evaluasi potensi pertumbuhan di Surabaya dan Yogyakarta.

## Struktur Repository

```
dashboard-quick-ecommerce/
├── README.md
├── dashboard.pbix
├── screenshots/
│   ├── 01-transaksi.png
│   ├── 02-merchant-hub.png
│   └── 03-pengantaran-pembayaran.png
├── data/
│   └── sample_data.csv
└── dax/
    └── measures.md
```

## Measure DAX

Lihat [`dax/measures.md`](dax/measures.md).

## Catatan Data

Dataset ini merupakan dataset latihan dari tugas praktikum, bukan data bisnis nyata. Desain dashboard, pemilihan visual, dan insight pada repo ini adalah hasil analisis pribadi. Beberapa hal yang perlu diperhatikan saat membaca dashboard:

- Rata-rata jarak tempuh pada pengiriman 0 sampai 15 menit (20 km) tampak tidak realistis, kemungkinan karena karakteristik dataset latihan.
- Completion Rate di halaman Transaksi (95,4%) dan persentase Delivered di halaman Pengantaran (97,92%) berasal dari kolom status yang berbeda, sehingga angkanya tidak identik.
- Nilai moneter seperti ongkir dan biaya langganan mengikuti satuan pada dataset asli.

## Kontak

- Nama: Narinda Ardhana Pranasatria
- LinkedIn: https://www.linkedin.com/in/narindaardhanapranasatria/
- Email: narinda.ardhana@gmail.com