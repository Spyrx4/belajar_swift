import Foundation
// enum grad
enum Grade {
    case a, b, c, d, e

    // buat dari nilai angka
    static func dari(_ nilai: Double) -> Grade {
        switch nilai{
            case 85...100: return .a
            case 70..<85: return .b
            case 60..<70: return .c
            case 50..<60:   return .d
            default: return .e
        }
    }

    var label: String{
        switch self{
            case .a: return "A"
            case .b: return "B"
            case .c: return "C"
            case .d: return "D"
            case .e: return "E"
        }
    }
    
    var bobot: Double{
        switch self{
            case .a: return 4.0
            case .b: return 3.0
            case .c: return 2.0
            case .d: return 1.0
            case .e: return 0.0
        }
    }

    var keterangan: String{
        switch self{
            case .a: return "Sangat Baik"
            case .b: return "Baik"
            case .c: return "Cukup"
            case .d: return "Kurang"
            case .e: return "Gagal"
        }
    }
}
// struct Mata Kuliah
struct MatKul{
    let nama: String
    let sks: Int
    let nilai: Double

    var grade: Grade { Grade.dari(nilai)}
}

// protocol

protocol Reportable{
    func tampil()
    var ringkasan: String { get }
}

// struct mahasiswa
struct Mahasiswa: Reportable{
    let nim: String
    let nama: String
    var matkul: [MatKul]

    var ipk: Double{
        guard !matkul.isEmpty else { return 0.0 }
        let totalBobot = matkul.reduce(0.0){
            $0 + ($1.grade.bobot * Double($1.sks))
        }
        let totalSks = matkul.reduce(0) { $0 + $1.sks }
        return totalBobot / Double(totalSks)
    }

    var gradeIPK: String{
        switch ipk{
            case 3.5...4.0: return "Cumlaude"
            case 3.0..<3.5: return "sangat Memuaskan"
            case 2.5..<3.0: return "Memuaskan"
            case 2.0..<2.5: return "Cukup"
            default: return "Kurang"
        }
    }

    var ringkasan: String{
        String(format: "%@ | %@ | IPK: %.2f (%@)", nim, nama, ipk, gradeIPK)
    }

    func tampil(){
        print("\(nama) \(nim)")
        for mk in matkul{
            print(String(format: "| %-20@ SKS: %d | Nilai: %5.1f | Grade: %@ (%@)", 
                         mk.nama as NSString, 
                         mk.sks, 
                         mk.nilai, 
                         mk.grade.label as NSString, 
                         mk.grade.keterangan as NSString))
        }
        print(String(format: "│ IPK: %.2f — %@", ipk, gradeIPK as NSString))
    }
}

// extension = statistik & ranking
extension Mahasiswa{
    var nilaiTertinggi: MatKul? {
        matkul.max(by: { $0.nilai < $1.nilai})
    }
    var nilaiTerendah: MatKul? {
        matkul.min(by: { $0.nilai < $1.nilai})
    }

    func showStatistic(){
        guard let tertinggi = nilaiTertinggi, 
        let terendah = nilaiTerendah else {
            print("Tidak ada data Mata Kuliah")
            return
        }
        print("Terbaik: \(tertinggi.nama) (\(tertinggi.nilai))")
        print("Terendah: \(terendah.nama) (\(terendah.nilai))")
    }
}

var mahasiswas: [Mahasiswa] = [
    Mahasiswa(nim: "2021001", nama: "Supryadin", matkul: [
        MatKul(nama: "Algoritma",        sks: 3, nilai: 90),
        MatKul(nama: "Basis Data",       sks: 3, nilai: 78),
        MatKul(nama: "Kalkulus",         sks: 2, nilai: 65),
        MatKul(nama: "Machine Learning", sks: 3, nilai: 88),
    ]),
    Mahasiswa(nim: "2021002", nama: "Andi Saputra", matkul: [
        MatKul(nama: "Algoritma",        sks: 3, nilai: 72),
        MatKul(nama: "Basis Data",       sks: 3, nilai: 85),
        MatKul(nama: "Kalkulus",         sks: 2, nilai: 55),
        MatKul(nama: "Machine Learning", sks: 3, nilai: 70),
    ]),
    Mahasiswa(nim: "2021003", nama: "Siti Rahayu", matkul: [
        MatKul(nama: "Algoritma",        sks: 3, nilai: 95),
        MatKul(nama: "Basis Data",       sks: 3, nilai: 92),
        MatKul(nama: "Kalkulus",         sks: 2, nilai: 88),
        MatKul(nama: "Machine Learning", sks: 3, nilai: 91),
    ])
]

print("\nSistem Nilai Mahasiswa")
for mhs in mahasiswas{
    mhs.tampil()
    mhs.showStatistic()
    print("")
}

// ranking
let ranking = mahasiswas.sorted { $0.ipk > $1.ipk }
print("\nRanking IPK")
for (i, mhs) in ranking.enumerated(){
    print(String(format: "%d. %-15@ IPK: %.2f — %@", i+1, mhs.nama as NSString, mhs.ipk, mhs.gradeIPK as NSString))
}

// Statstik Kelas
let avgIPK = mahasiswas.reduce(0.0) { $0 + $1.ipk} / Double(mahasiswas.count)
let terbaik = ranking.first!
let terendah = ranking.last!


print("\nStatistik Kelas")
print(String(format: "Rata-rata IPK : %.2f", avgIPK))
print("IPK Tertinggi : \(terbaik.nama) (\(String(format: "%.2f", terbaik.ipk)))")
print("IPK Terendah  : \(terendah.nama) (\(String(format: "%.2f", terendah.ipk)))")
