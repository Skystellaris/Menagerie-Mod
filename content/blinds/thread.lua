SMODS.Blind {
    key = 'thread',
    dollars = 5,
    mult = 2,
    boss = {
        min = 4
    },
    atlas = 'blind_placeholder',
    pos = { x = 0,  y = 0 },
    attributes = {
        'discard',
        'destroy_cards'
    },
    boss_colour = HEX('909090'),

    calculate = function(self, blind, context)
        if context.pre_discard then
            local cards_to_destroy = {}
            for i = 1, math.min(#context.full_hand, #G.deck.cards) do
                local x = 1
                local _c = pseudorandom_element(G.deck.cards, 'mngy_thread_'..x)
                while _c.mngy_marked_by_thread do
                    x = x + 1
                    _c = pseudorandom_element(G.deck.cards, 'mngy_thread_'..x)
                end
                _c.mngy_marked_by_thread = true
                table.insert(cards_to_destroy, _c)
            end
            SMODS.destroy_cards(cards_to_destroy)
            blind.triggered = true
        end
    end,
}
