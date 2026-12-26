SMODS.Joker {
    key = '3d_glasses',
    atlas = 'jokers_uncommon',
    pos = { x = 8, y = 1 },
    rarity = 3,
    cost = 8,
    config = {
        extra = {
            repetitions = 1,
        }
    },
    attributes = {
        'retrigger',
        'editions'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_holo
        info_queue[#info_queue+1] = G.P_CENTERS.e_foil
        return { vars = { card.ability.extra.repetitions } }
    end,

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play then
            if context.other_card.edition and (context.other_card.edition.holo or context.other_card.edition.foil) then
                local reps = card.ability.extra.repetitions
                local foil, holo = false, false
                for _, v in pairs(context.scoring_hand) do
                    if v.edition then
                        if v.edition.holo then holo = true end
                        if v.edition.foil then foil = true end
                        if foil and holo then
                            reps = reps * 2
                            break
                        end
                    end
                end
                return {
                    repetitions = reps
                }
            end
        end
    end,
}