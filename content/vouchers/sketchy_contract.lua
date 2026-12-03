SMODS.Voucher {
    key = 'sketchy_contract',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    config = {
        extra = {
            goal = 3,
            rounds = 0,
            joker_slots = 1
        }
    },
    attributes = {
        'joker_slots',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.joker_slots, card.ability.extra.goal } }
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and card.ability.extra.rounds < card.ability.extra.goal then
            card.ability.extra.rounds = card.ability.extra.rounds + 1
            if card.ability.extra.rounds >= card.ability.extra.goal then
                G.jokers:change_size(-card.ability.extra.joker_slots)
            end
        end
    end,

    redeem = function(self, card)
        G.jokers:change_size(card.ability.extra.joker_slots)
    end
}