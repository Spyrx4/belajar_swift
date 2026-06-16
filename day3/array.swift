// Array = koleksi data berurutan, boleh duplikat
var nilai: [Int] = [80, 90, 75, 88]

print(nilai[0]) // by index
print(nilai.first!)
print(nilai.last!)
print(nilai.count)

nilai.append(78) // [80, 90, 75, 88, 78] // insert value
nilai.insert(92, at: 2) // [80, 90, 92, 75, 88] // insert value ke urutan yg diinginkan dengan index
nilai.remove(at: 0) // hapus index 0

print(nilai.contains(92)) // true -> ada nilai 92 di dalam array
print(nilai.isEmpty) // false -> array tidak kosong

for (i, n) in nilai.enumerated(){
    print("\(i+1). \(n)")
}