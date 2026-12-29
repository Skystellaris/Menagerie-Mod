local has_any_suit_ref = SMODS.has_any_suit
function SMODS.has_any_suit(card)
    local ret = has_any_suit_ref(card)

    if next(SMODS.find_card('j_mngy_rorschach')) and card.base.suit == 'Spades' then
        ret = true
    end

    if G.GAME.mngy_cloudy and card.facing == 'back' then
        ret = true
    end

    return ret
end

local is_suit_ref = Card.is_suit
function Card:is_suit(suit, bypass_debuff, flush_calc)
    local ret = is_suit_ref(self, suit, bypass_debuff, flush_calc)
    if next(SMODS.find_card('j_mngy_sun_temple')) and SMODS.has_enhancement(self, 'm_stone') then
        if flush_calc then
            ret = suit == 'Hearts' or suit == 'Diamonds'
        else
            if self.debuff and not bypass_debuff then return end
            ret = suit == 'Hearts' or suit == 'Diamonds'
        end
    end
    return ret
end

local get_id_ref = Card.get_id
function Card:get_id()
    local ret = get_id_ref(self)
    if next(SMODS.find_card('j_mngy_sun_temple')) and SMODS.has_enhancement(self, 'm_stone') then
        ret = 14
    end
    return ret
end

local emplace_ref = CardArea.emplace
function CardArea:emplace(card, location, stay_flipped)
    if card.mngy_attempted_copy then return end

    emplace_ref(self, card, location, stay_flipped)

    if G.GAME.mngy_seeded and self == G.jokers then
        G.hand:change_size(-1)
    end

    if G.GAME.mngy_sightseeing and self == G.jokers and card.config.center_key:find('j_mngy_') then
        G.GAME.mngy_jokers = (G.GAME.mngy_jokers or 0) + 1
        if G.GAME.mngy_jokers == 1 then
            G.hand:change_size(2)
        end
    end
end

local remove_card_ref = CardArea.remove_card
function CardArea:remove_card(card, discarded_only)
    local ret = remove_card_ref(self, card, discarded_only)

    if G.GAME.mngy_seeded and self == G.jokers then
        G.hand:change_size(1) -- TODO: Figure out why this still draws cards when hand is full/overflowing
    end
        
    if G.GAME.mngy_sightseeing and self == G.jokers and card.config.center_key:find('j_mngy_') then
        G.GAME.mngy_jokers = (G.GAME.mngy_jokers or 0) - 1
        if G.GAME.mngy_jokers == 0 then
            G.hand:change_size(-2)
        end
    end

    return ret
end

local change_size_ref = CardArea.change_size
function CardArea:change_size(delta)
    if self == G.hand then
        local yields = SMODS.find_card('j_mngy_yield')
        if next(yields) and not G.GAME.mngy_yield_bypass and delta < 0 then
            for _, v in pairs(yields) do
                SMODS.calculate_effect({ message = localize('k_mngy_caution_ex'), colour = G.C.ATTENTION }, v)
            end
        else
            change_size_ref(self, delta)
        end
    elseif G.GAME.mngy_seeded and self == G.jokers then
        change_size_ref(self, delta)
        G.hand:change_size(delta)
    else
        change_size_ref(self, delta)
    end
end

local add_to_pool_ref = SMODS.add_to_pool
function SMODS.add_to_pool(prototype_obj, args)
    local ret = add_to_pool_ref(prototype_obj, args)
    args = args or {}

    if G.GAME.mngy_accretion then
        if (prototype_obj.set == 'Booster' and prototype_obj.kind == 'Celestial') or (prototype_obj.set == 'Planet' and args.source == 'sho') then
            ret = false
        end
    end

    if prototype_obj.set == 'Joker' and G.GAME.modifiers.mngy_only_food and not SMODS.has_attribute(prototype_obj, 'food') then
        ret = false
    end

    return ret
end

local smods_wrap_ref = SMODS.wrap_around_straight
function SMODS.wrap_around_straight()
    local ret = smods_wrap_ref()
    if next(SMODS.find_card('j_mngy_overdrive_aces')) then
        ret = true
    end
    return ret
