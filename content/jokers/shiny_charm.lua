SMODS.Joker {
    key = 'shiny_charm',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 7,
    blueprint_compat = false,
    config = {
        extra = {
            seen = 0,
            goal = 136,
        }
    },
    attributes = {
        'shop',
        'edition',
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_negative
        return { vars = { card.ability.extra.goal, card.ability.extra.seen } }
    end,

    calculate = function(self, card, context)
        if context.modify_shop_card and context.card.ability.set == 'Joker' then
            card.ability.extra.seen = card.ability.extra.seen + 1
            if card.ability.extra.seen >= card.ability.extra.goal then
                card.ability.extra.seen = 0
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.card:set_edition('e_negative', true)
                        return true;
                    end
                }))
                return {
                    message = localize({set = 'Edition', key = 'e_negative', type = 'name_text'}),
                    colour = G.C.DARK_EDITION
                }
            end
        end
    end
}
