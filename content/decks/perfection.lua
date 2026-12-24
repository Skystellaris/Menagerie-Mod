SMODS.Back {
    key = 'perfection',
    atlas = 'decks',
    pos = { x = 5, y = 1 },
    config = {
        hands = -3,
        discards = -2
    },
    include_shields = true,
    unlocked = false,

    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.hands, self.config.discards } }
    end,

    apply = function(self, back)
        local available_suits = {}
        for _, v in pairs(SMODS.Suits) do
            if SMODS.add_to_pool(v, {initial_deck = true, suit = v.key}) then
                table.insert(available_suits, v.key)
            end
        end

        local chosen_suit = pseudorandom_element(available_suits)

        G.GAME.selected_back_key.initial_deck = {
            suits = { chosen_suit }
        }
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win_stake' then
            local highest_win, lowest_win = get_deck_win_stake(nil)
            if highest_win >= G.P_STAKES["stake_gold"].stake_level then
                return true
            end
        end
    end
}