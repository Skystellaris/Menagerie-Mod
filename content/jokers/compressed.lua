SMODS.Joker {
    key = 'compressed',
    atlas = 'placeholders',
    pos = { x = 0, y = 0},
    rarity = 1,
    cost = 8,
    eternal_compat = false,
    config = {
        extra = {
            xmult = 8,
            scalar = 2
        }
    },
    attributes = {
        'xmult',
        'scaling',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult
            }
        end

        if context.end_of_round and context.main_eval and card.ability.extra.xmult > 1 and not context.blueprint then
            -- Hooray for hardcoded values!!
            if card.ability.extra.xmult >= 8 then
                card.ability.extra.xmult = 4
            elseif card.ability.extra.xmult >= 4 then
                card.ability.extra.xmult = 2
            elseif card.ability.extra.xmult >= 2 then
                card.ability.extra.xmult = 1.5
            elseif card.ability.extra.xmult >= 1.5 then
                card.ability.extra.xmult = 1.25
            elseif card.ability.extra.xmult >= 1.25 then
                card.ability.extra.xmult = 1
            else
                card.ability.extra.xmult = 1
            end
            return {
                message = localize{ key = 'a_xmult', type = 'variable', vars = {card.ability.extra.xmult} }
            }
        end
    end,
}