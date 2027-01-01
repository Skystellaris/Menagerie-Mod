SMODS.Joker {
    key = 'ancestral',
    atlas = 'placeholders',
    pos = { x = 1, y = 0},
    rarity = 2,
    cost = 7,
    config = {
        extra = {
            mult_bonus = 1
        }
    },
    attributes = {
        'modify_card',
        'mult',
        'perma_bonus'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult_bonus } }
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and #G.deck.cards > 0 then
            for _, v in pairs(G.deck.cards) do
                v.ability.perma_mult = v.ability.perma_mult or 0
                v.ability.perma_mult = v.ability.perma_mult + card.ability.extra.mult_bonus
            end

            G.E_MANAGER:add_event(Event({
                func = function()
                    G.deck.cards[1]:juice_up()
                    return true;
                end
            }))
            return {
                message = localize('k_upgrade_ex')
            }
        end
    end,
}