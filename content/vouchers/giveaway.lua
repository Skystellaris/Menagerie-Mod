SMODS.Voucher {
    key = 'giveaway',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_exotic_attraction'},

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.v_mngy_freebie
    end,

    calculate = function(self, card, context)
        if context.mngy_freebie_drawn and not context.card.edition and context.card.ability.set ~= 'Enhanced' and not card.seal then
            local key = SMODS.poll_object({types = {not context.card.edition and 'Edition', context.card.ability.set ~= 'Enhanced' and 'Enhanced', not card.seal and 'Seal'}, guaranteed = true})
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
    end,
}
