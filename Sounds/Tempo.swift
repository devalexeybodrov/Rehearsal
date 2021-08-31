let beatsPerMinute = 96
let beatsPerBar = 4
let bars = 72

let totalBeats = beatsPerBar * bars
let secondsPerBeat = 60.0 / Double(beatsPerMinute)
let duration = Int((Double(totalBeats) * secondsPerBeat).rounded())
let minutes = duration / 60
let seconds = duration % 60

print("\(bars) bars at \(beatsPerMinute) bpm")
print("\(minutes) min \(seconds) sec")
