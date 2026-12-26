SMODS.Voucher {
    key = 'jackpot',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_rabbits_foot'},
    attributes = {
        'editions',
        'tarot'
    },
    -- unlocked = false, (Not currently possible due to no new editions just yet)

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.c_wheel_of_fortune
    end,

    check_for_unlock = function(self, args)
        if args.type == 'modify_jokers' then
            local editions = {}
            for _, v in pairs(G.playing_cards) do
                if v.edition then
                    editions[v.edition.key] = true
                end
            end
            return SMODS.table_size(editions) >= 5
        end
    end
}
