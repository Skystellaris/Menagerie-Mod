SMODS.Tag {
    key = 'wild',
    min_ante = 2,
    atlas = 'tag_placeholder',
    pos = { x = 0, y = 0 },
    attributes = {
        'hands',
        'enhancements',
        'modify_card'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
    end,

    apply = function(self, tag, context)
        if context.type == 'mngy_pre_discard' and G.GAME.current_round.discards_used == 0 then
            tag:yep(localize{ key = 'm_wild', set = 'Enhanced', type = 'name_text'}, G.C.ATTENTION, function()
                for _, v in pairs(context.cards) do
                    v:set_ability(G.P_CENTERS.m_wild)
                end
                return true
            end)
            tag.triggered = true
            return true
        end
    end
}