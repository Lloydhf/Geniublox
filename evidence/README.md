# How the game was checked

[Game overview](../README.md) · [After the match](../design/after-the-match.md) · [2.5.1 counters](build251.luau) · [2.5.1 checker](../check-251.luau)

## 16 December 2026 · Builds 2.5 and 2.5.1

The public title is **Geniublox 0.2 (Beta)**. Roblox Studio uses a separate place version for each upload.

| Project build | Published place version | Release check |
| --- | ---: | --- |
| 2.5 | 11 | A Windows Roblox Player account kept an existing starter reward across two sessions without a second grant. |
| **2.5.1** | **13** | The published copy matched the tested build across 58 scripts and 40 mesh parts. The shop and reward screens opened in Roblox Player. |

Before the 2.5.1 release, 64 Luau files compiled and 1,056 simulated matches ran. The reopened place matched the tested scripts, models and textures. A separate Studio check covered all 18 set previews. These are software checks. No Robux were spent.

### Can a player come back to a set later?

In both builds, a Studio match ended with 21 stars still visible back at the menu. A separate test credit made it possible to buy the celebration and crown. The individual frame and the set then both cost **69 stars**. Completing the set cost **444 stars** in total. The [screenshots](../design/after-the-match.md#why-the-last-piece-costs-69-stars) label the earlier 2.4.1 prototype separately.

The public [pricing example](../set-pricing.luau) implements the three-piece rule in isolation. A local comparison with the project catalog covered 18 sets, eight possible combinations of owned pieces and four choices per combination. All **576 prices matched**. The catalog logic is the same in both build files. Repeating that comparison needs the private project. The [public tests](../test-pricing.luau) independently check all six purchase orders in each of the five price tiers, including the free starter set.

### What the 2.5.1 counters measure

| Studio check | Recorded result |
| --- | --- |
| Game screens | 21 language and size combinations × 76 views. 60,793 labels and 6,510 buttons checked. |
| Shop screens | Six simulated sizes × 387 views each. Each size includes seven languages. 66,969 labels and 20,316 buttons checked. |
| Wheel animation | Eight starting positions × eight ending positions. Half of the 64 transitions used reduced motion. The client ignored 64 stale result notifications. |
| Quick match | Two clients, ten bots. Four regular questions, two mini-games, four final questions. Both clients agreed on nine intermediate boards and the winner. |

The layout tests reported no text overflow or overlapping buttons in the measured views. The shop totals already include all seven languages. A view is a test case on a simulated screen. A single session can produce many views.

The [offline checker](../check-251.luau) totals the rows, compares the two clients’ counters and checks the recorded prices against the public example. It cannot rerun Studio, recreate a transaction or recover the original scoreboards. The extract keeps numeric counts, language codes, simulated dimensions and a flag for agreement on the winner. It omits names, account records and purchase details.

Physical phones and a room of twelve human players still need testing. Whether a first-time player understands the discount is a separate [playtest question](../design/after-the-match.md#what-i-would-watch-in-a-playtest).

## 15 December 2026 · Build 2.3

[Back to the game](../README.md) · [Public counters](build23.luau) · [Offline consistency check](../check-evidence.luau)

This is a small extract from the 15 December 2026 build checks. The public listing is Geniublox 0.2 (Beta). Roblox Studio recorded the release as place version 9. The original build review compared all 39 scripts in the reopened place with the local 2.3 build.

### What was kept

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

### What the public scripts can establish

The [checker](../check-evidence.luau) verifies coverage, recalculates totals and checks that every intermediate table has a matching comparison. It cannot re-create the original Studio sessions or inspect the underlying private reports.

The [ranking example](../standings.luau) is a standalone adaptation of the finish rules. A local comparison used 200 generated scoreboards for each room size from two to twelve. All 2,200 produced the same display order and competitive places as the 2.3 ranking functions. That comparison used the private build. The eight public tests can be run on their own.

These checks cover software behavior. Understanding the rules, enjoying the game and returning to play are separate questions for human playtests.
