func makeCue(for title: String, announcement: @escaping () -> String) -> () -> String {
    { "\(title) — \(announcement())" }
}

var stage = "Studio A"
let printed = makeCue(for: "Poster") { [stage] in stage }
let live = makeCue(for: "Stage call") { stage }

stage = "Studio B"
print(printed())
print(live())

assert(printed() == "Poster — Studio A")
assert(live() == "Stage call — Studio B")
