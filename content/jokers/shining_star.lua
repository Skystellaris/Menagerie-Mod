SMODS.Joker {
    key = 'shining_star',
    atlas = 'placeholders',
    pos = { x = 2,  y = 0 },
    rarity = 3,
    cost = 8,
    config = {
        extra = {
            xmult = 2,
        }
    },
    attributes = {
        'suit',
        'xmult'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            local unique = true
            for _, v in pairs(context.scoring_hand) do
                if v ~= context.other_card and v:is_suit(context.other_card.base.suit) then
                    unique = false
                    break
                end
            end

            if unique then
                return {
                    xmult = card.ability.extra.xmult
                }
            end
        end
    end
}
