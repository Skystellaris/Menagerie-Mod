Menagerie.mod.optional_features = function()
    return {
        retrigger_joker = true,
        quantum_enhancements = true,
        object_weights = true,
        cardareas = { deck = true }
    }
end

function Menagerie.reset_seeds_ranks(card)
    for k, v in pairs(SMODS.Ranks) do
        card.ability.extra.ranks[k] = v.key
    end
end

function Menagerie.wanted_choose_card(card)
    local chosen_card = pseudorandom_element(G.playing_cards, pseudoseed('wanted' .. G.GAME.round_resets.ante))
    card.ability.extra.id = chosen_card:get_id()
    card.ability.extra.rank = SMODS.Ranks[chosen_card.base.value].key
    card.ability.extra.suit = chosen_card.base.suit
end

function Menagerie.get_adjacent(card, func)
    local adjacent = {}
    for i = 1, #card.area.cards do
        if card.area.cards[i] == card then
            if card.area.cards[i - 1] and (not func or func(card.area.cards[i - 1])) then
                table.insert(adjacent, card.area.cards[i - 1])
            end
            if card.area.cards[i + 1] and (not func or func(card.area.cards[i - 1])) then
                table.insert(adjacent, card.area.cards[i + 1])
            end
            break
        end
    end
    return adjacent
end

function Menagerie.deck_has_shields()
    if G.playing_cards then
        for _, v in pairs(G.playing_cards) do
            if v.base.suit == 'mngy_Shields' then
                return true
            end
        end
    end
    return false
end

function Menagerie.hodgepodge_get_guaranteed_sticker(card)
    local valid_stickers = {}
    local center = card.config.center
    for k, v in pairs(SMODS.Stickers) do
        if v.key ~= 'pinned' and
            (center[v.key..'_compat'] or -- explicit marker
            (
                center[v.key..'_compat'] == nil and
                ((v.default_compat and not v.compat_exceptions[center.key]) or -- default yes with no exception
                (not v.default_compat and v.compat_exceptions[center.key]))
            )) -- default no with exception
        then
            table.insert(valid_stickers, v.key)
        end
    end
    return pseudorandom_element(valid_stickers)
end

