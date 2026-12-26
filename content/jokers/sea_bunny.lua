SMODS.Joker {
    key = 'sea_bunny',
    atlas = 'placeholders',
    pos = { x = 1, y = 0},
    rarity = 2,
    cost = 6,
    config = {
        extra = {
            used_this_hand = false
        }
    },
    attributes = {
        'generation'
    },
    blueprint_compat = false,
    use_colour = Menagerie.C.MNGY_SEA_BUNNY_TRADE,
    use_key = 'b_mngy_trade',

    calculate = function(self, card, context)
        if context.hand_drawn and card.ability.extra.used_this_hand then
            card.ability.extra.used_this_hand = false
            return {
                message = localize('k_reset')
            }
        end
    end,

    use = function(self, card)
        local selected_card = G.consumeables.highlighted[1]
        local c_set = selected_card.ability.set
        card.ability.extra.used_this_hand = true

        SMODS.destroy_cards(selected_card, {pinch_anim = true})
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.25,
            func = function()
                card:juice_up()
                return true;
            end
        }))

        if SMODS.pseudorandom_probability(card, 'mngy_sea_bunny_surprise', 1, 7, nil, true) then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local mine = SMODS.add_card({ key = 'j_mngy_sea_mine', no_edition = true })
                    mine.ability.extra.spawner = card
                    card:juice_up(0.8, 0.8)
                    return true;
                end
            }))
        else
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    SMODS.add_card({ set = c_set })
                    card:juice_up()
                    return true;
                end
            }))
        end
    end,

    can_use = function(self, card)
        return not card.ability.extra.used_this_hand and #G.consumeables.highlighted == 1
    end,

    keep_on_use = function() return true end,
}