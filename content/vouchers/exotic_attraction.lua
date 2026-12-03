SMODS.Voucher {
    key = 'exotic_attraction',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    attributes = {
        'rarity'
    },

    calculate = function(self, card, context)
        if context.modify_weights and context.pool_types['Joker'] and context.args and context.args.append == 'sho' then
            for k, v in pairs(context.pool) do
                if G.P_CENTERS[k] and G.P_CENTERS[k].rarity == 1 then
                    v.weight = v.weight / 2
                end
            end
        end
    end,
}