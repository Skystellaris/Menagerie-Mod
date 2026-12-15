SMODS.Tag {
    key = 'magic_trick',
    min_ante = 1,
    atlas = 'tags',
    pos = { x = 5, y = 1 },
    attributes = {
        'joker'
    },

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            if G.jokers and #G.jokers.cards > 0 then
                local lock = tag.ID
                G.CONTROLLER.locks[lock] = true
                local card_to_change = pseudorandom_element(G.jokers.cards, 'mngy_magic_trick')
                local new_key = SMODS.poll_object({ type = 'Joker', allow_legendaries = true })
                tag:yep('+', G.C.DARK_EDITION, function()
                    card_to_change:juice_up()
                    card_to_change:set_ability(G.P_CENTERS[new_key])
                    G.CONTROLLER.locks[lock] = nil
                    return true
                end)
                tag.triggered = true
            else
                tag:nope()
            end
            return true
        end
    end
}