SMODS.Challenge {
    key = 'error',
    rules = {
        custom = {
            { id = 'mngy_error' },
        }
    },
    jokers = {
        { id = 'j_mngy_malware' },
    },
    deck = {
        type = 'Challenge Deck'
    },
    
    calculate = function(self, context)
        if context.create_shop_card and context.set == 'Joker' then
            return {
                shop_create_flags = {
                    key = 'j_mngy_missing'
                }
            }
        end
    end
}
