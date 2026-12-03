SMODS.Joker {
    key = 'jeanie',
    atlas = 'placeholders',
    pos = { x = 0, y = 0},
    rarity = 1,
    cost = 5,
    config = {
        extra = {
            chips = 51,
            mult = 15,
            money = 5
        }
    },
    attributes = {
        'hands',
        'chips',
        'mult',
        'economy'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, card.ability.extra.mult,  card.ability.extra.money } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            if G.GAME.current_round.hands_played == 2 then
                return {
                    dollars = card.ability.extra.money,
                }
            elseif G.GAME.current_round.hands_played == 1 then
                return {
                    mult = card.ability.extra.mult
                }
            elseif G.GAME.current_round.hands_played == 0 then
                return {
                    chips = card.ability.extra.chips
                }
            end
        end
    end
}
