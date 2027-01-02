SMODS.Joker {
    key = 'jokaranda',
    atlas = 'placeholders',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 4,
    blueprint_compat = false,
    config = {
        extra = {
            decrease = 2,
            choices = 1
        }
    },
    attributes = {
        'booster',
        'passive'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.decrease, card.ability.extra.choices } }
    end,

    calculate = function(self, card, context)
        if context.mngy_pre_booster and context.booster.kind == 'Buffoon' then
            context.card.ability.extra = context.card.ability.extra + card.ability.extra.choices
        end
    end,

    add_to_deck = function(self, card, from_debuff)
        if G.shop_booster then
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _, v in pairs(G.shop_booster.cards) do
                        v:set_cost()
                    end
                    return true;
                end
            }))
        end
    end,

    remove_from_deck = function(self, card, from_debuff)
        if G.shop_booster then
            G.E_MANAGER:add_event(Event({
                func = function()
                    for _, v in pairs(G.shop_booster.cards) do
                        v:set_cost()
                    end
                    return true;
                end
            }))
        end
    end,
}