SMODS.Joker {
    key = 'seismograph',
    atlas = 'placeholders',
    pos = { x = 1,  y = 0 },
    rarity = 3,
    cost = 7,
    attributes = {
        'enhancement',
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_stone
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round and SMODS.has_enhancement(context.other_card, 'm_stone') and not context.other_card.mngy_seismo_trigger then
            local _c = context.other_card
            local passed_context = context
            local old_area = context.cardarea
            passed_context.cardarea = G.play
            _c.mngy_seismo_trigger = true
            SMODS.score_card(_c, passed_context)
            passed_context.cardarea = old_area
            G.E_MANAGER:add_event(Event({
                func = function()
                    _c.mngy_seismo_trigger = false
                    return true;
                end
            }))
        end
    end
}
