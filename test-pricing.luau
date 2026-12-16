--!strict
local quote = require("./set-pricing")
type Piece = "celebration" | "crown" | "frame"
local slots: { Piece } = { "celebration", "crown", "frame" }

-- The same piece can cost a different amount depending on what you own.
local magic = { celebration = 190, crown = 185, frame = 180 }
assert(quote(magic, {}, "frame") == 180, "A first piece has its usual price")
assert(quote(magic, {}, "set") == 444, "The complete set costs 444 stars")
assert(quote(magic, { celebration = true }, "set") == 254, "Credit the first piece")
assert(quote(magic, { celebration = true }, "crown") == 185, "Keep the second price")
local pair = { celebration = true, crown = true }
assert(quote(magic, pair, "frame") == 69, "The last piece keeps the set discount")
assert(quote(magic, pair, "set") == 69, "Both routes show the same amount")
assert(quote(magic, pair, "crown") == 0, "Never charge for a piece twice")

-- Expected totals come from the five price tiers in the game.
local tiers = {
    { prices = { celebration = 0, crown = 0, frame = 0 }, total = 0 },
    { prices = { celebration = 170, crown = 165, frame = 160 }, total = 396 },
    { prices = { celebration = 180, crown = 175, frame = 170 }, total = 420 },
    { prices = magic, total = 444 },
    { prices = { celebration = 215, crown = 205, frame = 195 }, total = 492 },
}

local orders = 0
for _, tier in tiers do
    for _, first in slots do
        for _, second in slots do
            if first == second then continue end
            for _, last in slots do
                if last == first or last == second then continue end

                local owned: { [string]: boolean } = {}
                local paid = 0
                for _, piece in { first, second, last } do
                    assert(paid + quote(tier.prices, owned, "set") == tier.total)
                    local nextPrice = quote(tier.prices, owned, piece)
                    assert(nextPrice >= 0 and not owned[piece])
                    paid += nextPrice
                    owned[piece] = true
                    assert(quote(tier.prices, owned, piece) == 0)
                end
                assert(paid == tier.total, "Changing the order changed the total")
                assert(quote(tier.prices, owned, "set") == 0, "Set should be complete")
                orders += 1
            end
        end
    end
end
assert(orders == 30)
print("Hokus Pokus: 190 + 185 + 69 = 444 stars")
print(`{orders} purchase orders passed across {#tiers} tiers`)
