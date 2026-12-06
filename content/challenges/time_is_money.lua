SMODS.Challenge {
    key = 'time_is_money',
    rules = {
        custom = {
            { id = 'mngy_no_win_ante' },
            { id = 'mngy_money_goal', value = 1000 }
        }
    },
    jokers = {},
    deck = {
        type = 'Challenge Deck'
    },
    calculate = function(self, context)
        if context.money_altered and G.GAME.dollars >= G.GAME.modifiers.mngy_money_goal then
            G.E_MANAGER:add_event(Event({
                trigger = 'immediate',
                blocking = false,
                blockable = false,
                func = (function()
                    if G.STATE ~= G.STATES.HAND_PLAYED then
                        win_game()
                        G.GAME.won = true
                        return true
                    end
                end)
            }))
        end
    end
}
