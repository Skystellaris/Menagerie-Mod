-- Inspiration revert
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

-- Fashionista edits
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

-- Stake requirements
SMODS.Stake:take_ownership('gold', {
    applied_stakes = { 'silver' }
}, true)

SMODS.Stake:take_ownership('orange', {
    unlocked_stake = 'silver'
}, true)


--#region Vanilla Changes
if Menagerie.mod.config.vanilla_changes then
    -- Stone Rework
    SMODS.Enhancement:take_ownership('stone', {
        atlas = 'stone',
        pos = { x = 0, y = 0 },
        sprite_args = {
            default_state = '0',
            states = {
                ['0'] = {
                    start_pos = { x = 0, y = 0 },
                    fps = 1,
                    frame_duration = 1
                },
                ['1'] = {
                    start_pos = { x = 1, y = 0 },
                    fps = 1,
                    frame_duration = 1
                },
                ['2'] = {
                    start_pos = { x = 2, y = 0 },
                    fps = 1,
                    frame_duration = 1
                },
                ['3'] = {
                    start_pos = { x = 3, y = 0 },
                    fps = 1,
                    frame_duration = 1
                },
            }
        },
        replace_base_card = true,
        no_suit = true,
        no_rank = true,
        always_scores = true,
        config = {
            bonus = 50,
            extra = {
                sprite_state = 0,
                tracking_state = 0,
                result = 'joker',
                result_sprite = 'j_bloodstone'
            }
        },

        loc_vars = function(self, info_queue, card)
            info_queue[#info_queue+1] = { set = 'Other', key = 'mngy_fossil_info' }
            return { key = 'm_mngy_stone', vars = { card.ability.bonus } }
        end,

        calculate = function(self, card, context)
            if context.main_scoring and context.cardarea == G.play and card.repetition_trigger and not card.mngy_broken_prep then
                Menagerie.excavate_card(card)
            end
        end,

        set_ability = function(self, card, initial, delay_sprites)
            local result = SMODS.poll_object({ pool = {{name = 'destroy', weight = 3}, {name = 'fossil', weight = 3}, {name = 'fossil_edition', weight = 3}, {name = 'joker', weight = 1}}, append = 'mngy_stone_options' })
            card.ability.extra.result = result
            if result == 'joker' then
                local key = SMODS.poll_object({ type = 'Joker', attributes = { 'mngy_suit_rock' }, append = 'mngy_stone_create', allow_duplicates = true })
                card.ability.extra.result_sprite = key
            else
                local key = SMODS.poll_object({ pool = {{name = 'm_mngy_fossil_trex', weight = 1}, {name = 'm_mngy_fossil_helix', weight = 1}, {name = 'm_mngy_fossil_bird', weight = 1}}, append = 'mngy_stone_create' })
                card.ability.extra.result_sprite = key
            end
        end,

        set_sprites = function(self, card, front)
            G.E_MANAGER:add_event(Event({
                func = function()
                    card:set_sprite_state(card.ability.extra.sprite_state .. '')
                    return true;
                end
            }))
        end,
    })

    SMODS.draw_ignore_keys['mngy_under_stone'] = true
    SMODS.DrawStep {
        key = 'mngy_under_stone',
        order = -11,
        func = function(self, layer)
            --Draw the main part of the card
            if self.ability.name == 'Stone Card' and self.ability.extra and self.ability.extra.sprite_state == 3 and not self.children.mngy_under_stone then
                local result_center = G.P_CENTERS[self.ability.extra.result_sprite]
                if result_center then
                    self.children.mngy_under_stone = Sprite(0, 0, G.CARD_W, G.CARD_H, SMODS.get_atlas(result_center.atlas or 'Joker'), result_center.pos)
                    self.children.mngy_under_stone.states.hover = self.states.hover
                    self.children.mngy_under_stone.states.click = self.states.click
                    self.children.mngy_under_stone.states.drag = self.states.drag
                    self.children.mngy_under_stone.states.collide.can = false
                    self.children.mngy_under_stone:set_role({major = self, role_type = 'Glued', draw_major = self})
                end
            end
            if self.children.mngy_under_stone then
                if (self.edition and self.edition.negative and (not self.delay_edition or self.delay_edition.negative)) then
                    self.children.mngy_under_stone:draw_shader('negative', nil, self.ARGS.send_to_shader)
                elseif not self:should_draw_base_shader() then
                    -- Don't render base dissolve shader.
                elseif not self.greyed then
                    self.children.mngy_under_stone:draw_shader('dissolve', nil, nil, nil, self.children.center)
                end
            end
        end,
        conditions = { vortex = false, facing = 'front' },
    }

    SMODS.Stake:take_ownership('blue', {
        loc_vars = function(self, info_queue, card)
            return { key = 'stake_mngy_blue' }
        end,
        modifiers = function()
            G.GAME.modifiers.mngy_chip_decrease = 2
            G.GAME.starting_params.discards = G.GAME.starting_params.discards - 1
        end
    })

    SMODS.Joker:take_ownership('todo_list', {
        config = {
            extra = {
                dollars = 5,
                poker_hand = 'High Card'
            }
        }
    })

    SMODS.Joker:take_ownership('mail', {
        config = {
            extra = 4
        }
    })

    SMODS.Joker:take_ownership('throwback', {
        config = {
            extra = 0.33
        }
    })

    SMODS.Joker:take_ownership('trousers', {
        config = {
            extra = {
                mult = 0,
                chips = 0,
                gain = 2,
            }
        },

        loc_vars = function(self, info_queue, card)
            return { key = 'j_mngy_trousers', vars = { card.ability.extra.gain, localize('Two Pair', 'poker_hands'), card.ability.extra.mult, card.ability.extra.chips } }
        end,

        calculate = function(self, card, context)
            if context.before and not context.blueprint and (next(context.poker_hands['Two Pair']) or next(context.poker_hands['Full House'])) then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "mult",
                    scalar_value = "gain",
                    no_message = true
                })

                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "chips",
                    scalar_value = "gain",
                    no_message = true
                })

                return {
                    message = localize('k_upgrade_ex'),
                    colour = G.C.RED
                }
            end

            if context.joker_main then
                return {
                    mult = card.ability.extra.mult,
                    chips = card.ability.extra.chips
                }
            end
        end
    })

    SMODS.Joker:take_ownership('red_card', {
        loc_vars = function(self, info_queue, card)
            return { key = 'j_mngy_red_card', vars = { card.ability.extra, card.ability.mult } }
        end,

        calculate = function(self, card, context)
            if context.skipping_booster then
                SMODS.scale_card(card, {
                    ref_table = card.ability,
                    ref_value = "mult",
                    scalar_value = "extra",
                    scalar_factor = #G.pack_cards.cards,
                    message_key = 'a_mult',
                    message_colour = G.C.RED,
                    message_delay = 0.45,
                })
                return nil, true
            end
        end
    })
end
--#endregion