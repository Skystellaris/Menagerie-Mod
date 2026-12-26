SMODS.Back {
    key = 'stranded',
    atlas = 'placeholders',
    pos = { x = 4, y = 2 },
    unlocked = false,

    calculate = function(self, back, context)
        if context.joker_type_destroyed then
            G.GAME.banned_keys[context.card.config.center_key] = true
            return {
                message = localize('k_mngy_banished_ex')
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
            return jokers_discovered >= 20
        end
    end
}
