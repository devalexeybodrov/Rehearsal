let track = (title: "Été à Tokyo", take: 4)
let firstLetter: Character = "É"
let number = track.take < 10 ? "0\(track.take)" : String(track.take)
let label = "\(number) · \(track.title)"

print(label)
print("Starts with \(firstLetter): \(track.title.first == firstLetter)")
print("Characters: \(track.title.count)")
print("UTF-8 bytes: \(track.title.utf8.count)")
