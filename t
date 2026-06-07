# belajar python, jangan bully

# baca file csv manual aja dulu
file = open("dataset_karyawan.csv", "r")
baris = file.readlines()
file.close()

# pisahin header sama datanya
header = baris[0].strip().split(",")
data = []
for b in baris[1:]:
    data.append(b.strip().split(","))

print("jumlah data:", len(data))
print("kolom:", header)

# ===== STATISTIK GAJI =====
# ambil kolom gaji dulu (index 6)
gaji_list = []
for d in data:
    gaji_list.append(float(d[6]))

total_gaji = 0
for g in gaji_list:
    total_gaji = total_gaji + g

rata_gaji = total_gaji / len(gaji_list)

gaji_sorted = sorted(gaji_list)
median_gaji = (gaji_sorted[499] + gaji_sorted[500]) / 2

print("\n=== STATISTIK GAJI ===")
print("min  :", min(gaji_list))
print("max  :", max(gaji_list))
print("rata :", round(rata_gaji))
print("median:", round(median_gaji))

# ===== STATISTIK PERFORMA =====
perf_list = []
for d in data:
    perf_list.append(float(d[8]))

total_perf = 0
for p in perf_list:
    total_perf = total_perf + p

rata_perf = total_perf / len(perf_list)

print("\n=== STATISTIK PERFORMA ===")
print("min  :", min(perf_list))
print("max  :", max(perf_list))
print("rata :", round(rata_perf, 2))

# ===== HITUNG STATUS =====
aktif = 0
tidak_aktif = 0
for d in data:
    if d[10] == "Aktif":
        aktif = aktif + 1
    else:
        tidak_aktif = tidak_aktif + 1

print("\n=== STATUS KARYAWAN ===")
print("aktif      :", aktif)
print("tidak aktif:", tidak_aktif)

# ===== RATA GAJI PER KOTA =====
print("\n=== RATA-RATA GAJI PER KOTA ===")
kota_nama = ["Jakarta", "Bandung", "Surabaya", "Medan", "Makassar"]

for kota in kota_nama:
    total = 0
    jumlah = 0
    for d in data:
        if d[4] == kota:
            total = total + float(d[6])
            jumlah = jumlah + 1
    print(kota, ":", round(total / jumlah))

# ===== DISTRIBUSI PENDIDIKAN =====
print("\n=== DISTRIBUSI PENDIDIKAN ===")
for pend in ["SMA", "D3", "S1", "S2"]:
    jumlah = 0
    for d in data:
        if d[3] == pend:
            jumlah = jumlah + 1
    print(pend, ":", jumlah, "orang")

# ===== KORELASI LAMA KERJA VS GAJI =====
# rumus korelasi pearson sederhana
lk = []
gj = []
for d in data:
    lk.append(float(d[5]))
    gj.append(float(d[6]))

rata_lk = sum(lk) / len(lk)
rata_gj = sum(gj) / len(gj)

atas = 0
bawah_lk = 0
bawah_gj = 0
for i in range(len(lk)):
    atas = atas + (lk[i] - rata_lk) * (gj[i] - rata_gj)
    bawah_lk = bawah_lk + (lk[i] - rata_lk) ** 2
    bawah_gj = bawah_gj + (gj[i] - rata_gj) ** 2

korelasi = atas / (bawah_lk * bawah_gj) ** 0.5

print("\n=== KORELASI LAMA KERJA vs GAJI ===")
print("r =", round(korelasi, 4))
