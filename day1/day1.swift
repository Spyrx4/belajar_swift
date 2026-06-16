








// function
// // only external label
// func tambah(angka1: Int, angka2:Int) -> Int{
//     return angka1 + angka2
// }
// let hasil = tambah(angka1:5, angka2:2)
// print(hasil)

// // include external & internal label
// func tambah(angka1 a: Int, angka2 b:Int) -> Int{
//     return a + b
// }
// let hasil = tambah(angka1:5, angka2:2)
// print(hasil)

// // _ agar bisa langsung mengisi value tanpa memasukkan label
// func tambah(_ a: Int, _ b: Int) -> Int{
//     return a * b
// }

// let hasil = tambah(5, 6)
// print(hasil)

// func labelPrioritas(_ level: Int) -> String{
//     switch level {
//         case 1: return "Tinggi"
//         case 2: return "Normal"
//         default: return "Rendah"
//     }
// }

// func viewTask(nama: String, prioritas: Int, selesai: Bool = false){ // parameter selesai tidak perlu diisi karena default terisi false
//     let status = selesai ? "YES" : "NO"
//     let label = labelPrioritas(prioritas)
//     print("\(status) \(nama) [\(label)]")
// }

// viewTask(nama: "Belajar Swift", prioritas: 1)
// viewTask(nama: "Nugas", prioritas: 1, selesai: true)
// viewTask(nama: "Main game", prioritas: 3)

// func sambut(user: String){
//     return print("Selamat datang \(user)")
// }
// sambut(user: "Alex")

