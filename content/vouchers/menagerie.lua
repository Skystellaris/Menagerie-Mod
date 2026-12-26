SMODS.Voucher {
    key = 'menagerie',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_exotic_attraction'},
    attributes = {
        'rarity'
    },
    unlocked = false,

    calculate = function(self, card, context)
        if context.modify_weights and context.pool_types['Joker'] and context.args and context.args.append == 'sho' then
            for k, v in pairs(context.pool) do
                if G.P_CENTERS[k] and G.P_CENTERS[k].rarity == 3 then
                    v.weight = v.weight * 2
                end
            end
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'modify_jokers' then
            local rares = 0
            for _, v in pairs(G.jokers.cards) do
                if v:is_rarity('Rare') then rares = rares + 1 end
            end
            return rares >= 5
        end
    end
}
