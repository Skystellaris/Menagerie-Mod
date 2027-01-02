SMODS.Edition {
    key = 'ghostly',
    shader = 'ghostly',
    disable_base_shader = true,
    disable_shadow = true,
    config = {
        extra = {
            reps = 1,
            prob = 1,
            odds = 9
        }
    },
    attributes = {
        'retrigger',
        'chance',
        'edition'
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_negative
        local num, den = SMODS.get_probability_vars(card, card.edition.extra.prob, card.edition.extra.odds)
        return { vars = { card.edition.extra.reps, num, den } }
    end,

    calculate = function(self, card, context)
        if context.retrigger_joker_check and not context.retrigger_joker and context.other_card == card then
            return {
                repetitions = card.edition.extra.reps
            }
        end

        if context.repetition and context.cardarea == G.play and context.other_card == card then
            return {
                repetitions = card.edition.extra.reps
            }
        end

        if context.end_of_round and context.main_eval and SMODS.pseudorandom_probability(card, 'mngy_ghostly', card.edition.extra.prob, card.edition.extra.odds) then
            if SMODS.pseudorandom_probability(card, 'mngy_ghostly', 1, 2, nil, true) then
                SMODS.destroy_cards(card)
            else
                card:set_edition('e_negative')
            end
        end
    end,
}