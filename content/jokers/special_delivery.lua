SMODS.Joker {
    key = 'special_delivery',
    atlas = 'placeholders',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 4,
    config = {
        extra = {
            rounds = 0,
            goal = 2,
            c_key = nil,
        }
    },
    attributes = {
        'generation',
        'consumable',
        'tarot',
        'planet'
    },

    loc_vars = function(self, info_queue, card)
        local c_name = localize('k_none')
        if card.ability.extra.c_key and card.ability.extra.c_key ~= '' then
            local center = G.P_CENTERS[card.ability.extra.c_key]
            info_queue[#info_queue+1] = center
            c_name = localize { set = center.set, key = card.ability.extra.c_key, type = 'name_text'}
        end
        return { vars = { card.ability.extra.goal, card.ability.extra.rounds, c_name } }
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and not context.blueprint then
            card.ability.extra.rounds = card.ability.extra.rounds + 1
            if card.ability.extra.rounds == card.ability.extra.goal then
                local eval = function(_c) return not _c.REMOVED end
                juice_card_until(card, eval, true)
            end
            return {
                message = (card.ability.extra.rounds < card.ability.extra.goal) and (card.ability.extra.rounds..'/'..card.ability.extra.goal) or localize('k_active_ex'),
                colour = G.C.FILTER
            }
        end

        if context.selling_self and card.ability.extra.rounds >= card.ability.extra.goal then
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card({key = card.ability.extra.c_key})
                    return true;
                end
            }))

            return {
                message = localize('k_mngy_delivery_ex')
            }
        end
    end,

    add_to_deck = function(self, card, from_debuff)
        G.FUNCS.overlay_menu {
            definition = Menagerie.delivery_menu(card),
            config = { no_esc = true }
        }
    end,
}