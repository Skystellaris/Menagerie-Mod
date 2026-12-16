SMODS.Joker {
    key = 'mob_mentality',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 1,
    cost = 4,
    config = {
        extra = {
            prob = 1,
            odds = 2,
            retriggers = 1
        }
    },
    attributes = {
        'retrigger',
        'suit',
        'rank'
    },

    loc_vars = function(self, info_queue, card)
        local num, den = SMODS.get_probability_vars(card, card.ability.extra.prob, card.ability.extra.odds)
        return { vars = { num, den, card.ability.extra.retriggers } }
    end,

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            for i, v in ipairs(context.scoring_hand) do
                if v == context.other_card and i > 1 then
                    local prev_card = context.scoring_hand[i - 1]
                    if (prev_card:get_id() == context.other_card:get_id()) or prev_card:is_suit(context.other_card.base.suit) then
                        if SMODS.pseudorandom_probability(card, 'mngy_acceleration', card.ability.extra.prob, card.ability.extra.odds) then
                            return {
                                repetitions = card.ability.extra.retriggers
                            }
                        end
                    end
                end
            end
        end
    end,
}