func seconds(from time: String) -> Int? {
    let fields = time.split(separator: ":", omittingEmptySubsequences: false)
    guard fields.count == 2, fields[1].count == 2,
          fields[0].allSatisfy(\.isNumber), fields[1].allSatisfy(\.isNumber),
          let minutes = Int(fields[0]), let seconds = Int(fields[1]),
          (0 ..< 60).contains(seconds), minutes <= (Int.max - seconds) / 60
    else { return nil }
    return minutes * 60 + seconds
}

for entry in ["3:14", "2:70", "0:59", "7:", "1:02:03"] {
    if let duration = seconds(from: entry) {
        print("\(entry) = \(duration) sec")
    } else {
        print("Check \(entry)")
    }
}

assert(seconds(from: "0:00") == 0)
assert(seconds(from: "0:60") == nil)
assert(seconds(from: "9:+1") == nil)
assert(seconds(from: "\(Int.max):01") == nil)
