SMODS.Back {
    key = 'advent',
    atlas = 'decks',
    pos = { x = 7, y = 1 },

    loc_vars = function(self, info_queue, card)
        if G.STAGE == G.STAGES.RUN and G.GAME.round_resets.ante <= 8 then

            return { key = self.key .. '_' .. G.GAME.round_resets.ante }
        end
    end,

    calculate = function(self, back, context)
        if context.end_of_round and context.main_eval and context.beat_boss and G.GAME.round_resets.ante <= 8 then
            local extra = {}
            if G.GAME.round_resets.ante == 1 then
                SMODS.create_tag()
            elseif G.GAME.round_resets.ante == 2 then
                for i = 1, 3 do
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.add_card({ key = 'c_mngy_falling_star', edition = 'e_negative' })
                            return true;
                        end
                    }))
                end
            elseif G.GAME.round_resets.ante == 3 then
                G.GAME.round_resets.discards = G.GAME.round_resets.discards + 1
                extra = {
                    message = localize('k_mngy_plus_discard'),
                    colour = G.C.RED
                }
            elseif G.GAME.round_resets.ante == 4 then
                SMODS.create_tag({key = 'tag_ethereal'})
            elseif G.GAME.round_resets.ante == 5 then
                G.hand:change_size(1)
                extra = {
                    message = localize { type = 'variable', key = 'a_handsize', vars = { 1 } },
                }
            elseif G.GAME.round_resets.ante == 6 then
                local juice_card = G.deck.cards[1] or G.deck
                update_hand_text({sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3}, {handname=localize('k_all_hands'),chips = '...', mult = '...', level=''})
                G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
                    play_sound('tarot1')
                    juice_card:juice_up(0.8, 0.5)
                    G.TAROT_INTERRUPT_PULSE = true
                    return true end }))
                update_hand_text({delay = 0}, {mult = '+', StatusText = true})
                G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.9, func = function()
                    play_sound('tarot1')
                    juice_card:juice_up(0.8, 0.5)
                    return true end }))
                update_hand_text({delay = 0}, {chips = '+', StatusText = true})
                G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.9, func = function()
                    play_sound('tarot1')
                    juice_card:juice_up(0.8, 0.5)
                    G.TAROT_INTERRUPT_PULSE = nil
                    return true end }))
                update_hand_text({sound = 'button', volume = 0.7, pitch = 0.9, delay = 0}, {level='+1'})
                delay(1.3)
                for k, v in pairs(G.GAME.hands) do
                    level_up_hand(juice_card, k, true)
                end
                update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
            elseif G.GAME.round_resets.ante == 7 then
                local _v = SMODS.add_card({ set = 'Voucher' })
                _v.cost = 0
                G.FUNCS.use_card({ config = { ref_table = _v } })
            elseif G.GAME.round_resets.ante == 8 then
                local valid_jokers = SMODS.Edition:get_edition_cards(G.jokers, true)
                if next(valid_jokers) then
                    local _c = pseudorandom_element(valid_jokers)
                    _c:set_edition('e_negative')
                end
            end
            return {
                message = localize { type = 'variable', key = 'a_mngy_advent_day', vars = { G.GAME.round_resets.ante } },
                extra = extra
            }
        end
    end,
}