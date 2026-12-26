SMODS.Voucher {
    key = 'devils_deal',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = { 'v_mngy_sketchy_contract' },
    config = {
        extra = {
            bonuses = 1
        }
    },
    attributes = {
        'joker_slot',
        'consumable_slot',
        'hand_size',
        'hands'
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.bonuses } }
    end,

    locked_loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.c_ectoplasm
    end,

    redeem = function(self, card)
        G.jokers:change_size(-card.ability.extra.bonuses)
        G.consumeables:change_size(card.ability.extra.bonuses)
        G.hand:change_size(card.ability.extra.bonuses)
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.extra.bonuses
        ease_hands_played(card.ability.extra.bonuses)
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return G.GAME.mngy_ectos_used >= 2
        end
    end
}
