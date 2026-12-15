# Reading the Geniublox 2.3 record

[Back to the game](../README.md) · [Public counters](build23.luau) · [Offline consistency check](../check-evidence.luau)

This is a small extract from the 15 December 2026 build checks. The public listing is Geniublox 0.2 (Beta). Roblox Studio recorded the release as place version 9. The original build review compared all 39 scripts in the reopened place with the local 2.3 build.

## What was kept

- **Layouts** contains one row per language and simulated screen size. Each row represents 76 UI states. The sizes are 1279 × 720, 401 × 778 and 705 × 338. The language codes cover Turkish, English, Spanish, Brazilian Portuguese, French, German and Indonesian.
- **Rooms** contains counters from two Studio clients for each of two matches. The test originally compared both scoreboards at each step. The extract retains how many comparisons matched and whether the client reports agreed on the winner. It omits the winner’s identity and the underlying scoreboards.
- **Practice** contains only steps and points from a separate Roblox Player match against two bots. A, B and C are labels assigned for the example. No tiebreak in that match required the counts or times of correct answers.

| Counter | Meaning |
| --- | --- |
| `pages`, `labels`, `buttons` | States visited, text labels measured and active buttons checked |
| `ceremonies` | Checks of the podium interface across layout variants |
| `question`, `pairs`, `split`, `final` | Main questions, matching rounds, sorting rounds and final questions |
| `reveal` | All answer and mini-game reveals, including the last one |
| `standings`, `boardUI`, `matchedBoards` | Intermediate standings received, displayed and matched across both clients |
| `ceremony`, `results` | Podium sequence and final table for one client |

## What the public scripts can establish

The [checker](../check-evidence.luau) verifies coverage, recalculates totals and checks that every intermediate table has a matching comparison. It cannot re-create the original Studio sessions or inspect the underlying private reports.

The [ranking example](../standings.luau) is a standalone adaptation of the finish rules. A local comparison used 200 generated scoreboards for each room size from two to twelve. All 2,200 produced the same display order and competitive places as the 2.3 ranking functions. That comparison used the private build. The eight public tests can be run on their own.

These checks cover software behavior. Understanding the rules, enjoying the game and returning to play are separate questions for human playtests.
