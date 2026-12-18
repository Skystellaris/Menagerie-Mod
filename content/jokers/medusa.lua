SMODS.Joker {
    key = 'medusa',
    atlas = 'placeholders',
    pos = { x = 2,  y = 0 },
    rarity = 3,
    cost = 7,
    config = {
        extra = {
            xmult = 1,
            gain = 0.2
        }
    },
    attributes = {
        'face',
        'xmult',
        'scaling',
        'enhancement'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_stone
        return { vars = { card.ability.extra.gain, card.ability.extra.xmult } }
    end,

    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            local faces = 0
            for _, v in ipairs(context.scoring_hand) do
                if v:is_face() then
                    faces = faces + 1
                    v:set_ability(G.P_CENTERS.m_stone)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            v:juice_up()
                            return true
                        end
                    }))
                end
            end
            if faces > 0 then
                SMODS.scale_card(card, {
                    ref_table = card.ability.extra,
                    ref_value = "xmult",
                    scalar_value = "gain",
                    scalar_factor = faces,
                    scaling_message = {
                        message = localize('k_mngy_stone')
                    }
                })
            end
        end

        if context.joker_main then
            return {
                xmult = card.ability.extra.xmult
            }
        end
    end
}
