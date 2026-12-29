SMODS.Sticker {
    key = 'fragile',
    atlas = 'stickers',
    pos = { x = 2, y = 0 },
    needs_enable_flag = true,
    badge_colour = HEX('a4a4a4'),
    should_apply = false,
    shatters = true,
    calculate = function(self, card, context)
        if context.setting_ability and context.other_card == card and not context.unchanged and not context.other_card:has_attribute('mngy_fossil') then
            SMODS.destroy_cards(card)
        end
    end,
}
