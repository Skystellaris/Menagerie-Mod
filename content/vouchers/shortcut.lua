SMODS.Voucher {
    key = 'shortcut',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    attributes = {
        'skip',
        'shop'
    },

    calculate = function(self, card, context)
        if context.skip_blind and context.mngy_skipped_round == 'Small' then
            G.GAME.mngy_suppress_skip_trigger = true
            Menagerie.force_shop()
        end
    end,
}
