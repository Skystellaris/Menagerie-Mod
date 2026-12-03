SMODS.Voucher {
    key = 'tech_upgrade',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    attributes = {
        'editions',
        'enhancements',
        'seals'
    },

    calculate = function(self, card, context)
        if context.modify_booster_card and SMODS.is_playing_card(context.card) and not G.GAME.used_vouchers['v_mngy_overcharge'] then
            if not context.card.seal and context.card.ability.set ~= 'Enhanced' and not context.card.edition then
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
    end,
}
