SMODS.Joker {
    key = 'stargazing',
    atlas = 'placeholders',
    pos = { x = 1, y = 0},
    rarity = 2,
    cost = 6,
    attributes = {
        'enhancement',
        'passive'
    },
    blueprint_compat = false,
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_mngy_aurora
    end,

    locked_loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_mngy_aurora
    end,

    check_for_unlock = function(self, args)
        return args.type == 'mngy_aurora_value' and args.amt >= 2
    end
}