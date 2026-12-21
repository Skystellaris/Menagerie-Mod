SMODS.Joker {
    key = 'straight_man',
    atlas = 'placeholders',
    pos = { x = 2,  y = 0 },
    rarity = 3,
    cost = 8,
    config = {
        extra = {
            xmult = 2.5,
        }
    },
    attributes = {
        'rank',
        'two',
        'three',
        'four',
        'five',
        'hand_type',
        'xmult'
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,

    locked_loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.j_hack
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and next(context.poker_hands['Straight'])
        and (context.other_card:get_id() == 2 or context.other_card:get_id() == 3 or context.other_card:get_id() == 4 or context.other_card:get_id() == 5) then
            return {
                xmult = card.ability.extra.xmult
            }
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return next(SMODS.find_card('j_hack'))
        end
    end
}
