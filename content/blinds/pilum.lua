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
    atlas = 'blinds',
    pos = { x = 0,  y = 6 },
    attributes = {
        'suit',
        'mngy_shields',
    },
    boss_colour = HEX('7c12ba'),

    in_pool = function(self, args)
        return Menagerie.deck_has_shields()
    end
}
