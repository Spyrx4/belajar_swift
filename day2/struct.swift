// Struct
// struct vs class — kapan pakai yang mana?
// struct = value type (di-copy saat dikirim ke function). class = reference type (dibagi pakai pointer). 
// Untuk data model seperti Task, struct selalu jadi pilihan pertama di Swift.
import Foundation

struct Task {
    let id: Int
    var nama: String
    var selesai: Bool
    var deadline: String?
    var prioritas: Prioritas // import module untuk memanggil enum prioritas
    var status: String{
        selesai ? "YES":"NO"
    }
}

var task1 = Task(id: 1, nama: "Belajar swift", selesai: false, deadline: "2020-10-08", prioritas: .tinggi)

print(task1.nama)
print(task1.status)

task1.selesai = true
print(task1.status)
print(task1.prioritas.label)