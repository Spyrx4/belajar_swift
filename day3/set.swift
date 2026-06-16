// Set = koleksi unik, tidak berurutan, tidak ada duplikat. 
// Pakai ketika kamu butuh data tanpa pengulangan atau operasi matematika himpunan.

// value set tidak bisa dipanggil dengan index ataupun key
// set otomatis menghapus duplikat
var matkul: Set<String> = ["Algoritma", "Database", "Testing", "Database"]
print(matkul)

// insert, update, remove
matkul.insert("RPL")
matkul.remove("Database")

// operasi himpunan 
let semester1: Set = ["Algoritma", "Database", "Testing"]
let semester2: Set = ["Metpen", "MPSI", "RPL", "Database"]

print(semester1.union(semester2)) // gabungan
print(semester1.intersection(semester2)) // irisan: "Database"
print(semester1.subtracting(semester2)) // ambil matkul yg ada di semester 1 tapi tidak ada di semester 2
print(semester2.subtracting(semester1)) // ambil matkul yg ada di semester 2 tapi tidak ada di semester 1