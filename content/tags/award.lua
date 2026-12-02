SMODS.Tag {
    key = 'award',
    min_ante = 2,
    atlas = 'tag_placeholder',
    pos = { x = 0, y = 0 },

    loc_vars = function(self, info_queue, tag)
        info_queue[#info_queue + 1] = {set = 'Other', key = 'mngy_empty'}
    end,

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            tag:yep('+', G.C.DARK_EDITION, function()
                if G.jokers and #G.jokers.cards > 0 then
                    local valid_jokers = {}
                    for _, v in pairs(G.jokers.cards) do
                        if not v.edition then
                            table.insert(valid_jokers, v)
                        end
                    end
                    if next(valid_jokers) then
                        local edition = SMODS.poll_edition({ key = 'mngy_award_edi', guaranteed = true })
                        local chosen_card = pseudorandom_element(valid_jokers, 'mngy_award_card')
                        chosen_card:set_edition(edition, true)
                    end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        end
    end
}