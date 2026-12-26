SMODS.Voucher {
    key = 'world_record',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = { 'v_mngy_speedrun' },
    config = {
        extra = {
            joker_slots = 2
        }
    },
    attributes = {
        'joker_slots',
        'boss_blind'
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.joker_slots } }
    end,

    redeem = function(self, card)
        G.jokers:change_size(card.ability.extra.joker_slots)
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and card.ability.extra.primed and not card.ability.extra.triggered then
            card.ability.extra.primed = false
            card.ability.extra.triggered = true
            G.jokers:change_size(-card.ability.extra.joker_slots)
        end

        if context.setting_blind and context.blind.boss and context.blind.boss.showdown then
            card.ability.extra.primed = true
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return G.GAME.round <= 10
        end
    end
}