Menagerie.mod.calculate = function(self, context)
    if G.STATE == G.STATES.HAND_PLAYED and context.pseudorandom_result and not context.result then
        G.GAME.mngy_prob_fails_this_hand = G.GAME.mngy_prob_fails_this_hand + 1
        check_for_unlock({ type = 'mngy_hand_failed_prob', amt = G.GAME.mngy_prob_fails_this_hand })
    end

    if context.individual and context.cardarea == G.play and context.other_card.lucky_trigger and not G.GAME.pool_flags.mngy_lucky_hit_flag then
        G.GAME.pool_flags.mngy_lucky_hit_flag = true
    end

    if context.individual and context.cardarea == 'unscored' and not context.other_card.repetition_trigger then
        G.GAME.mngy_unscored_this_run = G.GAME.mngy_unscored_this_run + 1
    end

    if context.individual and context.other_card.repetition_trigger then
        check_for_unlock({type = 'mngy_retriggers', retriggers = context.other_card.repetition_trigger, card = context.other_card})
    end

    if context.setting_blind then
        if next(SMODS.find_card('j_mngy_yield')) then
            G.GAME.mngy_yield_this_round = true
        end

        if G.mngy_double_down then
            return {
                x_blind_size = 2
            }
        end
    end

    if context.starting_shop and G.GAME.mngy_yield_this_round then
        G.GAME.mngy_yield_this_round = nil
    end

    if context.before then
        G.GAME.mngy_hands_this_ante[context.scoring_name] = true
        if not SMODS.PokerHands[context.scoring_name].visible then
            G.GAME.pool_flags.mngy_secret_hand_played = true
        end

        for i = 1, #G.GAME.tags do
            G.GAME.tags[i]:apply_to_run({ type = 'mngy_before', cards = context.full_hand })
        end
    end

    if context.pseudorandom_result and context.identifier == 'wheel_of_fortune' and context.numerator == 0 then
        check_for_unlock({ type = 'mngy_nope' })
    end

    if context.remove_playing_cards then
        G.GAME.mngy_cards_destroyed = G.GAME.mngy_cards_destroyed + #context.removed

        local jack_tally = 0
        for _, v in pairs(context.removed) do
            if v:get_id() == 11 then
                jack_tally = jack_tally + 1
            end
        end

        if jack_tally >= 4 then
            check_for_unlock({ type = 'mngy_jacks' })
        end

        check_for_unlock({ type = 'mngy_cards_destroyed', amt = G.GAME.mngy_cards_destroyed })
    end

    if context.joker_type_destroyed then
        G.GAME.mngy_cards_destroyed = G.GAME.mngy_cards_destroyed + 1
        check_for_unlock({ type = 'mngy_cards_destroyed', amt = G.GAME.mngy_cards_destroyed })
        if context.card:has_attribute('food') then
            G.GAME.mngy_food_jokers_consumed = G.GAME.mngy_food_jokers_consumed + 1
            check_for_unlock({ type = 'mngy_food_consumed', amt = G.GAME.mngy_food_jokers_consumed })
        end
    end

    if context.selling_card then
        if context.card.ability.set == 'Joker' then
            G.GAME.mngy_jokers_sold = G.GAME.mngy_jokers_sold + 1
            check_for_unlock({ type = 'mngy_jokers_sold', amt = G.GAME.mngy_jokers_sold })
        end
        if context.card.config.center_key == 'j_egg' and context.card.sell_cost >= 50 then
            check_for_unlock({ type = 'mngy_expensive' })
        end
    end

    if context.money_altered and context.amount > 0 and G.GAME.dollars > 10 then
        G.GAME.mngy_failed_loan_shark = true
    end

    if context.repetition and context.other_card then
        for i, v in ipairs(context.other_card.area.cards) do
            if v == context.other_card then
                if not SMODS.has_enhancement(context.other_card, 'm_mngy_doodle') then
                    local reps_triggers = {}
                    if context.other_card.area.cards[i - 1] and SMODS.has_enhancement(context.other_card.area.cards[i - 1], 'm_mngy_doodle') then
                        local doodle = context.other_card.area.cards[i - 1]
                        if SMODS.pseudorandom_probability(doodle, 'mngy_doodle', doodle.ability.extra.prob, doodle.ability.extra.odds) then
                            reps_triggers[#reps_triggers+1] = {repetitions = doodle.ability.extra.retriggers, message_card = doodle}
                        end
                    end
                    if context.other_card.area.cards[i + 1] and SMODS.has_enhancement(context.other_card.area.cards[i + 1], 'm_mngy_doodle') then
                        local doodle = context.other_card.area.cards[i + 1]
                        if SMODS.pseudorandom_probability(doodle, 'mngy_doodle', doodle.ability.extra.prob, doodle.ability.extra.odds) then
                            reps_triggers[#reps_triggers+1] = {repetitions = doodle.ability.extra.retriggers, message_card = doodle}
                        end
                    end
                    if #reps_triggers > 0 then
                        return SMODS.merge_effects(reps_triggers)
                    end
                end
                break
            end
        end
    end

    if context.ante_change and context.ante_end then
        G.GAME.mngy_hands_last_ante = copy_table(G.GAME.mngy_hands_this_ante)
        G.GAME.mngy_hands_this_ante = {}

        if G.GAME.mngy_postcard_sold_this_ante then
            G.GAME.mngy_postcard_sold_this_ante = nil
            G.GAME.mngy_postcard_primed = true
        end
    end

    if context.create_shop_card then
        if G.GAME.mngy_postcard_primed then
            G.GAME.mngy_postcard_primed = nil
            return {
                shop_create_flags = {
                    key = 'j_mngy_postcard'
                }
            }
        end
    end

    if context.pre_discard then
        for i = 1, #G.GAME.tags do
            G.GAME.tags[i]:apply_to_run({ type = 'mngy_pre_discard', cards = context.full_hand })
        end
    end

    if context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_stone') then
        for i = 1, #G.GAME.tags do
            G.GAME.tags[i]:apply_to_run({ type = 'mngy_stone_trigger', card = context.other_card })
        end
    end

    if context.ante_change and context.ante_end then
        for i = 1, #G.GAME.tags do
            G.GAME.tags[i]:apply_to_run({ type = 'mngy_new_ante_apply' })
        end
        G.GAME.mngy_double_downs_this_ante = 0
    end

    if context.after then
        G.GAME.mngy_prob_fails_this_hand = 0
        if SMODS.last_hand_oneshot then
            check_for_unlock({ type = 'mngy_caught_fire' })
        end

        for _, v in pairs(G.jokers.cards) do
            if v.ability.mngy_frozen_debuff and v.debuff then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        v:set_debuff()
                        return true;
                    end
                }))
                SMODS.calculate_effect({ message = localize('k_active_ex')}, v)
            end
        end
    end

    if context.hand_drawn then
        G.E_MANAGER:add_event(Event({
            func = function()
                check_for_unlock({ type = 'mngy_hand_drawn' })
                return true;
            end
        }))
    end

    if context.skip_blind then
        check_for_unlock({ type = 'mngy_skip' })
    end

    if context.using_consumeable and context.consumeable:get_key() == 'c_ectoplasm' then
        G.GAME.mngy_ectos_used = G.GAME.mngy_ectos_used + 1
    end

    if context.end_of_round and context.main_eval then
        for _, v in pairs(G.jokers.cards) do
            if v.ability.mngy_frozen_debuff then
                v.ability.mngy_frozen_debuff = nil
                if v.debuff then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            v:set_debuff()
                            return true;
                        end
                    }))
                end
            end
        end
    end
