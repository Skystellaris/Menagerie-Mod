SMODS.Joker {
    key = 'crypto',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 6,
    config = {
        extra = {
            decrease = -1
        }
    },
    attributes = {
        'sell_value',
        'reroll',
        'shop',
        'scaling'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.sell_cost, card.ability.extra.decrease } }
    end,

    calculate = function(self, card, context)
        if context.starting_shop and card.sell_cost > 0 then
            SMODS.scale_card(card, {
                ref_table = card.ability,
                ref_value = "extra_value",
                scalar_table = card.ability.extra,
                scalar_value = "decrease",
                scaling_message = {
                    message = localize('k_mngy_val_down'),
                    colour = G.C.MONEY
                }
            })
            card:set_cost()

            G.GAME.current_round.reroll_cost_increase = G.GAME.current_round.reroll_cost_increase or 0
            G.GAME.current_round.reroll_cost_increase = math.max(-G.GAME.current_round.reroll_cost, -card.sell_cost)
            calculate_reroll_cost(true)
        end
    end,

    add_to_deck = function(self, card, from_debuff)
        if G.STATE == G.STATES.SHOP then
            G.GAME.current_round.reroll_cost_increase = G.GAME.current_round.reroll_cost_increase or 0
            G.GAME.current_round.reroll_cost_increase = G.GAME.current_round.reroll_cost_increase - card.sell_cost
            calculate_reroll_cost(true)
        end
    end,

    remove_from_deck = function(self, card, from_debuff)
        if G.STATE == G.STATES.SHOP then
            G.GAME.current_round.reroll_cost_increase = G.GAME.current_round.reroll_cost_increase or 0
            G.GAME.current_round.reroll_cost_increase = G.GAME.current_round.reroll_cost_increase + card.sell_cost
            calculate_reroll_cost(true)
        end
    end,
}
