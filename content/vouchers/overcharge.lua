SMODS.Voucher {
    key = 'overcharge',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = { 'v_mngy_tech_upgrade' },
    attributes = {
        'editions',
        'enhancements',
        'seals'
    },
    unlocked = false,

    calculate = function(self, card, context)
        if context.modify_booster_card and SMODS.is_playing_card(context.card) then
            local modifiers_to_add = 2
            if context.card.seal then
                modifiers_to_add = modifiers_to_add - 1
            end
            if context.card.ability.set ~= 'Enhanced' then
                modifiers_to_add = modifiers_to_add - 1
            end
            if not context.card.edition then
                modifiers_to_add = modifiers_to_add - 1
            end
            if modifiers_to_add > 0 then
                for i = 1, modifiers_to_add do
                    local key = Menagerie.get_random_card_modifier(card)
                    if key then
                        if G.P_SEALS[key] then
                            context.card:set_seal(key)
                        elseif G.P_CENTERS[key].set == 'Edition' then
                            context.card:set_edition(key)
                        elseif G.P_CENTERS[key].set == 'Enhanced' then
                            context.card:set_ability(G.P_CENTERS[key])
                        end
                    end
                end
            end
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            for _, v in pairs(G.playing_cards) do
                if v.edition and v.seal and v.ability.set == 'Enhanced' then
                    return true
                end
            end
            return false
        end
    end
}
