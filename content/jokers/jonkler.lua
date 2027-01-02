SMODS.Joker {
    key = 'jonkler',
    atlas = 'placeholders',
    pos = { x = 0, y = 0 },
    rarity = 1,
    config = {
        extra = {
            xchips = 1.4
        }
    },
    attributes = {
        'xchips',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xchips } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                xchips = card.ability.extra.xchips
            }
        end
    end,
}