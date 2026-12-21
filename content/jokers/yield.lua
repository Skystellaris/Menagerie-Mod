SMODS.Joker {
    key = 'yield',
    atlas = 'yield',
    display_size = { w = 99, h = 98 },
    pixel_size = { w = 99, h = 98 },
    rarity = 1,
    cost = 5,
    attributes = {
        'discard',
        'hands',
        'hand_size',
        'passive',
    },
    unlocked = false,

    check_for_unlock = function(self, args)
        return args.type == 'lose' and (G.GAME.blind.name == 'The Water' or G.GAME.blind.name == 'The Manacle' or G.GAME.blind.name == 'The Needle')
    end
}