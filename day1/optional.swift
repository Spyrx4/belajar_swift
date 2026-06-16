// Optionals =====
var deadline: String? = nil // boleh kosong

deadline = "2026-06-20"

// 
if let d = deadline {
    print("Deadline: \(d)")
} else{
    print("Tidak ada deadline")
}
// nill coalescing = kasih default nilai
let tampil = deadline ?? "Belum di set"
print(tampil)