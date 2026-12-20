SMODS.Back {
    key = 'null',
    atlas = 'decks',
    pos = { x = 2, y = 1 },
    unlocked = false,

    calculate = function(self, back, context)
        if context.fix_probability then
            return {
                numerator = 0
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
            return jokers_discovered >= 100
        end
    end
}
