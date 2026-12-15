-- Verify the internal consistency of the public record without starting Roblox.
local evidence = require("./evidence/build23")
local standings = require("./standings")
local languages = { "en", "tr", "es", "pt", "fr", "de", "id" }
local sizes = { "1279x720", "401x778", "705x338" }
local seen = {}
local pages, labels, buttons, ceremonies = 0, 0, 0, 0

for _, row in evidence.layouts do
    local key = row.language .. "/" .. row.size
    assert(not seen[key], "Duplicate layout " .. key)
    seen[key] = true
    assert(row.errors == 0 and row.pages == 76, "Review layout " .. key)
    pages += row.pages
    labels += row.labels
    buttons += row.buttons
    ceremonies += row.ceremonies
end
for _, language in languages do
    for _, size in sizes do
        assert(seen[language .. "/" .. size], "Missing " .. language .. "/" .. size)
    end
end
assert(#evidence.layouts == #languages * #sizes)
assert(pages == 1596 and labels == 60737 and buttons == 6468 and ceremonies == 63)
print(string.format("%d UI states, %d text labels, %d active buttons, %d podium checks", pages, labels, buttons, ceremonies))

local expected = {
    Quick = { bots = 10, questions = 4, finals = 5, boards = 10 },
    Full = { bots = 0, questions = 16, finals = 6, boards = 23 },
}
local checked = {}
for _, room in evidence.rooms do
    local match = expected[room.mode]
    assert(match and not checked[room.mode], "Unexpected room " .. room.mode)
    checked[room.mode] = true
    assert(#room.clients == 2 and room.bots == match.bots and room.winnerAgreed, room.mode)
    for _, view in room.clients do
        assert(view.question == match.questions and view.final == match.finals)
        assert(view.pairs == 1 and view.split == 1)
        assert(view.reveal == view.question + view.final + view.pairs + view.split)
        -- The last reveal goes directly to the podium, skipping the intermediate board.
        assert(view.standings == view.reveal - 1 and view.boardUI == view.standings)
        assert(view.matchedBoards == view.boardUI and view.matchedBoards == match.boards)
        assert(view.ceremony == 1 and view.results == 1)
    end
    print(string.format("%s: %d matching boards, one podium and one results screen per client", room.mode, match.boards))
end
assert(checked.Quick and checked.Full)

local board = standings(evidence.practice)
assert(#board == 3 and board[1].seat == 2 and board[2].seat == 1 and board[3].seat == 3)
for _, row in board do
    local player = evidence.practice[row.seat]
    assert(player.seat == row.seat)
    print(string.format("Place %d: %s, %d steps, %d points", row.place, string.char(64 + row.seat), player.steps, player.points))
end
