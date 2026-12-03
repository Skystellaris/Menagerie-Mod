SMODS.Blind {
    key = 'pilum',
    dollars = 5,
    mult = 2,
    debuff = {
        suit = 'mngy_Shields'
    },
    boss = {
        min = 1
    },
    atlas = 'blind_placeholder',
    pos = { x = 0,  y = 0 },
    attributes = {
        'suit',
        'mngy_shields',
    },
    boss_colour = HEX('909090'),

    in_pool = function(self, args)
        return Menagerie.deck_has_shields()
    end
}
