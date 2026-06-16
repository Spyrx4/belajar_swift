// Dictionary = pasangan key → value. Seperti kamus — cari berdasarkan kata kunci, dapat definisinya. 
// Tidak berurutan, key harus unik.
var nilaiMhs: [String: Double] = [
    "Algoritma": 90,
    "Metopen": 85,
    "Testing": 80,
]

// Akses — selalu return Optional!
let n = nilaiMhs["Algoritma"] // optional(90.0)
let n2 = nilaiMhs["Algoritma"] ?? 0 // 90.0

// insert , update, remove
nilaiMhs["Machine Learning"] = 95 // insert
nilaiMhs["Testing"] = 85 // update
nilaiMhs.removeValue(forKey: "Testing") // remove

for (matkul, nilai) in nilaiMhs.sorted(by: { $0.key < $1.key }){
    print("\(matkul): \(nilai)")
}

if nilaiMhs["Fisika"] != nil{
    print("ada")
} else{
    print("tidak ada")
}