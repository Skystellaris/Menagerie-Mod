SMODS.Joker {
    key = 'coffee',
    atlas = 'jokers_common',
    pos = { x = 3, y = 0},
    rarity = 1,
    cost = 6,
    eternal_compat = false,
    config = {
        extra = {
            retriggers = 5,
            scalar = 1
        }
    },
    attributes = {
        'food',
        'retrigger',
        'destroy_card'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.retriggers } }
    end,

    locked_loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.j_blueprint
    end,

    calculate = function(self, card, context)
        if context.retrigger_joker_check and card.ability.extra.retriggers > 0 then
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then
                    if G.jokers.cards[i - 1] and G.jokers.cards[i - 1] == context.other_card then
                        return {
                            repetitions = 1
                        }
                    end
                    break
                end
            end
        end

        if context.after and not context.blueprint then
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "retriggers",
                scalar_value = "scalar",
                operation = "-",
                no_message = true,
            })
            if card.ability.extra.retriggers <= 0 then
                SMODS.destroy_cards(card, {pinch_anim = true})
                return {
                    message = localize('k_drank_ex')
                }
            else
                return {
                    message = card.ability.extra.retriggers .. ''
                }
            end
        end
    end,

    check_for_unlock = function(self, args)
        return args.type == 'mngy_copy_blueprint'
    end
}