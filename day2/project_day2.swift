// enum
enum Prioritas{
    case tinggi, normal, rendah
    var label: String{
        switch self{
            case .tinggi: return "Tinggi"
            case .normal: return "Normal"
            case .rendah: return "Rendah"
        }
    }
}

// protocol
protocol Displayable{
    var ringkasan: String { get }
    func tampil()
}

// struct
struct Task: Displayable{
    let id: Int
    var nama: String
    var prioritas: Prioritas
    var selesai: Bool = false
    var deadline: String?

    var ringkasan: String{
        "\(selesai ? "YES":"NO") [\(prioritas.label)] \(nama)"
    }

    func tampil(){
        print(ringkasan)
        print("Deadline: \(deadline ?? "Belum diatur")\n")
    }
}

// extension
extension Task{
    func toggleSelesai() -> Task{
        Task(id: id, nama: nama, prioritas: prioritas, selesai: !selesai, deadline: deadline)
    }
}

print("TaskMate")
var tasks = [
    Task(id: 1, nama: "Belajar Swift", prioritas: .tinggi, deadline: "2026-06-20"),
    Task(id: 2, nama: "Tugas Kuliah", prioritas: .tinggi, deadline: "2026-06-16"),
    Task(id: 3, nama: "Project", prioritas: .normal, deadline: "2026-07-20"),
]

tasks[2] = tasks[2].toggleSelesai()

for task in tasks { task.tampil() }

let selesai = tasks.filter { $0.selesai}.count
print("=== summary ===")
print("Total    : \(tasks.count)")
print("Selesai  : \(selesai)")
print("Pending  : \(tasks.count - selesai)")
