SMODS.Joker {
    key = 'balancing_act',
    atlas = 'placeholders',
    pos = { x = 1, y = 0},
    rarity = 2,
    cost = 8,
    attributes = {
        'hand_type',
        'balance'
    },
    unlocked = false,

    calculate = function(self, card, context)
        if context.final_scoring_step and context.scoring_name == 'Two Pair' then
            return {
                balance = true
            }
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            for k, v in pairs(G.GAME.hands) do
                if not k == 'Two Pair' and v.played >= G.GAME.hands['Two Pair'] then
                    return false
                end
            end
            return true
        end
    end
}