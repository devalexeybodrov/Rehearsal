let inputLevel = -9
let microphoneConnected = true
let safeToRecord: Bool = microphoneConnected && inputLevel < 0

if !microphoneConnected {
    print("Connect a microphone")
} else {
    switch inputLevel {
    case ..<(-24):
        print("Turn up the gain")
    case -24 ... -6:
        print("Level looks good")
    case -5 ... -1:
        print("Leave more headroom")
    default:
        print("Clipping")
    }
}

print(safeToRecord ? "Ready" : "Check the input")
