SMODS.Voucher {
    key = 'freebie',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    attributes = {
        'rank'
    },

    calculate = function(self, card, context)
        if context.hand_drawn and context.first_hand_drawn and #G.deck.cards > 0 then
            local ranks_in_hand = {}
            for _, v in pairs(G.hand.cards) do
                if not SMODS.has_no_rank(v) then
                    table.insert(ranks_in_hand, v.base.id)
                end
            end

            if next(ranks_in_hand) then
                local deck_cards_with_rank = {}
                local i = 1
                while not next(deck_cards_with_rank) do
                    local chosen_rank = pseudorandom_element(ranks_in_hand, 'mngy_freebie_rank'..i)
                    for _, v in pairs(G.deck.cards) do
                        if v.base.id == chosen_rank then
                            table.insert(deck_cards_with_rank, v)
                        end
                    end
                    if next(deck_cards_with_rank) then
                        local freebie_card = pseudorandom_element(deck_cards_with_rank, 'mngy_freebie_card_draw')
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                draw_card(G.deck, G.hand, nil, nil, true, freebie_card)
                                return true;
                            end
                        }))
                        SMODS.calculate_context({mngy_freebie_drawn = true, card = freebie_card})
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                save_run() -- I'm not sure this even works for some reason
                                return true;
                            end
                        }))
                        break
                    else
                        local new_table = {}
                        for _, v in pairs(ranks_in_hand) do
                            if v ~= chosen_rank then table.insert(new_table, v) end
                        end
                        ranks_in_hand = new_table
                        if next(ranks_in_hand) then
                            i = i + 1
                        else
                            break
                        end
                    end
                end
            end
        end
    end,
}