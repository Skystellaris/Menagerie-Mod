SMODS.Joker {
    key = 'curiosity',
    atlas = 'placeholders',
    pos = { x = 2   , y = 0},
    rarity = 3,
    cost = 6,
    config = {
        extra = {
            retriggers = 1
        }
    },
    attributes = {
        'enhancement',
        'passive'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_stone
        return { vars = { card.ability.extra.retriggers } }
    end,

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_stone') then
            return {
                repetitions = card.ability.extra.retriggers
            }
        end

        if context.modify_weights and context.args and context.args.append == 'mngy_stone_options' then
            context.pool['destroy'].weight = 1
            context.pool['fossil'].weight = 3
            context.pool['fossil_edition'].weight = 4
            context.pool['joker'].weight = 2
        end
    end,
}