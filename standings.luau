--!strict
-- Standalone illustration of the Geniublox 2.3 final ranking rule.
-- Partial records are enough when no comparison reaches a missing field.
export type Entry = {
    seat: number,
    steps: number,
    points: number,
    correct: number?,
    seconds: number?, -- cumulative response time for correct answers
}

export type Result = { seat: number, place: number }

local function ahead(a: Entry, b: Entry): boolean
    if a == b then return false end
    if a.steps ~= b.steps then return a.steps > b.steps end
    if a.points ~= b.points then return a.points > b.points end

    local ac, bc = a.correct, b.correct
    assert(ac ~= nil and bc ~= nil, "Tie needs correct answer counts")
    if ac ~= bc then return ac > bc end

    local at, bt = a.seconds, b.seconds
    assert(at ~= nil and bt ~= nil, "Tie needs elapsed seconds")
    return at < bt
end

local function standings(entries: { Entry }): { Result }
    local ordered = table.clone(entries)
    table.sort(ordered, function(a, b)
        if ahead(a, b) then return true end
        if ahead(b, a) then return false end
        return a.seat < b.seat
    end)

    -- Display both tied players in a stable order and give them the same rank.
    local board: { Result } = {}
    local place = 0
    for i, entry in ordered do
        if i == 1 or ahead(ordered[i - 1], entry) then place = i end
        board[i] = { seat = entry.seat, place = place }
    end
    return board
end

return standings
