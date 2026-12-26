SMODS.Back {
    key = 'dragon_scale',
    atlas = 'placeholders',
    pos = { x = 4, y = 2 },
    config = {
        vouchers = {
            'v_mngy_exotic_attraction',
            'v_mngy_menagerie'
        }
    },
    unlocked = false,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return G.GAME.selected_back_key.key == 'b_mngy_loaned'
        end
    end
}