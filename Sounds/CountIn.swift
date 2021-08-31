let bars = 2
var beat = 1
while beat <= bars * 4 {
    let position = (beat - 1) % 4 + 1
    print(position == 1 ? "ONE" : String(position), terminator: position == 4 ? "\n" : " ")
    beat += 1
}

var takesLeft = 3
repeat {
    print("Take \(4 - takesLeft)")
    takesLeft -= 1
} while takesLeft > 0
