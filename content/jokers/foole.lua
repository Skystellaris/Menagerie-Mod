SMODS.Joker {
    key = 'foole',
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
    attributes = {
        'generation',
        'discard',
        'rank',
        'queen',
        'tarot'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_negative
        info_queue[#info_queue+1] = G.P_CENTERS.c_fool
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 12 and G.GAME.current_round.discards_used == 0 then
            return {
                message = localize('k_plus_tarot'),
                message_card = card,
                colour = G.C.SECONDARY_SET.Tarot,
                func = function()
                    G.E_MANAGER:add_event(Event({
                        trigger = 'before',
                        func = function()
                            SMODS.add_card({key = 'c_fool', edition = 'e_negative'})
                            return true;
                        end
                    }))
                end
            }
        end
    end
}
