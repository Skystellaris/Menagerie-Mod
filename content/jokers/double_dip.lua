SMODS.Joker {
    key = 'double_dip',
    atlas = 'placeholders',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 5,
    config = {
        extra = {
            chips = 20,
            antes = 1
        }
    },
    attributes = {
        'chips',
        'mngy_double_down',
        'food'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, card.ability.extra.chips * (G.GAME.mngy_double_downs or 0) } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                chips = card.ability.extra.chips * G.GAME.mngy_double_downs
            }
        end

        if context.setting_blind and G.mngy_double_down then
            return {
                message = localize{type='variable',key='a_chips',vars={card.ability.extra.chips * G.GAME.mngy_double_downs}},
                colour = G.C.CHIPS
            }
        end
    end,
}