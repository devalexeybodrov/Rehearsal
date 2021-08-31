# Rehearsal

I'm learning Swift with a few small problems from band practice. How long does a set take if we stop between songs? Can two people sit next to each other? What happens to a poster if the venue changes?

Each file runs on its own. Try this one first.

```sh
swift Timing/RunningTime.swift
```

The same three songs take 9:25 on the recording and 10:05 live. There are only two breaks. Adding a pause after the last song would throw the answer off by 20 seconds.

### A few things to try

- [Tempo](Sounds/Tempo.swift) — change the BPM and see how long 72 bars take.
- [Seats](Guests/Seats.swift) — try to find a pair of empty seats without crossing into the next row.
- [Timestamps](Timing/Timestamps.swift) — `3:14` works. What should happen with `2:70`?
- [Cue sheet](Songs/CueSheet.swift) — remove `[stage]` from the first closure. Both announcements now use the new room.

Run `./check.sh` to compare all 17 scripts with their expected output.

---

Rebuilt from an August 2021 study plan. Author dates follow that plan. Committer dates show the rebuild. Written for Swift 5.4 and checked with Swift 6.2.4.
