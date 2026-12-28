SMODS.Joker {
    key = 'comedy_gold',
    atlas = 'placeholders',
    pos = { x = 2, y = 0},
    rarity = 3,
    cost = 9,
    config = {
        extra = {
            prob = 1,
            odds = 3,
            multiplier = 3
        }
    },
    attributes = {
        'enhancement',
        'economy',
        'chance'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_gold
        info_queue[#info_queue+1] = G.P_SEALS.Gold

        local num, den = SMODS.get_probability_vars(card, card.ability.extra.prob, card.ability.extra.odds)
        return { vars = { card.ability.extra.multiplier, num, den } }
    end,
}