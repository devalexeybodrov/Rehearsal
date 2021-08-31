let rehearsals = [
    ["187", "96", "bad take"],
    ["210", "0", "158", "-1"]
]

let recordings = rehearsals.flatMap { $0 }
let seconds = recordings.compactMap { Int($0) }
let fullSongs = seconds.filter { $0 >= 120 }
let durations = fullSongs.map { "\($0 / 60)m \($0 % 60)s" }
let total = fullSongs.reduce(0, +)

durations.forEach { print($0) }
print("Total: \(total) seconds")

assert(fullSongs == [187, 210, 158])
assert(total == 555)
