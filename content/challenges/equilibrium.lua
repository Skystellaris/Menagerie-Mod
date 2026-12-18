SMODS.Challenge {
    key = 'equilibrium',
    rules = {
        modifiers = {
            { id = 'joker_slots', value = 4 },
            { id = 'consumable_slots', value = 4 },
            { id = 'hand_size', value = 4 },
            { id = 'hands', value = 4 },
            { id = 'discards', value = 4 },
        },
        custom = {
            { id = 'mngy_balance' }
        }
    },
    deck = {
        type = 'Challenge Deck',
    },

    calculate = function(self, context)
        if context.final_scoring_step then
            return {
                balance = true
            }
        end
    end,
}
