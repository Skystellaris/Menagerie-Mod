SMODS.Joker:take_ownership('brainstorm', {
        calculate = function(self, card, context)
            if context.modify_final_cashout and card.ability.mngy_inspired then
                card.ability.mngy_inspired = nil
                G.E_MANAGER:add_event(Event({
                    func = function()
                        card:set_ability(G.P_CENTERS.j_mngy_inspiration)
                        return true;
                    end
                }))
                return {
                    message = localize('k_mngy_crash')
                }
            end
        end
    },
    true)

SMODS.Edition:take_ownership('foil', {

        loc_vars = function(self, info_queue, card)
            local chips = card.edition.chips
            local fashionistas = SMODS.find_card('j_mngy_fashionista')
            if next(fashionistas) then
                chips = chips + 50 * #fashionistas
            end
            return { vars = { chips } }
        end,

        calculate = function(self, card, context)
            if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
                local chips = card.edition.chips
                local fashionistas = SMODS.find_card('j_mngy_fashionista')
                if next(fashionistas) then
                    chips = chips + 50 * #fashionistas
                end
                return {
                    chips = chips
                }
            end
        end
    },
    true)

SMODS.Consumable:take_ownership('wheel_of_fortune', {

    use = function(self, card, area, copier)
        if SMODS.pseudorandom_probability(card, 'wheel_of_fortune', 1, card.ability.extra) then
            local jackpot = G.GAME.used_vouchers['v_mngy_jackpot']

            local editionless_jokers = SMODS.Edition:get_edition_cards(G.jokers, true)
            if jackpot then
                local editioned_jokers = SMODS.Edition:get_edition_cards(G.jokers)
                for _, v in pairs(editioned_jokers) do
                    if v.edition.holo --[[ or v.edition.foil or v.edition.mngy_ghost ]] then
                        table.insert(editionless_jokers, v)
                    end
                end
            end
            local eligible_card = pseudorandom_element(editionless_jokers, 'wheel_of_fortune')
            if jackpot and eligible_card.edition then
                if eligible_card.edition.holo then
                    eligible_card:set_edition('e_polychrome', true)
                --[[ elseif eligible_card.edition.foil then
                    eligible_card:set_edition('e_mngy_limited', true)
                elseif eligible_card.edition.mngy_ghost then
                    eligible_card:set_edition('e_negative', true) ]]
                end
            else
                local edition = SMODS.poll_edition { key = "wheel_of_fortune", guaranteed = true, no_negative = not jackpot }
                eligible_card:set_edition(edition, true)
            end
            check_for_unlock({ type = 'have_edition' })
        else
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    attention_text({
                        text = localize('k_nope_ex'),
                        scale = 1.3,
                        hold = 1.4,
                        major = card,
                        backdrop_colour = G.C.SECONDARY_SET.Tarot,
                        align = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and
                            'tm' or 'cm',
                        offset = { x = 0, y = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.SMODS_BOOSTER_OPENED) and -0.2 or 0 },
                        silent = true
                    })
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.06 * G.SETTINGS.GAMESPEED,
                        blockable = false,
                        blocking = false,
                        func = function()
                            play_sound('tarot2', 0.76, 0.4)
                            return true
                        end
                    }))
                    play_sound('tarot2', 1, 0.4)
                    card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end
    end,

    can_use = function(self, card)
        local jackpot = G.GAME.used_vouchers['v_mngy_jackpot']
        local valid_cards = SMODS.Edition:get_edition_cards(G.jokers, true)
        if jackpot then
            local editioned_jokers = SMODS.Edition:get_edition_cards(G.jokers)
            for _, v in pairs(editioned_jokers) do
                if v.edition.holo --[[ or v.edition.foil or v.edition.mngy_ghost ]] then
                    table.insert(valid_cards, v)
                end
            end
        end
        return next(valid_cards)
    end
},
true)
