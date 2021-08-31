let requests = ["Orbit", "Static", "Orbit", "", "Daybreak", "Static", "Orbit"]
var votes: [String: Int] = [:]

for title in requests {
    if title.isEmpty {
        continue
    }
    votes[title, default: 0] += 1
}

var bestCount = 0
var winner = ""
// Alphabetical order breaks ties.
for title in votes.keys.sorted() {
    let count = votes[title, default: 0]
    print("\(title): \(count)")
    if count > bestCount {
        winner = title
        bestCount = count
    }
}

print(winner.isEmpty ? "No requests" : "Play next: \(winner)")
