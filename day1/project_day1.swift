import Foundation

let appName = "TaskMate"
var totalSelesai = 0

func labelPrioritas(_ level: Int) -> String{
    switch level {
        case 1: return "Tinggi"
        case 2: return "Sedang"
        default: return "Rendah"
    }
} 

func viewTask(nama: String, prioritas: Int, deadline: String?, selesai: Bool){
    if selesai { totalSelesai += 1 }
    let status = selesai ? "YES": "NO"
    let label = labelPrioritas(prioritas)
    let dl = deadline ?? "Belum ditentukan"
    print("\(status) \(nama)")
    print("\(label) | deadline: \(dl)\n")
}

print("===\(appName) - Daftar Tugas ===\n")
let tasks: [(nama: String, prioritas: Int, deadline: String?, selesai: Bool)] = [
    ("Belajar swift", 1, "20206-10-20", false),
    ("Tugas pemrograman", 1, "20206-10-12", true),
    ("Workout", 2, nil, false),
    ("fix bug website", 1, "2026-10-13", true),
]
for task in tasks {
    viewTask(nama: task.nama, prioritas: task.prioritas, deadline: task.deadline, selesai: task.selesai)
}

print("Summary")
print("total task: \(tasks.count)")
print("selesai: \(totalSelesai)")
print("belum selesai: \(tasks.count - totalSelesai)")