SMODS.Back {
    key = 'strata',
    atlas = 'placeholders',
    pos = { x = 4, y = 2 },

    calculate = function(self, back, context)
        if context.repetition and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_stone') then
            return {
                repetitions = 1
            }
        end

        if context.modify_weights and context.pool['c_tower'] then
            context.pool['c_tower'].weight = context.pool['c_tower'].weight * 2
        end
    end,
}
