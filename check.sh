#!/bin/sh
set -eu
cd "$(dirname "$0")"

count=0
check() {
    actual=$(swift "$1.swift")
    if [ "$actual" != "$2" ]; then
        printf 'Unexpected output from %s.swift\nExpected\n%s\nActual\n%s\n' "$1" "$2" "$actual" >&2
        exit 1
    fi
    count=$((count + 1))
}

check 01-Values/Poster 'Paper Satellites at Room 8
Doors open at 19:00'
check 01-Values/Tempo '72 bars at 96 bpm
3 min 0 sec'
check 01-Values/Soundcheck 'Level looks good
Ready'
check 01-Values/TrackLabel '04 · Été à Tokyo
Starts with É: true
Characters: 11
UTF-8 bytes: 14'
check 01-Values/CountIn 'ONE 2 3 4
ONE 2 3 4
Take 1
Take 2
Take 3'
check 02-Collections/SetList '1. Static
2. Orbit
3. Out of Phase
Encore: Daybreak'
check 02-Collections/GuestList 'Checked in: Max, Nina
Still expected: Alex, Ira
Walk-ins: Sam
Total names: 5'
check 02-Collections/Requests 'Daybreak: 1
Orbit: 3
Static: 2
Play next: Orbit'
check 02-Collections/Seats 'Row 2, seats 3 and 4'
check 03-Functions/RunningTime 'Live: 10:05
Recording: 9:25'
check 03-Functions/Timestamps '3:14 = 194 sec
Check 2:70
0:59 = 59 sec
Check 7:
Check 1:02:03'
check 03-Functions/Encore 'Added 2 songs
Static / Orbit / Daybreak / Signal'
check 04-Closures/TrackOrder 'Daybreak / Static / Orbit
Orbit / Daybreak / Static'
check 04-Closures/Playlist '3m 7s
3m 30s
2m 38s
Total: 555 seconds'
check 04-Closures/TakeCounter 'Guitar: 1
Drums: 4
Guitar, second mic: 2
Guitar: 3'
check 04-Closures/CueSheet 'Poster — Studio A
Stage call — Studio B'
check 04-Closures/SetBuilder 'Static / Daybreak
On air: 300 sec'

set -- 0*/*.swift
if [ "$#" -ne "$count" ]; then
    echo "Each lesson needs an output check." >&2
    exit 1
fi
printf '%d examples passed.\n' "$count"
