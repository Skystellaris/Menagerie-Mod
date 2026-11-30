SMODS.Joker {
    key = 'armstrong',
    atlas = 'placeholders',
    pos = { x = 3, y = 0 },
    -- soul_pos = { x = 0, y = 0 },
    rarity = 4,
    cost = 20,
    unlocked = false,
    unlock_condition = {
        type = '',
        extra = '',
        hidden = true
    },
    config = {
        extra = {
            c_slots = 1
        }
    },
    attributes = {
        'shop',
        'consumable_slot'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.p_arcana_normal_1
        return { vars = { card.ability.extra.c_slots } }
    end,

    calculate = function(self, card, context)
        if context.starting_shop then
            G.E_MANAGER:add_event(Event({
                func = function()
                    card:juice_up()
                    SMODS.add_booster_to_shop('p_arcana_normal_' .. pseudorandom('mngy_armstrong', 1, 4))
                    return true;
                end
            }))
        end
    end,

    add_to_deck = function(self, card, from_debuff)
        G.consumeables:change_size(card.ability.extra.c_slots)
    end,

    remove_from_deck = function(self, card, from_debuff)
        G.consumeables:change_size(-card.ability.extra.c_slots)
    end,
}
