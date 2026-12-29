SMODS.Sticker {
    key = 'limited',
    atlas = 'stickers',
    pos = { x = 0, y = 0 },
    needs_enable_flag = true,
    badge_colour = HEX('bdbdbd'),
    apply = function(self, card, val)
        SMODS.Sticker.apply(self, card, val)
        if card.ability[self.key] then card:set_cost() end
    end,
    should_apply = function(self, card, center, area, bypass_roll)
        local ret = SMODS.Sticker.should_apply(self, card, center, area, bypass_roll)
        if card.perishable or card.eternal then ret = false end
        return ret
    end
}
