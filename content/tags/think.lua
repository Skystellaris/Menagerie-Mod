SMODS.Tag {
    key = 'think',
    min_ante = 2,
    atlas = 'tag_placeholder',
    pos = { x = 0, y = 0 },
    attributes = {
        'generation',
        'joker'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.j_brainstorm
        info_queue[#info_queue + 1] = G.P_CENTERS.j_mngy_inspiration
    end,

    apply = function(self, tag, context)
        if context.type == 'store_joker_create' then
            local chosen_key = pseudorandom_element({'j_brainstorm', 'j_mngy_inspiration'}, 'mngy_think')
            local card = SMODS.create_card {
                key = chosen_key,
                area = context.area
            }
            if chosen_key == 'j_brainstorm' then
                card:set_perishable(true)
            end
            create_shop_card_ui(card, 'Joker', context.area)
            card.states.visible = false
            tag:yep('+', G.C.RED, function()
                card:start_materialize()
                return true
            end)
            tag.triggered = true
            return card
        end
    end
}