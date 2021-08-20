var songs = ["Orbit", "Out of Phase", "Daybreak"]
songs.insert("Static", at: 1)
songs.swapAt(0, 1)

let encore = songs.removeLast()
for (position, title) in songs.enumerated() {
    print("\(position + 1). \(title)")
}

print("Encore: \(encore)")
