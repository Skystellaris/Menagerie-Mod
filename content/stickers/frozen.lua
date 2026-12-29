SMODS.Sticker {
    key = 'frozen',
    atlas = 'stickers',
    pos = { x = 1, y = 0 },
    needs_enable_flag = true,
    badge_colour = HEX('889bf6'),
    calculate = function(self, card, context)
        if context.debuff_card and context.debuff_card == card and not context.debuff_card.ability.mngy_frozen_debuff and G.STATE ~= G.STATES.ROUND_EVAL then
            card.ability.mngy_frozen_debuff = true
            return {
                message = localize('k_disabled_ex'),
                debuff = true
            }
        end
    end,
}
