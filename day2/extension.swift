
// Extension = tambah fungsi ke struct/class/enum yang sudah ada, tanpa ubah kode aslinya. Sangat berguna untuk organisisasi kode.
enum Prioritas{
    case tinggi
    case normal
    case rendah

    var label: String{
        switch self{
            case .tinggi: return "Tinggi"
            case .normal: return "Normal"
            case .rendah: return "Rendah"
            }
        }
}

struct Task{
    let id: Int
    var nama: String
    var prioritas: Prioritas
    var selesai: Bool
    var deadline: String?
    var status: String{
        selesai ? "YES":"NO"
    }
}

extension Task {
    var isOverdue: Bool {
        guard let dl = deadline else { return false } // handle value optional (examp: String?)
        return dl < "2026-06-15" && !selesai // cek jika melewati deadline = true, tidak = false
    }

    func toggleSelesai() -> Task {
    // struct immutable (tidak dapat diubah), jadi return task baru
        Task(id: id, nama: nama, prioritas: prioritas, selesai: !selesai, deadline: deadline)
    }
}

var task = Task(id: 1, nama: "review PR", prioritas: .normal, selesai: false, deadline: "2026-08-26") // deadline

print(task.isOverdue)
task = task.toggleSelesai()
print(task.selesai)