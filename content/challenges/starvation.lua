SMODS.Challenge {
    key = 'starvation',
    rules = {
        custom = {
            { id = 'mngy_only_food' },
            { id = 'mngy_perishable_food' },
            { id = 'mngy_fast_food' },
        }
    },
    deck = {
        type = 'Challenge Deck'
    },

    calculate = function(self, context)
        if context.scaling_card and context.operation == '-' and context.card:has_attribute('food') then
            return {
                override_scalar = context.scalar * 2,
                message = localize('k_mxms_preserved_ex')
            }
        end
    end
}
