--!strict
export type Piece = "celebration" | "crown" | "frame"
export type Prices = { [string]: number }
export type Owned = { [string]: boolean }

-- Input is one of the game's three-piece sets. Its list prices are
-- multiples of five stars, so a 20% discount leaves a whole number.
local slots: { Piece } = { "celebration", "crown", "frame" }

local function quote(prices: Prices, owned: Owned, choice: Piece | "set"): number
    if choice ~= "set" and owned[choice] then
        return 0
    end

    local total, credit, missing = 0, 0, 0
    for _, piece in slots do
        total += prices[piece]
        if owned[piece] then
            credit += prices[piece]
        else
            missing += 1
        end
    end

    if choice == "set" or missing == 1 then
        return math.max(0, total * 4 / 5 - credit)
    end
    return prices[choice]
end

return quote
