// enum
enum Prioritas{
    case tinggi
    case normal
    case rendah

    // computed property di dalam enum
    var label: String{
        switch self{
            case .tinggi: return "Tinggi"
            case .normal: return "Normal"
            case .rendah: return "Rendah"
        }
    }
}

// // pakai enum
// let p = Prioritas.tinggi
// print(p.label)
// // atau yg lebih ringkas, swift tau tipenya
// let p2: Prioritas = .normal
// print(p2.label)

// Protocol = kontrak. "Siapapun yang adopt protocol ini, wajib punya property/function ini." 
// Seperti interface di Java atau abstract class di Python.
// protocol
// define protocol
protocol Displayable{
    var ringkasan: String { get }
    func tampil()
}

// struct adopt protocol
struct Task: Displayable {
    let id: Int
    var nama: String
    var prioritas: Prioritas
    var selesai: Bool
    var deadline: String?

    var ringkasan: String{
        "\(selesai ? "YES":"NO") \(nama) [\(prioritas.label)]"
    }

    func tampil(){
        let dl = deadline ?? "Belum diatur"
        print(ringkasan)
        print(" Deadline: \(dl)")
    }
}

var t = Task(id: 1, nama: "Belajar Swift", prioritas: .tinggi, selesai: false, deadline: "2026-10-10")

t.tampil()