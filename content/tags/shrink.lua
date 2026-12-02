SMODS.Tag {
    key = 'shrink',
    min_ante = 2,
    atlas = 'tag_placeholder',
    pos = { x = 0, y = 0 },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
    end,

    apply = function(self, tag, context)
        if context.type == 'round_start_bonus' then
            tag:yep('1/2', G.C.PURPLE, function()
                SMODS.calculate_effect({ xblindsize = 0.5 }, tag)
                return true
            end)
            tag.triggered = true
            return true
        end
    end
}