end

Menagerie.mod.menu_cards = function()
    if Menagerie.mod.config.menu and G.P_CENTERS['j_mngy_jollibee'] then
        return {
            { key = 'j_mngy_jollibee' }
        }
    end
end

Menagerie.mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = { align = "m", r = 0.1, padding = 0.1, colour = G.C.BLACK, minw = 8, minh = 6 },
        nodes = {
            { n = G.UIT.R, config = { align = "cl", padding = 0, minh = 0.1 }, nodes = {} },

            -- Custom Menu Toggle
            {
                n = G.UIT.R,
                config = { align = "cl", padding = 0 },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cl", padding = 0.05 },
                        nodes = {
                            create_toggle { col = true, label = "", scale = 1, w = 0, shadow = true, ref_table = Menagerie.mod.config, ref_value = "menu" },
                        }
                    },
                    {
                        n = G.UIT.C,
                        config = { align = "c", padding = 0 },
                        nodes = {
                            { n = G.UIT.T, config = { text = localize('b_mngy_custom_menu'), scale = 0.45, colour = G.C.UI.TEXT_LIGHT } },
                        }
                    },
                }
            },

            -- Negative Score Toggle
            {
                n = G.UIT.R,
                config = { align = "cl", padding = 0 },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cl", padding = 0.05 },
                        nodes = {
                            create_toggle { col = true, label = "", scale = 1, w = 0, shadow = true, ref_table = Menagerie.mod.config, ref_value = "disable_negative_score" },
                        }
                    },
                    {
                        n = G.UIT.C,
                        config = { align = "c", padding = 0 },
                        nodes = {
                            { n = G.UIT.T, config = { text = localize('b_mngy_disable_negative_score'), scale = 0.45, colour = G.C.UI.TEXT_LIGHT } },
                        }
                    },
                }
            },

        }
    }
end

function Menagerie.are_cards_colliding(card1_T, card2_T)
    return card1_T.x < card2_T.x + card2_T.w and
           card2_T.x < card1_T.x + card1_T.w and
           card1_T.y < card2_T.y + card2_T.h and
           card2_T.y < card1_T.y + card1_T.h
end

function Menagerie.get_random_card_modifier(card, can_replace)
    local key
    if can_replace or not card.edition and card.ability.set ~= 'Enhanced' and not card.seal then
        key = SMODS.poll_object({types = {(can_replace or not card.edition) and 'Edition', (can_replace or card.ability.set) ~= 'Enhanced' and 'Enhanced', (can_replace or not card.seal) and 'Seal'}, guaranteed = true})
    end
    return key
