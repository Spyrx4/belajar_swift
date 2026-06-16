let nilai = [85, 78, 90, 87, 75, 80, 80, 90, 59, 16]
// MAP -> Transform tiap element

let grades = nilai.map{ n -> String in
switch n{
    case 85...100: return "A"
    case 70..<85: return "B"
    case 60..<70: return "C"
    default: return "D"
}}
print(grades)

// filter
let lulus = nilai.filter{ $0 >= 60 }
let tidakLulus = nilai.filter{ $0 < 60 }
print("Lulus: \(lulus)")
print("Tidak lulus: \(tidakLulus)")
