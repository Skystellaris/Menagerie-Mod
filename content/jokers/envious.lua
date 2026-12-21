SMODS.Joker {
    key = 'envious',
    effect = 'Suit Mult',
    atlas = 'jokers_common',
    pos = { x = 3, y = 1 },
    rarity = 1,
    cost = 6,
    config = {
        extra = {
            s_mult = 5,
            suit = 'mngy_Shields'
        }
    },
    attributes = {
        'suit',
        'mngy_shilds',
        'mult'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.s_mult, localize(card.ability.extra.suit, 'suits_singular') } }
    end,

    in_pool = function(self, args)
        return Menagerie.deck_has_shields()
    end,

    check_for_unlock = function(self, args)
        return args.type == 'modify_deck' and Menagerie.deck_has_shields()
    end
}