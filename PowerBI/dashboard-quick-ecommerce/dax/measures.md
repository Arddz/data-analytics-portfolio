# DAX Measures

Measure untuk **Dashboard Quick E-Commerce** (3 halaman).

> Nama tabel dan kolom di bawah adalah placeholder. Ganti sesuai model data lo.
>
> | Placeholder | Artinya |
> |---|---|
> | `Orders` | Tabel fakta pesanan |
> | `Orders[order_id]` | ID pesanan |
> | `Orders[status]` | Status pesanan |
> | `Orders[revenue]` | Nilai pendapatan |
> | `Orders[delivery_fee]` | Ongkir |
> | `Orders[transaction_fee]` | Biaya transaksi |
> | `Orders[distance_km]` | Jarak tempuh |
> | `Orders[delivery_duration]` | Lama pengiriman |
> | `Orders[fulfillment_duration]` | Lama penyelesaian |
> | `Orders[channel]` | Channel pesanan |
> | `Orders[payment_method]` | Metode pembayaran |
> | `Merchant[merchant_id]`, `Merchant[subscription_fee]` | Tabel merchant |
> | `Hub[hub_id]` | Tabel hub |
> | `'Tanggal'[Date]` | Tabel kalender (Mark as date table) |

---

## Halaman 1: Transaksi

```dax
Total Order =
DISTINCTCOUNT ( Orders[order_id] )
```

```dax
AVG Ongkir =
AVERAGE ( Orders[delivery_fee] )
```

```dax
Total Pendapatan =
SUM ( Orders[revenue] )
```

```dax
Completed Order =
CALCULATE ( [Total Order], Orders[status] = "Completed" )
```

```dax
Completion Rate =
DIVIDE ( [Completed Order], [Total Order] )
```

```dax
Order Bulan Lalu =
CALCULATE ( [Total Order], PREVIOUSMONTH ( 'Tanggal'[Date] ) )
```

```dax
Sub Label Growth =
VAR Sekarang = [Total Order]
VAR Sebelumnya = [Order Bulan Lalu]
VAR Delta = DIVIDE ( Sekarang - Sebelumnya, Sebelumnya )
RETURN
    IF (
        ISBLANK ( Sebelumnya ) || Sebelumnya = 0,
        "Tidak ada data bulan lalu",
        IF (
            Delta >= 0,
            "↑ " & FORMAT ( Delta, "0.0%" ) & " vs bulan lalu",
            "↓ " & FORMAT ( ABS ( Delta ), "0.0%" ) & " vs bulan lalu"
        )
    )
```

```dax
Order External Marketplace =
CALCULATE ( [Total Order], Orders[channel] = "External Marketplace" )
```

```dax
% External Marketplace =
DIVIDE ( [Order External Marketplace], [Total Order] )
```

### Peak hour (bar chart jam)

```dax
Is Peak Hour =
VAR MaxOrder =
    MAXX ( ALLSELECTED ( Orders[order_hour] ), CALCULATE ( [Total Order] ) )
RETURN
    IF ( [Total Order] >= 0.8 * MaxOrder, 1, 0 )
```

```dax
Warna Bar Jam =
IF ( [Is Peak Hour] = 1, "#1E1E8C", "#A5A5D0" )
```

---

## Halaman 2: Merchant dan Hub Distribusi

```dax
Total Hub =
DISTINCTCOUNT ( Hub[hub_id] )
```

```dax
Total Merchant =
DISTINCTCOUNT ( Merchant[merchant_id] )
```

```dax
AVG Biaya Langganan =
AVERAGE ( Merchant[subscription_fee] )
```

```dax
% Kontribusi Kategori =
DIVIDE (
    [Total Order],
    CALCULATE ( [Total Order], ALLSELECTED ( Merchant[business_category] ) )
)
```

### Performa merchant (kategori Efisien / Lambat)

Sesuaikan aturan dan threshold dengan logika bisnis lo. Ini contoh sebagai calculated column di tabel `Orders`.

```dax
Kategori Performa =
SWITCH (
    TRUE (),
    Orders[merchant_prep_time] > 15, "Merchant Lambat",
    Orders[delivery_duration] > 45, "Driver Lambat",
    Orders[fulfillment_duration] > 150, "Lambat",
    "Efisien"
)
```

---

## Halaman 3: Pengantaran dan Pembayaran

```dax
Total Biaya Transaksi =
SUM ( Orders[transaction_fee] )
```

```dax
% Total Pendapatan =
DIVIDE ( [Total Biaya Transaksi], [Total Pendapatan] )
```

```dax
AVG Jarak Tempuh (KM) =
AVERAGE ( Orders[distance_km] )
```

```dax
AVG Lama Pengiriman =
AVERAGE ( Orders[delivery_duration] )
```

```dax
AVG Lama Penyelesaian =
AVERAGE ( Orders[fulfillment_duration] )
```

### Bucket lama pengiriman (calculated column)

```dax
Bucket Lama Pengiriman =
SWITCH (
    TRUE (),
    Orders[delivery_duration] <= 15, "0–15 min",
    Orders[delivery_duration] <= 30, "15–30 min",
    Orders[delivery_duration] <= 45, "30–45 min",
    "45+ min"
)
```

### Sub-label status

```dax
Sub Label Penyelesaian =
VAR Nilai = [AVG Lama Penyelesaian]
RETURN
    SWITCH (
        TRUE (),
        Nilai > 180, "⚠ Di atas threshold",
        Nilai > 150, "⚠ Perlu dimonitor",
        "✓ Normal"
    )
```

---

## Tips

- Simpan semua measure di tabel kosong `_Measures` biar rapi.
- Tandai tabel kalender lewat **Table tools → Mark as date table**, kalau tidak `PREVIOUSMONTH` bisa BLANK.
- Threshold di sub-label adalah asumsi, sesuaikan dengan target bisnis.