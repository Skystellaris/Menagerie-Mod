SMODS.Back {
    key = 'battle',
    atlas = 'decks',
    pos = { x = 0, y = 1 },
    config = {
        discards = -3
    },
    initial_deck = {
        suits = {
            'Clubs',
            'mngy_Shields'
        },
    },
    include_shields = true,
    unlocked = false,

    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.discards } }
    end,

    check_for_unlock = function(self, args)
        if args.type == 'modify_deck' then
            local ranks = {}
            for _, v in pairs(G.playing_cards) do
                if v.base.suit == 'mngy_Shields' then
                    ranks[v.base.id..''] = true
                end
            end
            return SMODS.table_size(ranks) >= #SMODS.Rank.obj_buffer
        end
    end
}