end

-- Useable Joker stuff, taken from Hot Potato
G.FUNCS.can_use_joker = function(e)
    local center = e.config.ref_table.config.center
    if
        center.can_use and center:can_use(e.config.ref_table) and not (G.CONTROLLER.locked or (G.play and #G.play.cards > 0) or (G.GAME.STOP_USE and G.GAME.STOP_USE > 0))
    then
        e.config.colour = center.use_colour or G.C.GREEN
        e.config.button = "use_joker"
    else
        e.config.colour = G.C.UI.BACKGROUND_INACTIVE
        e.config.button = nil
    end
end
G.FUNCS.use_joker = function(e)
    local int = G.TAROT_INTERRUPT
    G.TAROT_INTERRUPT = true
    local center = e.config.ref_table.config.center
    if center.use then
        center:use(e.config.ref_table)
    end
    G.TAROT_INTERRUPT = int
end

local G_UIDEF_use_and_sell_buttons_ref = G.UIDEF.use_and_sell_buttons
function G.UIDEF.use_and_sell_buttons(card)
    local abc = G_UIDEF_use_and_sell_buttons_ref(card)
    if (card.area == G.jokers and G.jokers and card.config.center.use) and not card.debuff then
        local sell = {
            n = G.UIT.C,
            config = { align = "cr" },
            nodes = {
                {
                    n = G.UIT.C,
                    config = { ref_table = card, align = "cr", padding = 0.1, r = 0.08, minw = 1.25, hover = true, shadow = true, colour = G.C.UI.BACKGROUND_INACTIVE, one_press = true, button = 'sell_card', func = 'can_sell_card', handy_insta_action = 'sell' },
                    nodes = {
                        { n = G.UIT.B, config = { w = 0.1, h = 0.6 } },
                        {
                            n = G.UIT.C,
                            config = { align = "tm" },
                            nodes = {
                                {
                                    n = G.UIT.R,
                                    config = { align = "cm", maxw = 1.25 },
                                    nodes = {
                                        { n = G.UIT.T, config = { text = localize('b_sell'), colour = G.C.UI.TEXT_LIGHT, scale = 0.4, shadow = true } }
                                    }
                                },
                                {
                                    n = G.UIT.R,
                                    config = { align = "cm" },
                                    nodes = {
                                        { n = G.UIT.T, config = { text = localize('$'), colour = G.C.WHITE, scale = 0.4, shadow = true } },
                                        { n = G.UIT.T, config = { ref_table = card, ref_value = 'sell_cost_label', colour = G.C.WHITE, scale = 0.55, shadow = true } }
                                    }
                                }
                            }
                        }
                    }
                },
            }
        }
        local use = {
            n = G.UIT.C,
            config = { align = "cr" },
            nodes = {
                {
                    n = G.UIT.C,
                    config = { ref_table = card, align = "cm", padding = 0.1, r = 0.08, minw = 1.25, hover = true, shadow = true, colour = G.C.UI.BACKGROUND_INACTIVE, button = 'use_joker', func = 'can_use_joker', handy_insta_action = 'use' },
                    nodes = {
                        { n = G.UIT.B, config = { w = 0.1, h = 0.3 } },
                        {
                            n = G.UIT.C,
                            config = { align = "tm" },
                            nodes = {
                                {
                                    n = G.UIT.R,
                                    config = { align = "cm", maxw = 1.25 },
                                    nodes = {
                                        { n = G.UIT.T, config = { text = localize(card.config.center.use_key or "b_use"), colour = G.C.UI.TEXT_LIGHT, scale = 0.4, shadow = true } }
                                    }
                                },
                            }
                        }
                    }
                },
            }
        }
        return {
            n = G.UIT.ROOT,
            config = { padding = 0, colour = G.C.CLEAR },
            nodes = {
                {
                    n = G.UIT.C,
                    config = { padding = 0, align = 'cl' },
                    nodes = {
                        {
                            n = G.UIT.R,
                            config = { align = 'cl' },
                            nodes = {
                                sell
                            }
                        },
                        {
                            n = G.UIT.R,
                            config = { align = 'cl' },
                            nodes = {
                                use
                            }
                        },
                    }
                },
            }
        }
    end
    return abc
end

function Menagerie.force_shop()
    G.E_MANAGER:add_event(Event({
        trigger = 'immediate',
        func = function()
            if G.blind_prompt_box then
                G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext1').config.object.pop_delay = 0
                G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext1').config.object:pop_out(5)
                G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext2').config.object.pop_delay = 0
                G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext2').config.object:pop_out(5)
            end
            G.E_MANAGER:add_event(Event({
                trigger = 'before',
                delay = 0.2,
                func = function()
                    if G.blind_prompt_box then G.blind_prompt_box.alignment.offset.y = -10 end
                    G.blind_select.alignment.offset.y = 40
                    G.blind_select.alignment.offset.x = 0
                    return true
                end
            }))
            G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
                G.blind_select:remove()
                if G.blind_prompt_box then G.blind_prompt_box:remove() end
                G.blind_select = nil
                delay(0.2)
                return true
            end}))
            G.E_MANAGER:add_event(Event({
                trigger = 'immediate',
                func = function()
                    G.STATE = G.STATES.SHOP
                    G.GAME.shop_free = nil
                    G.GAME.shop_d6ed = nil
                    G.STATE_COMPLETE = false
                    G.GAME.mngy_suppress_skip_trigger = nil
                    for i = 1, #G.GAME.tags do
                    G.GAME.tags[i]:apply_to_run({type = 'immediate'})
                    end
                    save_run()
                    return true;
                end
            }))
            return true
        end
    }))
