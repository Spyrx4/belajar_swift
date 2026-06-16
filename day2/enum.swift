// enum
// Enum = kumpulan nilai yang sudah pasti. Daripada pakai Int 1/2/3 untuk prioritas, 
// buat enum — lebih aman, tidak bisa salah nilai.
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

// pakai enum
let p = Prioritas.tinggi
print(p.label)
// atau yg lebih ringkas, swift tau tipenya
let p2: Prioritas = .normal
print(p2.label)