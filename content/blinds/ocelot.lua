SMODS.Blind {
    key = 'ocelot',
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

    calculate = function(self, blind, context)
        if context.before then
            for i = 1, math.min(#context.full_hand, #G.deck.cards) do
                local x = 1
                local _c = pseudorandom_element(G.deck.cards, 'mngy_ocelot_'..x)
                while _c.mngy_marked_by_ocelot do
                    x = x + 1
                    _c = pseudorandom_element(G.deck.cards, 'mngy_ocelot_'..x)
                end
                _c.mngy_marked_by_ocelot = true
                blind.triggered = true
                draw_card(G.deck, G.discard, nil, nil, nil, _c)
                G.E_MANAGER:add_event(Event({
                    func = function()
                        _c.mngy_marked_by_ocelot = nil
                        SMODS.juice_up_blind()
                        return true;
                    end
                }))
            end
        end
    end,
}
