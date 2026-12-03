SMODS.Blind {
    key = 'sol',
    dollars = 5,
    mult = 2,
    boss = {
        min = 4
    },
    atlas = 'blind_placeholder',
    pos = { x = 0,  y = 0 },
    attributes = {
        'hands',
        'enhancements'
    },
    boss_colour = HEX('909090'),

    after_scoring = function(self)
        local triggered = false
        for k, v in ipairs(G.play.cards) do
            triggered = true
            if v.ability.set == 'Enhanced' then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.5,
                    func = function()
                        v:set_ability(G.P_CENTERS.c_base)
                        v:juice_up()
                        SMODS.juice_up_blind()
                        play_sound('tarot2')
                        self.triggered = true
                        return true
                    end
                }))
            end
        end
        if triggered then
            delay(0.5)
        end
    end
}
