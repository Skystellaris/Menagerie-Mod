SMODS.Joker {
    key = 'stanczyk',
    atlas = 'placeholders',
    pos = { x = 3,  y = 0 },
    -- soul_pos = { x = 0, y = 0 },
    rarity = 4,
    cost = 20,
    unlocked = false,
    unlock_condition = {
        type = '',
        extra = '',
        hidden = true
    },
    config = {
        extra = {
            reps = 2
        }
    },
    attributes = {
        'retrigger',
        'rank',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.reps } }
    end,

    calculate = function(self, card, context)
        if context.repetition and not context.other_card:is_face() then
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.extra.reps,
            }
        end
    end
}
