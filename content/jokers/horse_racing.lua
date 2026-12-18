SMODS.Joker {
    key = 'horse_racing',
    atlas = 'placeholders',
    pos = { x = 2,  y = 0 },
    rarity = 3,
    cost = 8,
    attributes = {
        'xmult',
    },

    calculate = function(self, card, context)
        if context.joker_main then
            local amount = pseudorandom('horse_race', 1, 4)
            return {
                Xmult_mod = amount,
                message = localize { key = 'a_xmult', type = 'variable', vars = {amount} },
                sound = 'mngy_horse'
            }
        end
    end
}
