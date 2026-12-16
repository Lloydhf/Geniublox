# Geniublox

**[Play on Roblox](https://www.roblox.com/games/101641316012637/Geniublox-0-2)** · [After the match](design/after-the-match.md) · [Voting and answers](https://github.com/Lloydhf/Lloydhf/tree/main/projects/geniublox) · [Kuzey’s portfolio](https://github.com/Lloydhf)

A multiplayer trivia race for **2–12 players**. Watch your friends vote for the topic, pick a power and answer on your own screen. Every player can use a different language in the same room.

<a href="https://github.com/Lloydhf/Lloydhf/tree/main/projects/geniublox"><img src="https://raw.githubusercontent.com/Lloydhf/Lloydhf/a7d6c37a3b4ac50bce7182b238af856cfd7acc2f/projects/geniublox/images/topic-vote.jpg" width="49%" alt="A Studio test of the topic vote, with twelve portraits on one choice."></a>
<a href="https://www.roblox.com/games/101641316012637/Geniublox-0-2"><img src="https://raw.githubusercontent.com/Lloydhf/Lloydhf/a7d6c37a3b4ac50bce7182b238af856cfd7acc2f/projects/geniublox/images/podium.jpg" width="49%" alt="Rio, a bot, on the Studio winner’s podium."></a>

**Try it in a few minutes.** Open **Geniublox 0.2 (Beta)** and choose **Practice with bots**. Two bots will join you. For a group, create a private room and share its code with friends.

**16 December 2026 · Build 2.5.1** · After a match, take your stars back to the menu and preview a new celebration. The [updated reward screen](design/after-the-match.md#when-a-button-needs-an-explanation) distinguishes a free turn, a price and an unavailable action.

## What do you take away from last place?

In [a Studio match with eleven bots](design/after-the-match.md), the player in twelfth earned **21 stars**. They could go straight into a rematch or take those stars back to the menu. Even with an empty wallet, a player can preview a celebration on their avatar.

<a href="design/after-the-match.md"><img src="design/images/shop-25.jpg" width="49%" alt="A player with zero stars tries a dragon celebration in the 2.5 shop."></a>
<a href="design/after-the-match.md#why-the-last-piece-costs-69-stars"><img src="design/images/frame-241.jpg" width="49%" alt="A 2.4.1 prototype shows a 69-star price for the final frame."></a>

**Why 69 stars?** The Hokus Pokus set costs 444. If you already spent 190 on the celebration and 185 on the hat, the last frame costs 69. The same discount applies whether you finish through the set or the individual item.

[Explore the seven screens](design/after-the-match.md) · [Read the pricing rule](set-pricing.luau) · [Try all six purchase orders](test-pricing.luau)

## Can you win with fewer points?

I wanted the early rounds to matter and the last question to stay interesting. Points give players a head start in the final race. Correct answers then move them along the track.

Here are three anonymous results from a Windows Roblox Player practice match in build 2.3. **Who won?**

| Player | Points | Steps in the final |
| --- | ---: | ---: |
| A | 4,787 | 7 |
| B | 4,461 | 10 |
| C | 4,281 | 7 |

<details>
<summary>Reveal the podium and the tiebreakers</summary>

**B wins** by three steps. A and C both reached step seven. A takes second place on points.

If points also tie, more correct answers win. The next comparison is the total time spent on correct answers, with the shorter time ahead. A complete tie shares the place. Seat number only decides the order of the rows on screen. Two joint winners and the next player receive places **1, 1, 3**.

</details>

The [Luau example](standings.luau) uses this rule. The [eight tests](tests.luau) include a shared win, a full room of twelve tied players and a case where the record is too incomplete to break a tie.

## Do two languages produce the same result?

In **build 2.5.1**, two Studio clients played in English and Indonesian with ten bots. Both screens agreed on all nine intermediate scoreboards and the winner. Each client showed one celebration and one results table.

The layout checks covered **2,322 shop views** across six simulated screen sizes and **1,596 gameplay views** across three. Both included seven languages. [See the recorded checks and their limits](evidence/README.md).

<details>
<summary>Earlier Quick and Full matches from build 2.3</summary>

In a Quick match, two Studio clients used English and Indonesian alongside ten bots. A second run used the same two languages for a Full match without bots.

| Studio check | Quick | Full |
| --- | ---: | ---: |
| Regular questions | 4 | 16 |
| Mini-games | 2 | 2 |
| Final questions | 5 | 6 |
| Matching intermediate scoreboards | 10 | 23 |
| Podium sequences per client | 1 | 1 |
| Final tables per client | 1 | 1 |

The last answer leads directly to the podium. That explains why the Quick match had eleven reveals and only ten intermediate scoreboards. The clients agreed on the winner in both runs.

</details>

## Check the records locally

With the [Luau command-line interpreter](https://github.com/luau-lang/luau/releases) available, run these commands from the repository root.

```sh
luau test-pricing.luau
luau check-251.luau
luau tests.luau
luau check-evidence.luau
```

The first two commands exercise the price rule and check the 2.5.1 records. The last two test podium placement and recount the 2.3 matches. All four run offline. [How the evidence was prepared](evidence/README.md)

## Project and credits

Roblox Studio lists the published **2.5.1** build as place version **13**. The repository contains standalone Luau examples and selected test records. The full place, server code, question bank and account data stay private.

Kuzey directed game design, voting, answer visibility, timing and the finish sequence. OpenAI Codex and other AI tools assisted with implementation, visuals, question content, localization, tests and documentation. [Design references and iteration notes](https://github.com/Lloydhf/Lloydhf/tree/main/projects/geniublox#design-and-credits).
