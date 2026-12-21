SMODS.Joker {
    key = 'earthrise',
    atlas = 'jokers_uncommon',
    pos = { x = 3, y = 0},
    rarity = 2,
    cost = 6,
    blueprint_compat = false,
    attributes = {
        'passive',
        'hands'
    },
    unlocked = false,

    check_for_unlock = function(self, args)
        return args.type == 'win' and G.GAME.round_resets.hands == G.GAME.round_resets.discards
    end
}