SMODS.Enhancement {
    key = 'fossil_helix',
    atlas = 'stone_static',
    replace_base_card = true,
    no_rank = true,
    no_suit = true,
    always_scores = true,
    pos = { x = 1, y = 1 },
    config = {
        p_dollars = 3,
        h_dollars = 1
    },
    attributes = {
        'economy',
        'mngy_fossil'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.p_dollars, card.ability.h_dollars } }
    end,

    set_ability = function(self, card)
        card:add_sticker('mngy_fragile', true)
    end,

    in_pool = function() return false end
}