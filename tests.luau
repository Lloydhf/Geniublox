-- The practice rows are anonymous. Every tie below is a synthetic edge case.
local standings = require("./standings")
local evidence = require("./evidence/build23")
local passed, failed = 0, 0

local function test(name, run)
    local ok, err = pcall(run)
    if ok then
        passed += 1
        print("PASS", name)
    else
        failed += 1
        print("FAIL", name, err)
    end
end

local function finishOrder(entries)
    local values = {}
    for i, row in standings(entries) do
        values[i] = string.format("%d:%d", row.seat, row.place)
    end
    return table.concat(values, " ")
end

test("the practice winner is three steps ahead despite having fewer points", function()
    assert(finishOrder(evidence.practice) == "2:1 1:2 3:3")
    assert(evidence.practice[1].seat == 1 and evidence.practice[1].place == nil, "input changed")
end)

test("on the same step, points take priority over correct answers", function()
    assert(finishOrder({
        { seat = 1, steps = 7, points = 200, correct = 4 },
        { seat = 2, steps = 7, points = 201, correct = 3 },
    }) == "2:1 1:2")
end)

test("correct answers break an equal points total before response time", function()
    assert(finishOrder({
        { seat = 1, steps = 7, points = 200, correct = 4, seconds = 12 },
        { seat = 2, steps = 7, points = 200, correct = 5, seconds = 18 },
    }) == "2:1 1:2")
end)

test("less total time on correct answers wins the last competitive tiebreak", function()
    assert(finishOrder({
        { seat = 1, steps = 7, points = 200, correct = 4, seconds = 12 },
        { seat = 2, steps = 7, points = 200, correct = 4, seconds = 11.9 },
    }) == "2:1 1:2")
end)

test("seat fixes display order but preserves a shared first place and a third", function()
    assert(finishOrder({
        { seat = 3, steps = 6, points = 220 },
        { seat = 2, steps = 7, points = 200, correct = 4, seconds = 12 },
        { seat = 1, steps = 7, points = 200, correct = 4, seconds = 12 },
    }) == "1:1 2:1 3:3")
end)

test("twelve tied players can share the podium", function()
    local players = {}
    for i = 12, 1, -1 do
        table.insert(players, { seat = i, steps = 8, points = 200, correct = 4, seconds = 12 })
    end
    local board = standings(players)
    assert(#board == 12)
    for i, row in board do
        assert(row.seat == i and row.place == 1)
    end
end)

test("an incomplete record cannot silently decide a tie", function()
    local ok, err = pcall(standings, {
        { seat = 1, steps = 7, points = 200 },
        { seat = 2, steps = 7, points = 200 },
    })
    assert(not ok and string.find(tostring(err), "correct"))
end)

test("a missing response time is distinct from a recorded zero", function()
    local ok, err = pcall(standings, {
        { seat = 1, steps = 7, points = 200, correct = 0, seconds = 0 },
        { seat = 2, steps = 7, points = 200, correct = 0 },
    })
    assert(not ok and string.find(tostring(err), "seconds"))
end)

print(string.format("%d passed, %d failed", passed, failed))
assert(failed == 0, "One or more standings checks failed")
