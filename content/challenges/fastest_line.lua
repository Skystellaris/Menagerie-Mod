SMODS.Challenge {
    key = 'fastest_line',
    rules = {
        custom = {
            { id = 'mngy_only_straights' },
        }
    },
    deck = {
        type = 'Challenge Deck'
    },

    calculate = function(self, context)
        if context.debuff_hand and not next(context.poker_hands['Straight']) then
            return {
                debuff = true,
                debuff_text = localize('b_mngy_only_straights')
            }
        end
    end
}