end

local chip_bonus_ref = Card.get_chip_bonus
function Card:get_chip_bonus()
    local ret = chip_bonus_ref(self)
    if next(SMODS.find_card('j_mngy_ancestral')) and SMODS.has_enhancement(self, 'm_stone') then
        ret = ret - self.ability.bonus
    end
    local clownfish = SMODS.find_card('j_mngy_clownfish')
    if next(clownfish) then
        ret = ret * (2 * #clownfish)
    end
    return ret
end

local chip_x_bonus_ref = Card.get_chip_x_bonus
function Card:get_chip_x_bonus()
    local ret = chip_x_bonus_ref(self)
    if next(SMODS.find_card('j_mngy_ancestral')) and SMODS.has_enhancement(self, 'm_stone') then
        ret = ret + 2
    end
    return ret
end

local chip_xmult_ref = Card.get_chip_x_mult
function Card:get_chip_x_mult(context)
    local ret = chip_xmult_ref(self, context)
    if next(SMODS.find_card('j_mngy_lucky_clover')) and SMODS.has_enhancement(self, 'm_lucky') then
        for _, v in pairs(SMODS.find_card('j_mngy_lucky_clover')) do
            if SMODS.pseudorandom_probability(self, 'mngy_clover_xmult', v.ability.extra.xmult_prob, v.ability.extra.xmult_odds) then
                self.lucky_trigger = true
                ret = ret + 1.4
            end
        end
    end
    return ret
end

local oldfunc = Game.main_menu
function Game:main_menu(change_context)
    local ret = oldfunc(self, change_context)

    if Menagerie.mod.config.menu then
        -- Creates Menagerie Logo Sprites
        local SC_scale = 1.5 * (G.debug_splash_size_toggle and 0.8 or 1)
        -- Background
        G.SPLASH_MENAGERIE_LOGO_BG = Sprite(0, 0,
            6 * SC_scale,
            6 * SC_scale * (G.ASSET_ATLAS["mngy_logo_bg"].py / G.ASSET_ATLAS["mngy_logo_bg"].px),
            G.ASSET_ATLAS["mngy_logo_bg"], { x = 0, y = 0 }
        )
        G.SPLASH_MENAGERIE_LOGO_BG:set_alignment({
            major = G.title_top,
            type = 'cm',
            bond = 'Strong',
            offset = { x = 0, y = 3 }
        })
        G.SPLASH_MENAGERIE_LOGO_BG:define_draw_steps({ {
            shader = 'dissolve',
        } })

        -- Define bg logo properties
        G.SPLASH_MENAGERIE_LOGO_BG.tilt_var = { mx = 0, my = 0, dx = 0, dy = 0, amt = 0 }

        G.SPLASH_MENAGERIE_LOGO_BG.dissolve_colours = { Menagerie.C.MNGY_OUTSIDE, Menagerie.C.MNGY_INSIDE }
        G.SPLASH_MENAGERIE_LOGO_BG.dissolve = 1

        -- Wordmark
        G.SPLASH_MENAGERIE_LOGO_WORDMARK = Sprite(0, 0,
            6 * SC_scale,
            6 * SC_scale * (G.ASSET_ATLAS["mngy_logo_wordmark"].py / G.ASSET_ATLAS["mngy_logo_wordmark"].px),
            G.ASSET_ATLAS["mngy_logo_wordmark"], { x = 0, y = 0 }
        )
        G.SPLASH_MENAGERIE_LOGO_WORDMARK:set_alignment({
            major = G.title_top,
            type = 'cm',
            bond = 'Strong',
            offset = { x = 0, y = 3 }
        })
        G.SPLASH_MENAGERIE_LOGO_WORDMARK:define_draw_steps({ {
            shader = 'dissolve',
        } })

        -- Define wordmark logo properties
        G.SPLASH_MENAGERIE_LOGO_WORDMARK.tilt_var = { mx = 0, my = 0, dx = 0, dy = 0, amt = 0 }

        G.SPLASH_MENAGERIE_LOGO_WORDMARK.dissolve_colours = { Menagerie.C.MNGY_OUTSIDE, Menagerie.C.MNGY_INSIDE }
        G.SPLASH_MENAGERIE_LOGO_WORDMARK.dissolve = 1

        G.SPLASH_MENAGERIE_LOGO_WORDMARK.states.collide.can = true

        -- Define node functions for Menagerie Logo
        function G.SPLASH_MENAGERIE_LOGO_WORDMARK:click()
            play_sound('button', 1, 0.3)
            SMODS.LAST_SELECTED_MOD_TAB = nil
            G.FUNCS['openModUI_Menagerie']()
            G.OVERLAY_MENU:get_UIE_by_ID("overlay_menu_back_button").config.button = "exit_overlay_menu_mngy"
        end

        G.FUNCS.exit_overlay_menu_mngy = function()
            G.ACTIVE_MOD_UI = nil
            G.FUNCS.exit_overlay_menu()
        end

        function G.SPLASH_MENAGERIE_LOGO_WORDMARK:hover()
            G.SPLASH_MENAGERIE_LOGO_WORDMARK:juice_up(0.05, 0.03)
            play_sound('paper1', math.random() * 0.2 + 0.9, 0.35)
            Node.hover(self)
        end

        function G.SPLASH_MENAGERIE_LOGO_WORDMARK:stop_hover() Node.stop_hover(self) end

        --Logo animation
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = change_context == 'splash' and 3.6 or change_context == 'game' and 4 or 1,
            blockable = false,
            blocking = false,
            func = (function()
                play_sound('magic_crumple' .. (change_context == 'splash' and 2 or 3),
                    (change_context == 'splash' and 1 or 1.3), 0.9)
                play_sound('whoosh1', 0.2, 0.8)
                ease_value(G.SPLASH_MENAGERIE_LOGO_BG, 'dissolve', -1, nil, nil, nil, change_context == 'splash' and 2.3 or 0.9)
                ease_value(G.SPLASH_MENAGERIE_LOGO_WORDMARK, 'dissolve', -1, nil, nil, nil, change_context == 'splash' and 2.3 or 0.9)
                G.VIBRATION = G.VIBRATION + 1.5
                return true
            end)
        }))

        -- make the title screen use different background colors, plus a third
        -- blend colour that sits between them (see assets/shaders/menu_bg.fs)
        G.SPLASH_BACK:define_draw_steps({ {
            shader = 'mngy_menu_bg',
            send = {
                { name = 'time',         ref_table = G.TIMERS,  ref_value = 'REAL_SHADER' },
                { name = 'vort_speed',   val = 0.4 },
                -- one shader colour per band of the swirl
                { name = 'colour_inside',  ref_table = Menagerie.C, ref_value = 'MNGY_INSIDE' },
                { name = 'colour_middle',  ref_table = Menagerie.C, ref_value = 'MNGY_MIDDLE' },
                { name = 'colour_outside', ref_table = Menagerie.C, ref_value = 'MNGY_OUTSIDE' },
                -- blend: 0 = vanilla flat black gap, 1 = full third colour
                -- tertiary_dim: 0.4 keeps vanilla depth, 1.0 is flat and bright
                { name = 'blend',        val = 1 },
                { name = 'tertiary_dim', val = 1.0 },
                { name = 'mid_flash',    val = 0 },
                { name = 'vort_offset',  val = 0 },
            }
        } })
    end

    return ret
