# What do you take away from last place?

[Play Geniublox](https://www.roblox.com/games/101641316012637/Geniublox-0-2) · [Game overview](../README.md) · [Build checks](../evidence/README.md)

**16 December 2026 · Game design notes by Kuzey**

The highlighted player finished twelfth. They earned **21 stars**. Where should they go next?

<a href="images/results-portrait-25.jpg"><img src="images/results-portrait-25.jpg" width="16.5%" alt="Portrait results with all twelve players in a vertical list and a highlighted final row."></a>
<a href="images/results-landscape-25.jpg"><img src="images/results-landscape-25.jpg" width="80%" alt="The same match in landscape. The list splits after sixth place. The reward and rematch button stay below it."></a>

*Build 2.5 in Studio, one test player and eleven bots. Sen means “you” in Turkish. Open either capture for a closer look.*

I wanted a player to be able to lose the race and still choose a rematch straight away. The yellow button is **Rövanş** (rematch). The other two choices take you to the room or the main menu. The stars appear under the table. You can decide what to do with them later.

The list uses one column in portrait and two in landscape. In both, the outline marks your row. Look at Luna and Pepper at the top. Pepper has more points, but Luna moved one step further in the final. [How the finish works](../README.md#can-you-win-with-fewer-points)

## Try a celebration before choosing it

![The Turkish shop with an avatar trying the Jade Dragon set, six set cards and a stage preview button.](images/shop-25.jpg)

*Build 2.5. The selected set costs 492 stars. The player has zero and can still use “Sahnede dene” to see the full celebration.*

A player can mix a celebration, a crown and a portrait frame. Each slot has 18 choices, including the starter look. That gives **5,832 combinations**. A new look changes what the winner sees on stage. It leaves question time, powers and scoring alone.

## Why the last piece costs 69 stars

Suppose you like the magician’s hat but you are still deciding on the rest of **Hokus Pokus**. Buying the pieces at their list prices would cost 555 stars. The set costs 444. If the discount only applied to the set button, trying one piece first could be expensive.

The shop credits each piece you own at its list price. With one piece left, the individual item and the set button show the same balance.

| Step in the Studio test | Stars spent now | Total spent | Left to complete the set |
| --- | ---: | ---: | ---: |
| Start | 0 | 0 | 444 |
| Celebration | 190 | 190 | 254 |
| Magician’s hat | 185 | 375 | 69 |
| Rabbit ears frame | **69** | **444** | **0** |

![The Turkish Rabbit Ears confirmation shows a price of 69 stars and a remaining wallet balance of 302.](images/frame-241.jpg)

*Earlier prototype, build 2.4.1. Fiyat is the price. Kalan is the wallet balance after the purchase. That build reset items at the end of the session. The 2.5 and 2.5.1 Studio checks repeated the 69-star result with a test balance.*

A useful counterexample is buying the frame **first**. It costs 180 stars. If the hat comes second, the celebration now costs 79. Both paths add up to 444. The [Luau example](../set-pricing.luau) and [tests](../test-pricing.luau) let you change the order without a Roblox account.

## When a button needs an explanation

An earlier version used the same “Sales closed” message for several situations. That left a player guessing whether to wait or leave. In 2.5.1 the space under the wheel explains the next action.

| First turn | Later turn, if available | Account restriction |
| :---: | :---: | :---: |
| ![English first turn with Free and the usual price crossed out.](images/wheel-free-251.jpg) | ![Turkish spin button with a price beside the Robux symbol.](images/wheel-price-251.jpg) | ![A Turkish message replaces the disabled action. The prizes remain visible.](images/wheel-unavailable-251.jpg) |
| The action says **Free**. | The button shows the price before confirmation. | The message says paid spins are unavailable for this account. |

*Build 2.5.1, simulated portrait layouts. The first screen is in English and the others are in Turkish. The balances are test values.*

A temporary failure to check availability has a separate waiting message and a retry. The prizes remain visible when a paid turn is unavailable. The tests used simulated transactions. No Robux changed hands.

## What I would watch in a playtest

I would show the two owned pieces and ask **“How many stars do you think you still need?”** before revealing the price. If a player says 180, I would ask where they looked first. That would help me decide whether the set card needs to show the credit earlier.

This question is still open. [The recorded checks](../evidence/README.md) cover prices, layouts and match results. Testing what people understand will take a separate session.

[Back to Geniublox](../README.md) · [Design role and credits](../README.md#project-and-credits)
