SMODS.Blind {
    key = 'luna',
    dollars = 5,
    mult = 2,
    boss = {
        min = 3
    },
    atlas = 'blind_placeholder',
    pos = { x = 0,  y = 0 },
    attributes = {
        'discard',
        'enhancements'
    },
    boss_colour = HEX('909090'),

    calculate = function(self, blind, context)
        if context.discard then
            if context.other_card.ability.set == 'Enhanced' then
                local _c = context.other_card
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.5,
                    func = function()
                        _c:set_ability(G.P_CENTERS.c_base)
                        _c:juice_up()
                        SMODS.juice_up_blind()
                        play_sound('tarot2')
                        blind.triggered = true
                        return true
                    end
                }))
                delay(0.5)
            end
        end
    end,
}