end

local _orig_define_draw_steps = Sprite.define_draw_steps
Sprite.define_draw_steps = function(self, steps)
    _orig_define_draw_steps(self, steps)
    if steps and steps[1] and (steps[1].shader == 'splash' or steps[1].shader == 'mngy_menu_bg') and Menagerie.mod.config.menu and G.STATE ~= G.STATES.SPLASH then
        self.draw_steps[#self.draw_steps + 1] = {
            shader = 'mngy_confetti_menu_bg',
            send = {
                { name = 'bg_time',  ref_table = G.TIMERS, ref_value = 'REAL_SHADER' },
                { name = 'screen_w', func = love.graphics.getWidth },
                { name = 'screen_h', func = love.graphics.getHeight },
            }
        }
    end
end

local round_score_ref = SMODS.calculate_round_score
SMODS.calculate_round_score = function(flames)
    local ret = round_score_ref(flames)
    if Menagerie.mod.config.disable_negative_score and ret < 0 then
        ret = 0
    end
    return ret
end

local discard_ref = G.FUNCS.discard_cards_from_highlighted
G.FUNCS.discard_cards_from_highlighted = function(e, hook)
    local earthrise = next(SMODS.find_card('j_mngy_earthrise'))
    if earthrise then
        G.GAME.current_round.mngy_earthrise_discards = G.GAME.current_round.discards_used
        G.GAME.current_round.discards_used = 0
    end

    discard_ref(e, hook)

    if earthrise then
        G.GAME.current_round.discards_used = G.GAME.current_round.mngy_earthrise_discards + 1
        G.GAME.current_round.mngy_earthrise_discards = nil
    end
