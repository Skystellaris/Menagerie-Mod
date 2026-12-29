SMODS.Stake {
    key = 'silver',
    atlas = 'stakes',
    pos = { x = 0, y = 0 },
    sticker_atlas = 'stickers',
    sticker_pos = { x = 0, y = 1 },
    unlocked_stake = 'gold',
    applied_stakes = { 'orange' },
    above_stake = 'orange',
    prefix_config = { applied_stakes = { mod = false }, above_stake = { mod = false } },
    modifiers = function()
        G.GAME.modifiers.enable_mngy_limited = true
    end,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = {set = 'Other', key = 'mngy_limited'}
    end,
}
