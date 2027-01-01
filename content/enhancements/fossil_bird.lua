SMODS.Enhancement {
    key = 'fossil_bird',
    atlas = 'stone_static',
    replace_base_card = true,
    no_rank = true,
    no_suit = true,
    always_scores = true,
    pos = { x = 2, y = 1 },
    config = {
        extra = {
            prob = 1,
            odds = 2
        }
    },
    attributes = {
        'generation',
        'tarot',
        'chance',
        'mngy_fossil'
    },

    loc_vars = function(self, info_queue, card)
        local num, den = SMODS.get_probability_vars(card, card.ability.extra.prob, card.ability.extra.odds)
        return { vars = { num, den } }
    end,

    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            if SMODS.pseudorandom_probability(card, 'mngy_bird_tarot', card.ability.extra.prob, card.ability.extra.odds) then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        SMODS.add_card({ set = 'Tarot' })
                        card:juice_up()
                        G.GAME.consumeable_buffer = 0
                        return true;
                    end
                }))
                return {
                    message = localize('k_plus_tarot'),
                    colour = G.C.SECONDARY_SET.Tarot
                }
            else
                return {
                    message = localize('k_nope_ex'),
                    colour = G.C.SECONDARY_SET.Tarot
                }
            end 
        end
    end,

    set_ability = function(self, card)
        card:add_sticker('mngy_fragile', true)
    end,

    in_pool = function() return false end
}