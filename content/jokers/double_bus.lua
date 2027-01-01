SMODS.Joker {
    key = 'double_bus',
    atlas = 'placeholders',
    pos = { x = 0, y = 0},
    rarity = 1,
    cost = 5,
    config = {
        extra = {
            dollars = 1
        }
    },
    attributes = {
        'economy',
        'rank',
        'two'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars, card.ability.extra.dollars * (2 ^ (G.GAME.mngy_double_downs_this_ante or 0)) } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card:get_id() == 2 then
            return {
                dollars = card.ability.extra.dollars * (2 ^ (G.GAME.mngy_double_downs_this_ante or 0))
            }
        end

        if context.setting_blind and G.mngy_double_down then
            return {
                message = localize('k_upgrade_ex')
            }
        end

        if context.ante_change and context.ante_end and not context.blueprint then
            return {
                message = localize('k_reset')
            }
        end
    end,
}