SMODS.Voucher {
    key = 'jackpot',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_rabbits_foot'},
    attributes = {
        'editions',
        'tarot'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.c_wheel_of_fortune
    end,
}