end

local play_ref = G.FUNCS.play_cards_from_highlighted
G.FUNCS.play_cards_from_highlighted = function(e)
    local earthrise = next(SMODS.find_card('j_mngy_earthrise'))

    if earthrise then
        G.E_MANAGER:add_event(Event({
            func = function()
                    G.GAME.current_round.mngy_earthrise_hands = G.GAME.current_round.hands_played
                    G.GAME.current_round.hands_played = 0
                return true;
            end
        }))
    end

    play_ref(e)

    if earthrise then
        G.E_MANAGER:add_event(Event({
            func = function()
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.1,
                    func = function()
                            G.GAME.current_round.hands_played = G.GAME.current_round.mngy_earthrise_hands + 1
                            G.GAME.current_round.mngy_earthrise_hands = nil
                        return true;
                    end
                }))
                return true;
            end
        }))
    end
end

local ease_hands_ref = ease_hands_played
function ease_hands_played(mod, instant)
    local yields = SMODS.find_card('j_mngy_yield')
    if not next(yields) or G.GAME.mngy_yield_bypass or mod > 0 then
        ease_hands_ref(mod, instant)
    else
        for _, v in pairs(yields) do
            SMODS.calculate_effect({ message = localize('k_mngy_caution_ex'), colour = G.C.ATTENTION }, v)
        end
    end
end

local ease_discard_ref = ease_discard
function ease_discard(mod, instant, silent)
    local yields = SMODS.find_card('j_mngy_yield')
    if not next(yields) or G.GAME.mngy_yield_bypass or mod > 0 then
        ease_discard_ref(mod, instant, silent)
    else
        for _, v in pairs(yields) do
            SMODS.calculate_effect({ message = localize('k_mngy_caution_ex'), colour = G.C.ATTENTION }, v)
        end
    end
end

local sticker_should_apply_ref = SMODS.Sticker.should_apply
SMODS.Sticker.should_apply = function(...)
    if not G.GAME.mngy_suppress_sticker_rolls then
        return sticker_should_apply_ref(...)
    end
    return false
end