end

function Menagerie.themed_list(pulls, rare)
    local text = {}
    local text_parsed = {}

    for _, v in ipairs(pulls) do
        if G.P_CENTERS[v] then
            text[#text + 1] = localize { type = 'name_text', set = 'Joker', key = v }
        end
    end
    text[#text+1] = '{C:dark_edition}' .. localize { type = 'name_text', set = 'Joker', key = rare }

    for _, v in ipairs(text) do
        text_parsed[#text_parsed + 1] = loc_parse_string(v)
    end

    G.localization.descriptions.Other['mngy_themed_contents'] = G.localization.descriptions.Other['mngy_themed_contents'] or {}
    G.localization.descriptions.Other['mngy_themed_contents'].text = text
    G.localization.descriptions.Other['mngy_themed_contents'].text_parsed = text_parsed

    return {
        set = 'Other',
        key = 'mngy_themed_contents'
    }
end

function Menagerie.excavate_card(card)
    card.ability.extra.tracking_state = card.ability.extra.tracking_state + 1
    if card.ability.extra.tracking_state >= 4 then
        card.mngy_broken_prep = true
        G.GAME.mngy_stones_excavated = G.GAME.mngy_stones_excavated + 1
        check_for_unlock({ type = 'mngy_excavate', amt = G.GAME.mngy_stones_excavated })
        if card.ability.extra.result == 'destroy' then
            SMODS.destroy_cards(card)
            SMODS.calculate_effect({ dollars = 10 }, card)
        else
            local result_center = G.P_CENTERS[card.ability.extra.result_sprite]
            if result_center then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        card:set_ability(result_center)
                        card:juice_up()
                        card.mngy_broken_prep = nil
                        return true;
                    end
                }))
                if card.ability.extra.result == 'joker' then
                    card.mngy_stone_joker_excavated = true
                    card:set_base(G.P_CARDS.empty)
                    check_for_unlock({type == 'mngy_excavate_suit'})
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            if card.children.front then
                                card.children.front:remove()
                                card.children.front = nil
                            end
                            if card.seal then
                                card:set_seal(nil, true, true)
                            end
                            return true;
                        end
                    }))
                end
                if card.ability.extra.result == 'fossil_edition' then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            card:set_edition(SMODS.poll_edition({guaranteed = true, key = 'mngy_stone_fossil_edition'}), true)
                            return true;
                        end
                    }))
                end
            else -- Fallback just in case
                SMODS.destroy_cards(card)
            end
        end
    else
        card.ability.bonus = card.ability.bonus - 10
        card.ability.mngy_bonus_decrease_tracker = (card.ability.mngy_bonus_decrease_tracker or 0) + 10
        G.E_MANAGER:add_event(Event({
            func = function()
                card.ability.extra.sprite_state = card.ability.extra.sprite_state + 1
                card:set_sprite_state(card.ability.extra.sprite_state..'')
                card:juice_up()
                return true;
            end
        }))
    end
