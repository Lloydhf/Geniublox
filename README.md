# Geniublox

**[Play on Roblox](https://www.roblox.com/games/101641316012637/Geniublox-0-2)** · [Design notes and screenshots](https://github.com/Lloydhf/Lloydhf/tree/main/projects/geniublox) · [Kuzey’s portfolio](https://github.com/Lloydhf)

A multiplayer trivia race for **2–12 players**. Watch your friends vote for the topic, pick a power and answer on your own screen. Every player can use a different language in the same room.

<a href="https://github.com/Lloydhf/Lloydhf/tree/main/projects/geniublox"><img src="https://raw.githubusercontent.com/Lloydhf/Lloydhf/a7d6c37a3b4ac50bce7182b238af856cfd7acc2f/projects/geniublox/images/topic-vote.jpg" width="49%" alt="A Studio test of the topic vote, with twelve portraits on one choice."></a>
<a href="https://www.roblox.com/games/101641316012637/Geniublox-0-2"><img src="https://raw.githubusercontent.com/Lloydhf/Lloydhf/a7d6c37a3b4ac50bce7182b238af856cfd7acc2f/projects/geniublox/images/podium.jpg" width="49%" alt="Rio, a bot, on the Studio winner’s podium."></a>

**Try it in a few minutes.** Open **Geniublox 0.2 (Beta)** and choose **Practice with bots**. You can play against two bots without waiting for a full room. For a group, create a private room and share its code with your friends.

## Can you win with fewer points?

I wanted the early rounds to matter and the last question to stay interesting. Points give players a head start in the final race. Correct answers then move them along the track.

Here are three anonymous results from a Windows Roblox Player practice match. **Who won?**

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

In a Quick match, two Studio clients used English and Indonesian alongside ten bots. A second run used the same two languages for a Full match without bots. Each client had its own text. They needed to agree on the standings.

| Studio check | Quick | Full |
| --- | ---: | ---: |
| Regular questions | 4 | 16 |
| Mini-games | 2 | 2 |
| Final questions | 5 | 6 |
| Matching intermediate scoreboards | 10 | 23 |
| Podium sequences per client | 1 | 1 |
| Final tables per client | 1 | 1 |

The last answer leads directly to the podium. That explains why the Quick match had eleven reveals and only ten intermediate scoreboards. The clients agreed on the winner in both runs.

A separate layout pass covered **seven languages × three simulated sizes × 76 interface states**. The checks found no overflow or overlapping buttons in those 1,596 states. Physical phones and a room of twelve people remain open tests.

## Check the records locally

With the [Luau command-line interpreter](https://github.com/luau-lang/luau/releases) available, run these commands from the repository root.

```sh
luau tests.luau
luau check-evidence.luau
```

The first command exercises the ranking rule. The second recounts the [recorded layout and match checks](evidence/build23.luau) and prints the practice standings. Both run offline. [How the evidence was prepared](evidence/README.md)

## Project and credits

The public game is on Roblox. This repository documents the **15 December 2026** release, internally called **build 2.3**. It contains a standalone ranking example and selected test records. The full place, server code, question bank and account data stay outside the repository.

Kuzey directed game design, voting, answer visibility, timing and the finish sequence. OpenAI Codex and other AI tools assisted with implementation, visuals, question content, localization, tests and documentation. [Design references and iteration notes](https://github.com/Lloydhf/Lloydhf/tree/main/projects/geniublox#design-and-credits).
