SMODS.Voucher {
    key = 'rabbits_foot',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    config = {
        extra = {
            mod_prob = 0.5
        }
    },
    attributes = {
        'mod_probability'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mod_prob } }
    end,

    calculate = function(self, card, context)
        if context.mod_probability then
            return {
                numerator = context.numerator + card.ability.extra.mod_prob
            }
        end
    end,
}
