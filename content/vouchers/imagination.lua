SMODS.Voucher {
    key = 'imagination',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_sketch'},
    config = {
        extra = {
            limit = 1
        }
    },
    attributes = {
        'hands',
        'discard'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.limit } }
    end,

    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                SMODS.change_play_limit(card.ability.extra.limit)
                SMODS.change_discard_limit(card.ability.extra.limit)
                return true;
            end
        }))
    end
}