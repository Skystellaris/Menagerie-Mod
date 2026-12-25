SMODS.Back {
    key = 'hollow',
    atlas = 'decks',
    pos = { x = 9, y = 1 },
    config = {
        extra = {
            multiplier = 3
        }
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.multiplier } }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.mngy_hollow = self.config.extra.multiplier - 1
                return true;
            end
        }))
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            for _, v in pairs(G.jokers.cards) do
                if v:has_attribute('mngy_empty_slot') then
                    return true
                end
            end
        end
    end
}