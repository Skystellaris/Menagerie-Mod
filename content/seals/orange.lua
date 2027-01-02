SMODS.Seal {
    key = 'orange',
    atlas = 'enhancements',
    pos = { x = 5, y = 4 },
    badge_colour = HEX('ed8017'),
    config = {
        extra = {
            gain = 10,
        }
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.seal.extra.gain } }
    end,

    calculate = function(self, card, context)
        if context.playing_card_end_of_round and context.cardarea == G.hand then
            local adjacent_cards = {}
            if context.beat_boss then
                adjacent_cards = Menagerie.get_adjacent(card, function(_c) return _c and not _c.edition end)
                if next(adjacent_cards) then
                    local card_to_affect = pseudorandom_element(adjacent_cards, 'mngy_orange_boss')
                    local edition = SMODS.poll_edition({key = 'mngy_orange_boss', guaranteed = true})
                    card_to_affect:set_edition(edition)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            card:juice_up()
                            return true;
                        end
                    }))
                    return {
                        message = localize('k_upgrade_ex'),
                        message_card = card_to_affect
                    }
                end
            else
                adjacent_cards = Menagerie.get_adjacent(card, function(_c) return _c and _c.ability.set ~= 'Enhanced' end)
                if next(adjacent_cards) then
                    local card_to_affect = pseudorandom_element(adjacent_cards, 'mngy_orange')
                    local enhancement = SMODS.poll_object({type = 'Enhanced', append = 'mngy_orange', guaranteed = true})
                    card_to_affect:set_ability(G.P_CENTERS[enhancement], nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            card:juice_up()
                            return true;
                        end
                    }))
                    return {
                        message = localize('k_mngy_enhanced_ex'),
                        message_card = card_to_affect
                    }
                end
            end
        end
    end,
}