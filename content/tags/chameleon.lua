SMODS.Tag {
    key = 'chameleon',
    min_ante = 2,
    atlas = 'tag_placeholder',
    pos = { x = 0, y = 0 },
    attributes = {
        'generation',
        'joker'
    },

    loc_vars = function(self, info_queue, tag)
        info_queue[#info_queue + 1] = G.P_CENTERS.j_mngy_chameleon
    end,

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            tag:yep('+', G.C.PURPLE, function()
                if G.jokers and #G.jokers.cards < G.jokers.config.card_limit then
                    SMODS.add_card {
                        key = 'j_mngy_chameleon'
                    }
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        end
    end
}