local create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    local mngy_hodge_roll
    if G.GAME then
        if G.GAME.mngy_hodgepodge and _type == 'Joker' then
            local janky_weighted_choices = {
                'edi',
                'edi',
                'edi',
                'edi',
                'sticker',
                'sticker',
                'sticker',
                'sticker',
                'both',
                'both',
            }
            mngy_hodge_roll = pseudorandom_element(janky_weighted_choices)
            if G.GAME.mngy_first_hodge then
                mngy_hodge_roll = 'both'
                G.GAME.mngy_first_hodge = nil
            end
            SMODS.bypass_create_card_edition = true
            G.GAME.mngy_suppress_sticker_rolls = true
        end

        if G.GAME.modifiers.mngy_error and _type == 'Joker' then
            forced_key = 'j_mngy_missing'
        end

        if G.GAME.modifiers.mngy_error and _type == 'Voucher' then
            forced_key = 'v_blank'
        end

        if G.GAME.modifiers.mngy_all_mercury and _type == 'Planet' then
            forced_key = 'c_mercury'
        end
    end

    local card = create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)

    if mngy_hodge_roll then
        SMODS.bypass_create_card_edition = nil
        G.GAME.mngy_suppress_sticker_rolls = nil
        if not card.edition and (mngy_hodge_roll == 'edi' or mngy_hodge_roll == 'both') then
            card:set_edition(SMODS.poll_edition({guaranteed = true}))
        end
        if (mngy_hodge_roll == 'sticker' or mngy_hodge_roll == 'both') and not next(card:prototype("sticker")) then
            card:add_sticker(Menagerie.hodgepodge_get_guaranteed_sticker(card))
        end
    end

    if G.GAME then
        if G.GAME.modifiers.mngy_error and SMODS.ConsumableTypes[card.ability.set] and not card.edition then
            card:set_edition(SMODS.poll_edition({guaranteed = true}))
        end

        if G.GAME.modifiers.mngy_only_food and card:has_attribute('food') then
            card:set_perishable(true)
        end
    end

    if G.STAGE == G.STAGES.RUN then
        if card.ability.set == 'Joker' then
            G.GAME.mngy_seen_jokers[card.config.center_key] = true
        end

        local blacklights = SMODS.find_card('j_mngy_blacklight')
        if card.ability.set == 'Tarot' and next(blacklights) and not card.edition and pseudorandom('mngy_blacklight') < #blacklights / 20 then
            card:set_edition('e_negative')
        end
    end
    return card
end

local shop_voucher_ref = SMODS.add_voucher_to_shop
function SMODS.add_voucher_to_shop(key, dont_save)
    if G.GAME.modifiers.mngy_error then
        key = 'v_blank'
    end
    return shop_voucher_ref(key, dont_save)
end

to_big = to_big or function(num)
    return num
end

to_number = to_number or function(num)
    return num
end

-- Classic init_game_object hook
local igo = Game.init_game_object
Game.init_game_object = function(self)
    local ret = igo(self)

    ret.mngy_hands_this_ante = {}
    ret.mngy_postcards_sold = 0
    ret.mngy_seen_jokers = {}
    ret.mngy_rogue_levels = 0
    ret.mngy_cards_destroyed = 0
    ret.mngy_prob_fails_this_hand = 0
    ret.mngy_jokers_sold = 0
    ret.mngy_stones_excavated = 0
    ret.mngy_unscored_this_run = 0
    ret.mngy_food_jokers_consumed = 0
    ret.mngy_ectos_used = 0
    ret.mngy_double_downs = 0
    ret.mngy_double_downs_this_ante = 0

    return ret
end

local set_sell_val_ref = Card.set_sell_value
function Card:set_sell_value()
    set_sell_val_ref(self)
    if next(SMODS.find_card('j_mngy_egg_registry')) and (self.ability.set == 'Joker' or SMODS.ConsumableTypes[self.ability.set]) then
        if self.config.center_key ~= 'j_mngy_egg_registry' and (self.ability.extra_value or 0) > (self.ability.mngy_egg_reg_track or 0) then
            local added_value = self.ability.extra_value - (self.ability.mngy_egg_reg_track or 0)
            self.sell_cost = self.sell_cost - added_value
            self.ability.extra_value = self.ability.mngy_egg_reg_track
            SMODS.calculate_context({ mngy_gain_sell_val = true, added_value = added_value, card = self })
        elseif self.config.center_key ~= 'j_mngy_egg_registry' and (self.ability.extra_value or 0) < (self.ability.mngy_egg_reg_track or 0) then
            self.ability.mngy_egg_reg_track = self.ability.extra_value
        end
    end
end

