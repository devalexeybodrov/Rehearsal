func makeCounter(startingAt first: Int = 1) -> () -> Int {
    var take = first
    return {
        defer { take += 1 }
        return take
    }
}

let guitar = makeCounter()
let drums = makeCounter(startingAt: 4)
let secondMic = guitar

print("Guitar: \(guitar())")
print("Drums: \(drums())")
print("Guitar, second mic: \(secondMic())")
print("Guitar: \(guitar())")
