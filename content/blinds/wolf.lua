SMODS.Blind {
    key = 'wolf',
    dollars = 5,
    mult = 2,
    boss = {
        min = 1
    },
    atlas = 'blind_placeholder',
    pos = { x = 0,  y = 0 },
    attributes = {
        'hands'
    },
    boss_colour = HEX('909090'),

    loc_vars = function(self)
        local num, den = SMODS.get_probability_vars(self, 1, 2, 'mngy_wolf')
        return { vars = { num, den } }
    end,

    collection_loc_vars = function(self)
        return { vars = { 1, 2 }}
    end,

    calculate = function(self, blind, context)
        if context.pre_discard then
            if SMODS.pseudorandom_probability(blind, 'mngy_wolf', 1, 2) then
                G.GAME.mngy_wolf_triggered = true
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.5,
                    func = function()
                        SMODS.juice_up_blind()
                        play_sound('tarot2')
                        return true
                    end
                }))
            end
        end

        if context.stay_flipped and G.GAME.mngy_wolf_triggered and context.from_area == G.hand and context.to_area == G.discard then
            blind.triggered = true
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.mngy_wolf_triggered = nil
                    return true;
                end
            }))
            return {
                modify = { to_area = G.hand }
            }
        end
    end,
}
