SMODS.Tag {
    key = 'rogue',
    min_ante = 2,
    atlas = 'tags',
    pos = { x = 0, y = 2 },
    attributes = {
        'hand_level',
        'hands',
        'discard'
    },

    apply = function(self, tag, context)
        if context.type == 'mngy_pre_discard' or context.type == 'mngy_before' then
            local handname = G.FUNCS.get_poker_hand_info(context.cards)
            SMODS.upgrade_poker_hands({ hands = {handname}, from = tag, level_up = 1 })
            tag:yep('+', G.C.MONEY, function() return true end)
            tag.triggered = true
            return true
        end
    end,

    in_pool = function(self, args)
        return false
    end
}