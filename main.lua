---@diagnostic disable: undefined-global

--#region Atlases

SMODS.Atlas {
    key = 'deck_atlas',
    path = 'legdecback.png',
    px = 71,
    py = 95
}

--#endregion

--#region File Loading

local decks_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/decks")
for _, file in ipairs(decks_src) do
    assert(SMODS.load_file("src/decks/" .. file))()
end

--#endregion