SMODS.Joker {
    key = 'pot_of_gold',
    atlas = 'placeholders',
    pos = { x = 2, y = 0 },
    rarity = 3,
    config = {
        extra = {
            seal_order = {
                'Red',
                'mngy_orange',
                'Gold',
                'mngy_green',
                'Blue',
                'Purple'
            }
        }
    },
    attributes = {
        'seals',
    },

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card.seal and not context.other_card.mngy_pog_marked then
            for i = 1, #card.ability.extra.seal_order do
                if card.ability.extra.seal_order[i] == context.other_card.seal then
                    context.other_card.mngy_pog_marked = true
                    local _c = context.other_card
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            _c.mngy_pog_marked = nil
                            if i == #card.ability.extra.seal_order then
                                _c:set_seal(card.ability.extra.seal_order[1], nil, true)
                            else
                                _c:set_seal(card.ability.extra.seal_order[i + 1], nil, true)
                            end
                            card:juice_up()
                            return true;
                        end
                    }))
                    break
                end
            end
        end

        if context.before and G.GAME.current_round.hands_left == 0 then
            local valid_cards = {}
            for _, v in pairs(G.hand.cards) do
                if not v.seal then
                    table.insert(valid_cards, v)
                end
            end

            if next(valid_cards) then
                local chosen_card = pseudorandom_element(valid_cards)
                chosen_card:set_seal('Gold')

                return {
                    message = localize('k_gold'),
                    colour = G.C.GOLD
                }
            end
        end
    end,
}