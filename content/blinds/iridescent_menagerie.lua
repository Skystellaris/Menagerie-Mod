SMODS.Blind {
    key = 'iridescent_menagerie',
    dollars = 8,
    mult = 2,
    boss = {
        showdown = true
    },
    atlas = 'blind_placeholder',
    pos = { x = 0,  y = 0 },
    attributes = {
        'suit',
    },
    boss_colour = HEX('909090'),

    debuff_hand = function(self, cards, hand, handname, check)
        local unique_suits = {}
        for _, v in pairs(cards) do
            if not SMODS.has_no_suit(v) then
                if SMODS.has_any_suit(v) then return false
                else
                    unique_suits[v.base.suit] = v.base.suit
                end
            end
        end
        return not (SMODS.table_size(unique_suits) >= 3)
    end
}
