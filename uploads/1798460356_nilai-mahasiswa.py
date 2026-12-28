surveys = {
    "Fulan": 650,
    "Kirana": 900,
    "Doni": 500,
    "Lisa": 450,
    "Joko": 900,
    "Gilang": 850
}

# Konversi dictionary ke list nilai
nilai = list(surveys.values())

# Tampilkan data setelah dikonversi
print("Data nilai sebelum sorting:", nilai)

# Sorting list dari kecil ke besar
nilai.sort()

# Tampilkan nilai setelah sorting
print("Data nilai setelah sorting :", nilai)

# Ambil nilai tertinggi dan hitung jumlah kemunculannya
nilai_tertinggi = nilai[-1]
jumlah_tertinggi = nilai.count(nilai_tertinggi)

# Cetak hasil
print(f"""
Hasil survey menunjukkan bahwa nilai tertinggi adalah {nilai_tertinggi}.
Nilai tersebut diberikan sebanyak {jumlah_tertinggi} kali 
dari total {len(surveys)} responden.
""")
# Ambil nilai terendah dan hitung jumlah kemunculannya
nilai_terendah = nilai[0]
jumlah_terendah = nilai.count(nilai_terendah)
 
print(f"""
Nilai terendah adalah {nilai_terendah}.
Nilai tersebut diberikan sebanyak {jumlah_terendah} kali
dari total {len(surveys)} responden.
""")
