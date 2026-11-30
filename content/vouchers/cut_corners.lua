SMODS.Voucher {
    key = 'cut_corners',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = { 'v_mngy_shortcut' },

    calculate = function(self, card, context)
        if context.skip_blind and context.mngy_skipped_round == 'Big' then
            G.GAME.blind_on_deck = 'Big'
            G.GAME.mngy_suppress_skip_trigger = true
            G.GAME.mngy_forced_blind_key = context.skipped_blind
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.FUNCS.select_blind(G.blind_select_opts.big)
                    G.GAME.mngy_suppress_skip_trigger = nil
                    return true;
                end
            }))
        end
    end,
}
