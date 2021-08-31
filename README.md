# Swift Basics · Rehearsal room

Small Swift exercises about a band getting ready for a show. Each file runs on its own. Start with the concert poster, then work up to picking a set list.

## First run

```sh
swift 01-Values/Poster.swift
```

Change the venue or the opening time and run the file again. To check the original examples together, run `./check.sh` from this folder. A Swift toolchain is the only prerequisite.

## The rehearsal schedule

| August | Exercise | Swift |
| --- | --- | --- |
| 15 | [Print the poster](01-Values/Poster.swift) | Constants, variables, interpolation |
| 16 | [Time a song](01-Values/Tempo.swift) | Numeric conversion and remainders |
| 17 | [Check the mic](01-Values/Soundcheck.swift) | Booleans, ranges and switch |
| 18 | [Label a take](01-Values/TrackLabel.swift) | Tuples, Unicode and UTF-8 |
| 19 | [Count in](01-Values/CountIn.swift) | While and repeat-while loops |
| 20 | [Reorder the set](02-Collections/SetList.swift) | Array mutation and enumeration |
| 21 | [Check the guest list](02-Collections/GuestList.swift) | Set operations |
| 22 | [Count requests](02-Collections/Requests.swift) | Dictionary defaults and tie-breaking |
| 23 | [Find adjacent seats](02-Collections/Seats.swift) | Nested arrays and labeled breaks |
| 24 | [Add breaks between songs](03-Functions/RunningTime.swift) | Parameters, defaults and return values |
| 25 | [Read timestamps](03-Functions/Timestamps.swift) | Optional binding and guard |
| 26 | [Add an encore](03-Functions/Encore.swift) | Variadic parameters and inout |
| 27 | [Sort the tracks](04-Closures/TrackOrder.swift) | Function arguments and trailing closures |
| 28 | [Clean up the playlist](04-Closures/Playlist.swift) | flatMap, compactMap, filter, map and reduce |
| 29 | [Count takes](04-Closures/TakeCounter.swift) | Captured state and nested functions |
| 30 | [Move the show](04-Closures/CueSheet.swift) | Escaping closures and capture lists |
| 31 | [Pick a five-minute set](04-Closures/SetBuilder.swift) | Predicates, tuples and a time budget |

## Try a different running order

The last exercise accepts songs in rehearsal order. With a 300-second limit, the 180-second opener leaves exactly enough room for the 120-second closer.

```text
Static / Daybreak
On air: 300 sec
```

Move the 260-second song to the front. Which songs still fit? Try replacing the selection rule with a closure that accepts every track, including the 40-second intro.

## Study dates

A reconstruction of lessons from August 15–31, 2021. The examples target Swift 5.4. Git author dates follow the study calendar. Committer dates show when the reconstruction was made.

Checked with Swift 6.2.4, SwiftFormat 0.64.1 and SwiftLint 0.65.1. The original Swift 5.4 compiler was unavailable for this run.
