@discardableResult
func addEncore(_ titles: String..., to songs: inout [String]) -> Int {
    let originalCount = songs.count
    for title in titles where !title.isEmpty && !songs.contains(title) {
        songs.append(title)
    }
    return songs.count - originalCount
}

var songs = ["Static", "Orbit"]
let added = addEncore("Orbit", "Daybreak", "Daybreak", "Signal", to: &songs)
print("Added \(added) songs")
print(songs.joined(separator: " / "))

assert(added == 2)
assert(songs == ["Static", "Orbit", "Daybreak", "Signal"])
