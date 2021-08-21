let invited: Set<String> = ["Ira", "Max", "Alex", "Nina"]
let arrived: Set<String> = ["Nina", "Max", "Sam"]

let checkedIn = invited.intersection(arrived)
let stillExpected = invited.subtracting(arrived)
let onTheDoor = arrived.subtracting(invited)

print("Checked in: \(checkedIn.sorted().joined(separator: ", "))")
print("Still expected: \(stillExpected.sorted().joined(separator: ", "))")
print("Walk-ins: \(onTheDoor.sorted().joined(separator: ", "))")
print("Total names: \(invited.union(arrived).count)")
