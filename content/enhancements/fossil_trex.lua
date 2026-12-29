SMODS.Enhancement {
    key = 'fossil_trex',
    atlas = 'stone_static',
    replace_base_card = true,
    no_rank = true,
    no_suit = true,
    always_scores = true,
    pos = { x = 0, y = 1 },
    config = {
        x_mult = 2
    },
    attributes = {
        'xmult',
        'mngy_fossil'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.x_mult } }
    end,

    set_ability = function(self, card)
        card:add_sticker('mngy_fragile', true)
    end,

    in_pool = function() return false end
}