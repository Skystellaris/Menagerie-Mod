SMODS.Joker {
    key = 'paleontologist',
    atlas = 'placeholders',
    pos = { x = 2, y = 0},
    rarity = 3,
    cost = 7,
    attributes = {
        'enhancement',
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.m_stone
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_stone') then
            if context.other_card.ability.extra.result ~= 'fossil' and context.other_card.ability.extra.result ~= 'fossil_edition' then
                context.other_card.ability.extra.result = 'fossil'
                local key = SMODS.poll_object({ pool = {{name = 'm_mngy_fossil_trex', weight = 1}, {name = 'm_mngy_fossil_helix', weight = 1}, {name = 'm_mngy_fossil_bird', weight = 1}}, append = 'mngy_stone_create' })
                context.other_card.ability.extra.result_sprite = key
            end

            G.E_MANAGER:add_event(Event({
                func = function()
                    card:juice_up()
                    return true;
                end
            }))
            Menagerie.excavate_card(context.other_card)
            return nil, true
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'hand_contents' then
            local fossils = {}
            for _, v in pairs(args.cards) do
                if v:has_attribute('mngy_fossil') then
                    fossils[v:get_key()] = true
                end
            end
            return SMODS.table_size(fossils) >= 3
        end
    end
}