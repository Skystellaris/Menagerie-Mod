SMODS.Joker {
    key = 'birthday_clown',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 6,
    attributes = {
        'enhancement',
        'passive',
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_mngy_confetti
    end,

    calculate = function(self, card, context)
        if context.scaling_card and context.card.config.center_key == 'm_mngy_confetti' then
            context.scalar = context.scalar * 2
        end
    end,
}
