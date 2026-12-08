SMODS.Joker {
    key = 'half_pop_l',
    atlas = 'jokers_common',
    pos = { x = 6, y = 0},
    rarity = 1,
    cost = 2,
    eternal_compat = false,
    no_collection = true,
    config = {
        extra = {
            levels = 1,
            rounds = 1,
            hand = 'Pair',
            scalar = 1
        }
    },
    attributes = {
        'food',
        'hand_level',
        'hand_type',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { localize(card.ability.extra.hand, 'poker_hands'), card.ability.extra.levels, card.ability.extra.rounds } }
    end,

    calculate = function(self, card, context)
        if context.before and context.scoring_name == card.ability.extra.hand then
            return {
                level_up = card.ability.extra.levels
            }
        end

        if context.end_of_round and context.main_eval and not context.blueprint then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "rounds",
                scalar_value = "scalar",
                operation = "-",
                no_message = true,
            })
            if card.ability.extra.rounds <= 0 then
                SMODS.destroy_cards(card, { pinch_anim = true })
                return {
                    message = localize('k_eaten_ex')
                }
            else
                return {
                    message = card.ability.extra.rounds .. ''
                }
            end
        end
    end,

    in_pool = function()
        return false
    end
}