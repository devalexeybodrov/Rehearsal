typealias Song = (title: String, seconds: Int)

func makeSet(from songs: [Song], budget: Int, include: (Song) -> Bool) -> [Song] {
    var remaining = budget
    var selected: [Song] = []
    // Keep the rehearsal order. A long song can be skipped to let a shorter one fit.
    for song in songs where song.seconds > 0 && song.seconds <= remaining && include(song) {
        selected.append(song)
        remaining -= song.seconds
    }
    return selected
}

let songs: [Song] = [("Static", 180), ("Intro", 40), ("Orbit", 260), ("Daybreak", 120)]
let radio = makeSet(from: songs, budget: 300) { $0.seconds >= 90 }
let titles = radio.map(\.title)
let total = radio.reduce(0) { $0 + $1.seconds }

print(titles.joined(separator: " / "))
print("On air: \(total) sec")

assert(titles == ["Static", "Daybreak"])
assert(total == 300)
assert(makeSet(from: songs, budget: 0) { _ in true }.isEmpty)
