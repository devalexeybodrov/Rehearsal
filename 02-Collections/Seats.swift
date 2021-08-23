let rows = [
    [true, true, true, false],
    [false, true, false, false],
    [false, false, true, true]
]

var seats = "No pair available"
search: for (row, occupied) in rows.enumerated() where occupied.count >= 2 {
    for index in 1 ..< occupied.count {
        if !occupied[index - 1], !occupied[index] {
            seats = "Row \(row + 1), seats \(index) and \(index + 1)"
            break search
        }
    }
}

print(seats)
