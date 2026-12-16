--!strict
-- Check the public counters. This does not start Studio or make purchases.
local record = require("./evidence/build251")
local quote = require("./set-pricing")

local function checkLayouts()
    local seen: { [string]: boolean } = {}
    local pages, labels, buttons = 0, 0, 0
    local languages = { "tr", "en", "es", "pt", "fr", "de", "id" }
    local sizes = { "1919x1079", "374x666", "705x338" }
    for _, row in record.game do
        local key = row.language .. "/" .. row.size
        assert(not seen[key] and row.pages == 76 and row.errors == 0, key)
        seen[key] = true
        pages += row.pages
        labels += row.labels
        buttons += row.buttons
    end
    for _, language in languages do
        for _, size in sizes do
            assert(seen[language .. "/" .. size], "Missing gameplay layout")
        end
    end
    assert(#record.game == #languages * #sizes)
    assert(pages == 1596 and labels == 60793 and buttons == 6510)
    print(`Gameplay: {pages} views in {#languages} languages`)

    local shopSizes = { "1919x1079", "705x338", "401x778", "374x666", "1375x1032", "634x623" }
    pages, labels, buttons = 0, 0, 0
    for _, row in record.shop do
        assert(not seen[row.size] and table.find(shopSizes, row.size), row.size)
        assert(row.locales == #languages and row.pages == 387 and row.errors == 0)
        seen[row.size] = true
        pages += row.pages
        labels += row.labels
        buttons += row.buttons
    end
    assert(#record.shop == #shopSizes)
    assert(pages == 2322 and labels == 66969 and buttons == 20316)
    print(`Shop: {pages} views across {#shopSizes} simulated sizes`)
end

local function checkMatch()
    assert(#record.clients == 2 and record.match.bots == 10 and record.match.sameWinner)
    for _, client in record.clients do
        assert(client.question == 4 and client.pairs == 1 and client.split == 1 and client.final == 4)
        assert(client.reveal == client.question + client.pairs + client.split + client.final)
        assert(client.standings == client.reveal - 1 and client.standings == client.boardUI)
        assert(client.matchedBoards == client.boardUI and client.ceremony == 1 and client.results == 1)
    end
    print("Match: both clients matched nine boards and the winner")
end

local function checkRewards()
    local wheel = record.wheel
    assert(wheel.sectors == 8 and wheel.transitions == wheel.sectors ^ 2)
    assert(wheel.reduced == 32 and wheel.fullMotion + wheel.reduced == wheel.transitions)
    assert(wheel.stale == wheel.transitions)
    local after = record.postMatch
    local magic = { celebration = 190, crown = 185, frame = 180 }
    assert(after.home == 21 and after.setCost == quote(magic, {}, "set"))
    assert(after.finalPiece == quote(magic, { celebration = true, crown = true }, "frame"))
    print(`Rewards: {wheel.transitions} wheel transitions, {after.finalPiece} stars for the last frame`)
end

checkLayouts()
checkMatch()
checkRewards()
