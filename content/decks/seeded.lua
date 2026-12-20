SMODS.Back {
    key = 'seeded',
    atlas = 'decks',
    pos = { x = 7, y = 1 },
    unlocked = false,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.hand:change_size(G.jokers.config.card_limit)
                G.GAME.mngy_seeded = true
                return true;
            end
        }))
    end,

    check_for_unlock = function(self, args)
        if args.type == 'min_hand_size' and G.hand and G.hand.config.card_limits.total_slots >= 12 then
            return true
        end
    end
}