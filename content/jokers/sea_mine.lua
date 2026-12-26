SMODS.Joker {
    key = 'sea_mine',
    atlas = 'placeholders',
    pos = { x = 1, y = 0},
    rarity = 2,
    cost = 1,
    config = {
        extra = {
            dt_mod = 0,
            ticks = 4,
            spawner = nil,
            stop_ticking = false
        }
    },
    attributes = {
        'destroy_card',
        'joker'
    },
    blueprint_compat = false,
    discovered = false,
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.ticks } }
    end,

    calculate = function(self, card, context)
        if context.selling_self then
            card.ability.extra.stop_ticking = true
        end
    end,

    update = function(self, card, dt)
        if not G.SETTINGS.paused and card.area == G.jokers and not card.ability.extra.stop_ticking then
            card.ability.extra.dt_mod = card.ability.extra.dt_mod + dt
        end

        if card.ability.extra.dt_mod > 1 * G.SPEEDFACTOR then
            card.ability.extra.dt_mod = 0
            if card.ability.extra.ticks > 0 and not card.debuff then
                card.ability.extra.ticks = card.ability.extra.ticks - 1
                card:juice_up(0.8, 0.8)
                play_sound('generic1', 1, 1)
                attention_text({
                    text = card.ability.extra.ticks .. '',
                    scale = 1.3,
                    hold = 1.4,
                    major = card,
                    backdrop_colour = G.C.RED,
                    align = 'bm',
                    offset = {x = 0, y = -0.2},
                    silent = true
                })

                if card.ability.extra.ticks <= 0 then
                    local cards_to_destroy = { card, card.ability.extra.spawner }
                    local valid_cards = {}
                    for _, v in pairs(G.jokers.cards) do
                        if v ~= card and v ~= card.ability.extra.spawner and not SMODS.is_eternal(v) then
                            valid_cards[#valid_cards+1] = v
                        end
                    end
                    if next(valid_cards) then
                        cards_to_destroy[#cards_to_destroy+1] = pseudorandom_element(valid_cards, 'mngy_sea_mine_extra')
                    end
                    G.E_MANAGER:add_event(Event({
                        delay = 0.3,
                        func = function()
                            SMODS.destroy_cards(cards_to_destroy, {immediate = true})
                            play_sound('mngy_explosion')
                            return true;
                        end
                    }))
                end
            end
        end
    end,

    can_sell = function(self, card, context)
        return card.ability.extra.ticks > 0
    end,

    in_pool = function()
        return false
    end,

    check_for_unlock = function(self, args)
        return next(SMODS.find_card('j_mngy_sea_mine'))
    end
}