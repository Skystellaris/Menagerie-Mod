SMODS.Blind {
    key = 'split',
    dollars = 5,
    mult = 2,
    boss = {
        min = 4
    },
    atlas = 'blind_placeholder',
    pos = { x = 0,  y = 0 },
    attributes = {
        'discard',
        'hands'
    },
    boss_colour = HEX('909090'),

    calculate = function(self, blind, context)
        if context.pre_discard and G.GAME.current_round.hands_left > 0 then
            blind.triggered = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.juice_up_blind()
                    play_sound('tarot2')
                    ease_hands_played(-1, true)
                    if G.GAME.current_round.hands_left < 1 then
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                G.E_MANAGER:add_event(Event({
                                    func = function()
                                        end_round()
                                        return true;
                                    end
                                }))
                                return true;
                            end
                        }))
                    end
                    return true;
                end
            }))
        end

        if context.before and G.GAME.current_round.discards_left > 0 then
            blind.triggered = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.juice_up_blind()
                    play_sound('tarot2')
                    ease_discard(-1, true)
                    return true;
                end
            }))
        end
    end,
}