end

  G.FUNCS.mngy_double_down = function(e)
    stop_use()
    if G.blind_select then
        G.GAME.facing_blind = true
        G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext1').config.object.pop_delay = 0
        G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext1').config.object:pop_out(5)
        G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext2').config.object.pop_delay = 0
        G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext2').config.object:pop_out(5) 

        G.E_MANAGER:add_event(Event({
          trigger = 'before', delay = 0.2,
          func = function()
            G.blind_prompt_box.alignment.offset.y = -10
            G.blind_select.alignment.offset.y = 40
            G.blind_select.alignment.offset.x = 0
            return true
        end}))
        G.E_MANAGER:add_event(Event({
          trigger = 'immediate',
          func = function()
            ease_round(1)
            inc_career_stat('c_rounds', 1)
            if _DEMO then
              G.SETTINGS.DEMO_ROUNDS = (G.SETTINGS.DEMO_ROUNDS or 0) + 1
              inc_steam_stat('demo_rounds')
              G:save_settings()
            end

            local _tag
            if e.UIBox then
                _tag = e.UIBox:get_UIE_by_ID('tag_container')
            end
            G.GAME.round_resets.blind_tag = _tag and _tag.config and _tag.config.ref_table or nil
            if G.GAME.round_resets.blind_tag then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after', delay = 0.4,
                    func = (function()
                        add_tag(G.GAME.round_resets.blind_tag)
                        delay(0.2)
                        for i = 1, #G.GAME.tags do
                            G.GAME.tags[i]:apply_to_run({type = 'immediate'})
                        end
                        return true
                    end)
                }))
            end

            local blind_choice = e.UIBox:get_UIE_by_ID('select_blind_button').config.ref_table
            G.GAME.round_resets.blind = blind_choice
            if G.GAME.mngy_forced_blind_key then
                G.GAME.round_resets.blind = G.P_BLINDS[G.GAME.mngy_forced_blind_key]
                G.GAME.mngy_forced_blind_key = nil
            end
            G.GAME.round_resets.blind_states[G.GAME.blind_on_deck] = 'Current'
            G.blind_select:remove()
            G.blind_prompt_box:remove()
            G.blind_select = nil
            delay(0.2)
            return true
        end}))
        G.E_MANAGER:add_event(Event({
          trigger = 'immediate',
          func = function()
            G.mngy_double_down = true
            G.GAME.mngy_double_downs = G.GAME.mngy_double_downs + 1
            G.GAME.mngy_double_downs_this_ante = G.GAME.mngy_double_downs_this_ante + 1
            new_round()
            return true
          end
        }))
    end
  end

G.FUNCS.mngy_dd_popup = function()
    local desc_nodes = {{}}
    localize { type = 'descriptions', key = 'mngy_double_down_info', set = 'Other', nodes = desc_nodes[#desc_nodes], text_colour = G.C.UI.TEXT_DARK, colour = G.C.WHITE }

    return {n=G.UIT.ROOT, config = {align = 'cm', colour = G.C.CLEAR}, nodes={
          {n=G.UIT.C, config={align = "cm", func = 'show_infotip',object = Moveable()}, nodes={
          {n=G.UIT.R, config={padding = 0.05, r = 0.12, colour = lighten(G.C.JOKER_GREY, 0.5), emboss = 0.07}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.07, r = 0.1, colour = adjust_alpha(darken(G.C.BLACK, 0.1), 0.8)}, nodes={
              desc_from_rows(desc_nodes[#desc_nodes]),
            }}
          }}
        }},
      }}
end