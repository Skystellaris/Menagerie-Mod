SMODS.Joker {
    key = 'bright_geode',
    atlas = 'placeholders',
    pos = { x = 1, y = 0},
    rarity = 2,
    cost = 7,
    config = {
        extra = {
            prob = 1,
            odds = 2,
        }
    },
    attributes = {
        'suit',
        'mngy_shields',
        'chance',
        'mngy_suit_rock'
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        local num, den = SMODS.get_probability_vars(card, card.ability.extra.prob, card.ability.extra.odds)
        return { vars = { num, den } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card:is_suit("mngy_Shields") and SMODS.pseudorandom_probability(card, 'mngy_geode', card.ability.extra.prob, card.ability.extra.odds) and not context.other_card.mngy_geode_trigger then
            local _c = context.other_card
            local passed_context = context
            local old_area = context.cardarea
            passed_context.cardarea = G.play
            _c.mngy_geode_trigger = true
            SMODS.score_card(_c, passed_context)
            passed_context.cardarea = old_area
            G.E_MANAGER:add_event(Event({
                func = function()
                    _c.mngy_geode_trigger = false
                    return true;
                end
            }))
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'modify_deck' then
            local count = 0
            for _, v in pairs(G.playing_cards) do
                if v.base.suit == 'mngy_Shields' then
                    count = count + 1
                end
            end
            return count >= 20
        end
    end
}