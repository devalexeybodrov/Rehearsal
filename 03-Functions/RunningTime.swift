func runningTime(of songs: [Int], gap: Int = 20) -> Int {
    guard !songs.isEmpty else { return 0 }
    var seconds = 0
    for duration in songs {
        seconds += duration
    }
    return seconds + (songs.count - 1) * gap
}

func clock(_ seconds: Int) -> String {
    let remainder = seconds % 60
    let suffix = remainder < 10 ? "0\(remainder)" : String(remainder)
    return "\(seconds / 60):\(suffix)"
}

let setList = [196, 211, 158]
print("Live: \(clock(runningTime(of: setList)))")
print("Recording: \(clock(runningTime(of: setList, gap: 0)))")

assert(runningTime(of: []) == 0)
assert(runningTime(of: [120]) == 120)
assert(clock(63) == "1:03")
