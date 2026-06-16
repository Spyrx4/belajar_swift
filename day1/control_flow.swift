// Control flow
let tasks = ["Belajar", "Bermain", "Istirahat"] // array
let prioritas = 1

// switch dengan nilai
switch prioritas{
    case 1: print("Tinggi")
    case 2: print("Normal")
    case 3: print("Rendah")
    default: print("tidak dikenal")
}

// for loop
print(type(of: tasks))
print("Daftar task")
for (i, task) in tasks.enumerated(){
    print("\(i+1). \(task)")
}