local set_cost_val_ref = Card.set_cost_value
function Card:set_cost_value()
    set_cost_val_ref(self)
    if self.mngy_rations then
        self.cost = math.max(self.cost - self.mngy_rations, 0)
    end
    if self.mngy_feast then
        self.cost = 0
    end
    if self.ability.mngy_limited then
        self.cost = self.cost * 1.5
    end
end

local get_card_areas_ref = SMODS.get_card_areas
function SMODS.get_card_areas(_type, _context)
    local t = get_card_areas_ref(_type, _context)
    if _type == 'playing_cards' and G.GAME.blind and G.GAME.blind.name == 'bl_mngy_stasis' and not G.GAME.blind.disabled then
        local new_t = {}
        for i = 1, #t do
            if t[i] ~= G.hand then
                new_t[#new_t+1] = t[i]
            end
        end
        return new_t
    end
    return t
end

local calc_reps_ref = SMODS.calculate_repetitions
function SMODS.calculate_repetitions(card, context, reps)
    if G.GAME.blind and G.GAME.blind.name == 'bl_mngy_ship' and not G.GAME.blind.disabled then
        return {}
    end
    if card and card.ability and card.ability.mngy_limited then
        return {}
    end
    return calc_reps_ref(card, context, reps)
end

local calc_rets_ref = SMODS.calculate_retriggers
function SMODS.calculate_retriggers(card, context, _ret)
    if G.GAME.blind and G.GAME.blind.name == 'bl_mngy_ship' and not G.GAME.blind.disabled then
        return {}
    end
    if card and card.ability and card.ability.mngy_limited then
        return {}
    end
    return calc_rets_ref(card, context, _ret)
end

-- after_scoring hook; derived from Ortalab
local draw_discard = G.FUNCS.draw_from_play_to_discard
G.FUNCS.draw_from_play_to_discard = function(e)
    local obj = G.GAME.blind.config.blind
    if obj.after_scoring and not G.GAME.blind.disabled then
        obj:after_scoring()
    end
    draw_discard(e)
end

local reroll_cost_ref = calculate_reroll_cost
function calculate_reroll_cost(...)
    reroll_cost_ref(...)
    if G.GAME.modifiers.mngy_free_rerolls then
        G.GAME.current_round.reroll_cost = 0
    end
end

local create_blind_pool_ref = SMODS.create_blind_pool
function SMODS.create_blind_pool(blind_type, skip_cull)
    if G.GAME and G.GAME.modifiers.mngy_boss_rush then
        blind_type = 'boss'
    end
    return create_blind_pool_ref(blind_type, skip_cull)
end

local get_new_blind_ref = SMODS.get_new_blind
function SMODS.get_new_blind(blind_type)
    if G.GAME and G.GAME.modifiers.mngy_boss_rush then
        blind_type = 'boss'
    end
    return get_new_blind_ref(blind_type)
end

local can_calc = Card.can_calculate
function Card:can_calculate(ignore_debuff, ignore_sliced)
    local ret = can_calc(self, ignore_debuff, ignore_sliced)
    if self.mngy_broken_prep then ret = false end
    return ret
end

local stay_flipped = Blind.stay_flipped
function Blind:stay_flipped(to_area, card, from_area)
    local ret = stay_flipped(self, to_area, card, from_area)
    if card.mngy_stone_joker_excavated then SMODS.to_area = G.jokers; card.mngy_stone_joker_excavated = nil end
    return ret
end

local bp_ref = SMODS.blueprint_effect
function SMODS.blueprint_effect(copier, copied_card, context)
    if copied_card and copied_card.ability.mngy_limited then return end
    local ret = bp_ref(copier, copied_card, context)
    if ret and copied_card.config.center_key == 'j_brainstorm' then check_for_unlock({ type = 'mngy_copy_brainstorm' }) end
    if ret and copied_card.config.center_key == 'j_blueprint' then check_for_unlock({ type = 'mngy_copy_blueprint' }) end
    return ret
end

local card_click_ref = Card.click
function Card:click()
    card_click_ref(self)
    if self.config and self.config.center.key == 'j_mngy_missing' and not self.config.center.unlocked then
        check_for_unlock({ type = 'mngy_missing_click', card = self })
    end
end

local h_dollars_ref = Card.get_h_dollars
function Card:get_h_dollars()
    local ret = h_dollars_ref(self)
    local com_golds = SMODS.find_card('j_mngy_comedy_gold')
    if SMODS.has_enhancement(self, 'm_gold') and next(com_golds) then
        for _, v in pairs(com_golds) do
            if SMODS.pseudorandom_probability(v, 'mngy_com_gold_seal', v.ability.extra.prob, v.ability.extra.odds) then
                ret = self.ability.perma_h_dollars or 0
                SMODS.calculate_effect({ message = localize('k_mngy_bad_joke'), colour = G.C.RED }, v)
                break
            else
                ret = ret + ((self.ability.h_dollars * v.ability.extra.multiplier) - self.ability.h_dollars)
                SMODS.calculate_effect({ message = 'X' .. v.ability.extra.multiplier, colour = G.C.GOLD }, v)
            end
        end
    end
    return ret
end

local tag_proxy_ref = G.FUNCS.hover_tag_proxy
G.FUNCS.hover_tag_proxy = function(e)
    tag_proxy_ref(e)
    if not e.parent or not e.parent.states then return end
    if (e.states.hover.is or e.parent.states.hover.is) and (e.created_on_pause == G.SETTINGS.paused) and
      not e.parent.children.mngy_dd_alert then
        e.parent.children.mngy_dd_alert = UIBox{
          definition = G.FUNCS.mngy_dd_popup(),
          config = {align="bm", offset = {x = 0, y = 0.1},
          major = e.parent,
          instance_type = 'POPUP'},
      }
      e.parent.children.mngy_dd_alert.states.collide.can = false
    elseif e.parent.children.mngy_dd_alert and
    ((not e.states.collide.is and not e.parent.states.collide.is) or (e.created_on_pause ~= G.SETTINGS.paused)) then
      e.parent.children.mngy_dd_alert:remove()
      e.parent.children.mngy_dd_alert = nil
    end
end

local copy_card_ref = copy_card
copy_card = function(other, new_card, card_scale, playing_card, strip_edition)
    if other and other.ability.mngy_limited and (G.STATE ~= G.STATES.SMODS_BOOSTER_OPENED and G.STATE ~= G.STATES.SHOP and not G.SETTINGS.paused or G.TAROT_INTERRUPT) then
        SMODS.calculate_effect({ message = localize('k_not_allowed_ex'), colour = G.C.RED }, other)
        if not new_card then
            other.mngy_attempted_copy = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    other.mngy_attempted_copy = nil
                    return true;
                end
            }))
            return other
        else
            new_card.mngy_attempted_copy = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    new_card.mngy_attempted_copy = nil
                    return true;
                end
            }))
            return new_card
        end
    elseif other and other.ability.mngy_fragile and (G.STATE ~= G.STATES.SMODS_BOOSTER_OPENED and G.STATE ~= G.STATES.SHOP and not G.SETTINGS.paused or G.TAROT_INTERRUPT) then
        local cards_to_destroy = { other, new_card }
        local _c = copy_card_ref(other, new_card, card_scale, playing_card, strip_edition)
        cards_to_destroy[#cards_to_destroy+1] = _c
        G.E_MANAGER:add_event(Event({
            func = function()
                SMODS.destroy_cards(cards_to_destroy, { immediate = true })
                return true;
            end
        }))
        return _c
    else
        return copy_card_ref(other, new_card, card_scale, playing_card, strip_edition)
    end
end

local add_to_deck_ref = Card.add_to_deck
function Card:add_to_deck(from_debuff)
    if self.mngy_attempted_copy then return end
    add_to_deck_ref(self, from_debuff)
end

local start_materialize_ref = Card.start_materialize
function Card:start_materialize(dissolve_colours, silent, timefac)
    if self.mngy_attempted_copy then return end
    start_materialize_ref(self, dissolve_colours, silent, timefac)
end
