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
            c_slots = 0,
            tarots_used = 0,
        }
    },
    attributes = {
        'shop',
        'consumable_slot',
        'tarot'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.p_arcana_normal_1
        return { vars = { card.ability.extra.tarots_used } }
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

        if context.using_consumeable and context.consumeable.ability.set == "Tarot" and not context.blueprint then
            card.ability.extra.tarots_used = card.ability.extra.tarots_used + 1
            SMODS.calculate_effect({ message = card.ability.extra.tarots_used .. '' }, card)
            if card.ability.extra.tarots_used % 10 == 0 then
                card.ability.extra.c_slots = card.ability.extra.c_slots + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.consumeables:change_size(1)
                        return true;
                    end
                }))
                return {
                    message = localize('k_upgrade_ex')
                }
            end
        end
    end,

    remove_from_deck = function(self, card, from_debuff)
        G.consumeables:change_size(-card.ability.extra.c_slots)
    end,
}
