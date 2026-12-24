SMODS.Voucher {
    key = 'speedrun',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    config = {
        extra = {
            ante = 1
        }
    },
    attributes = {
        'skip',
        'ante'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.ante } }
    end,

    redeem = function(self, card)
        ease_ante(card.ability.extra.ante)
    end,

    calculate = function(self, card, context)
        if context.skip_blind then
            SMODS.create_tag({key = context.mngy_skip_tag.key})
        end
    end,
}