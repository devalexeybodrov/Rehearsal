let tracks = [
    (title: "Orbit", seconds: 210),
    (title: "Daybreak", seconds: 175),
    (title: "Static", seconds: 175)
]

func showOrder(by comesFirst: (Int, Int) -> Bool) {
    let ordered = tracks.sorted { left, right in
        if left.seconds == right.seconds {
            return left.title < right.title
        }
        return comesFirst(left.seconds, right.seconds)
    }
    print(ordered.map(\.title).joined(separator: " / "))
}

showOrder(by: <)
showOrder { first, second in first > second }
