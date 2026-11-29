SMODS.Joker {
    key = 'acedo',
    atlas = 'placeholders',
    pos = { x = 3,  y = 0 },
    -- soul_pos = { x = 0, y = 0 },
    rarity = 4,
    cost = 20,
    unlocked = false,
    unlock_condition = {
        type = '',
        extra = '',
        hidden = true
    },
    attributes = {
        'rank',
        'ace',
        'passive'
    },

    calculate = function(self, card, context)
        if context.individual and context.cardarea ~= G.play and not context.end_of_round and context.other_card:get_id() == 14 and not context.other_card.mngy_acedo_trigger then
            local _c = context.other_card
            local passed_context = context
            local old_area = context.cardarea
            passed_context.cardarea = G.play
            _c.mngy_acedo_trigger = true
            SMODS.score_card(_c, passed_context)
            passed_context.cardarea = old_area
            G.E_MANAGER:add_event(Event({
                func = function()
                    _c.mngy_acedo_trigger = false
                    return true;
                end
            }))
        end
    end
}
