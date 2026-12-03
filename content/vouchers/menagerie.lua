SMODS.Voucher {
    key = 'menagerie',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_exotic_attraction'},
    attributes = {
        'rarity'
    },

    calculate = function(self, card, context)
        if context.modify_weights and context.pool_types['Joker'] and context.args and context.args.append == 'sho' then
            for k, v in pairs(context.pool) do
                if G.P_CENTERS[k] and G.P_CENTERS[k].rarity == 3 then
                    v.weight = v.weight * 2
                end
            end
        end
    end,
}
