SMODS.Back {
    key = 'cookie',
    atlas = 'decks',
    pos = { x = 3, y = 1 },
    config = {
        extra = {
            dollars = 1
        }
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.dollars } }
    end,

    calculate = function(self, back, context)
        if context.using_consumeable then
            return {
                dollars = self.config.extra.dollars
            }
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'discover_amount' then
            local jokers_discovered = 0
            for _, v in pairs(G.P_CENTERS) do
                if v.original_mod and v.original_mod.id == 'Menagerie' and v.set == 'Joker' and v.discovered then
                    jokers_discovered = jokers_discovered + 1
                end
            end
            return jokers_discovered >= 50
        end
    end
}
