SMODS.Consumable {
    key = 'piggy_bank',
    set = 'Tarot',
    atlas = 'consumables',
    pos = { x = 5, y = 0 },
    config = {
        extra = {
            val_up = 1
        }
    },
    attributes = {
        'economy',
        'sell_value',
        'consumable'
    },
    cost = 4,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.val_up } }
    end,

    use = function(self, card, area, copier)
        for _, v in pairs(G.consumeables.cards) do
            G.E_MANAGER:add_event(Event({
                func = function()
                    card:juice_up()
                    return true;
                end
            }))
            SMODS.scale_card(v, {
                ref_table = v.ability,
                ref_value = "extra_value",
                scalar_table = card.ability.extra,
                scalar_value = "val_up",
                scaling_message = {
                    message = localize('k_val_up'),
                    colour = G.C.MONEY,
                    sound = 'tarot1',
                    pitch = 1.2
                }
            })
            v:set_cost()
        end
    end,

    can_use = function(self, card)
        local valid_cards = {}
        for _, v in pairs(G.consumeables.cards) do
            if v ~= card then
                valid_cards[#valid_cards+1] = v
            end
        end
        return next(valid_cards)
    end
}
