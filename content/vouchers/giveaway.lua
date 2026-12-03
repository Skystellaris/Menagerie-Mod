SMODS.Voucher {
    key = 'giveaway',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_exotic_attraction'},
    attributes = {
        'editions'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.v_mngy_freebie
    end,

    calculate = function(self, card, context)
        if context.mngy_freebie_drawn  then
            local key = Menagerie.get_random_card_modifier(card)
            if key then
                if G.P_SEALS[key] then
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            context.card:set_seal(key)
                            return true;
                        end
                    }))
                elseif G.P_CENTERS[key].set == 'Edition' then
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            context.card:set_edition(key)
                            return true;
                        end
                    }))
                elseif G.P_CENTERS[key].set == 'Enhanced' then
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            SMODS.calculate_effect({ message = localize('k_mngy_enhanced_ex'), }, context.card)
                            context.card:set_ability(G.P_CENTERS[key])
                            return true;
                        end
                    }))
                end
            end
        end
    end,
}
