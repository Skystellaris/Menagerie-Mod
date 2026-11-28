SMODS.Seal {
    key = 'green',
    atlas = 'enhancements',
    pos = { x = 6, y = 4 },
    badge_colour = HEX('4ab300'),
    config = {
        extra = {
            gain = 10,
        }
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.seal.extra.gain } }
    end,

    calculate = function(self, card, context)
        if context.stay_flipped and context.other_card == card and context.from_area == G.play and context.to_area == G.discard then
            card.ability.perma_bonus = card.ability.perma_bonus or 0
            card.ability.perma_bonus = card.ability.perma_bonus + card.ability.seal.extra.gain
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.CHIPS,
                modify = { to_area = G.deck }
            }
        end
    end,
}