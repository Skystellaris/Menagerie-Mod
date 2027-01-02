SMODS.Joker {
    key = 'wings_of_fire',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 8,
    config = {
        extra = {
            val_up = 5
        }
    },
    attributes = {
        'scaling',
        'sell_value'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.val_up, card.sell_cost } }
    end,

    calculate = function(self, card, context)
        if context.after and SMODS.last_hand_oneshot and not context.blueprint then
            SMODS.scale_card(card, {
                ref_table = card.ability,
                ref_value = "extra_value",
                scalar_table = card.ability.extra,
                scalar_value = "val_up",
                scaling_message = {
                    message = localize('k_val_up'),
                    colour = G.C.MONEY
                }
            })
            card:set_cost()
            return nil, true
        end

        if context.joker_main then
            return {
                mult = card.sell_cost
            }
        end
    end,

    in_pool = function(self, args)
        return false
    end
}
