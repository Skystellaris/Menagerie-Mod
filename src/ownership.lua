SMODS.Joker:take_ownership('reserved_parking', { mngy_empty = true }, true)

SMODS.Joker:take_ownership('brainstorm', {
        calculate = function(self, card, context)
            if context.modify_final_cashout and card.ability.mngy_inspired then
                card.ability.mngy_inspired = nil
                G.E_MANAGER:add_event(Event({
                    func = function()
                        card:set_ability(G.P_CENTERS.j_mngy_inspiration)
                        return true;
                    end
                }))
                return {
                    message = localize('k_mngy_crash')
                }
            end
        end
    },
    true)

SMODS.Edition:take_ownership('foil', {

        loc_vars = function(self, info_queue, card)
            local chips = card.edition.chips
            local fashionistas = SMODS.find_card('j_mngy_fashionista')
            if next(fashionistas) then
                chips = chips + 50 * #fashionistas
            end
            return { vars = { chips } }
        end,

        calculate = function(self, card, context)
            if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
                local chips = card.edition.chips
                local fashionistas = SMODS.find_card('j_mngy_fashionista')
                if next(fashionistas) then
                    chips = chips + 50 * #fashionistas
                end
                return {
                    chips = chips
                }
            end
        end
    },
    true)
