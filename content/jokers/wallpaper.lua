SMODS.Joker {
    key = 'wallpaper',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 1,
    blueprint_compat = false,
    config = {
        card_limit = 1,
        extra = {
            mult = 1
        }
    },
    attributes = {
        'joker_slot',
        'mngy_empty_slot'
    },
    weight = 10,

    no_collection = function(self, args) return not self.discovered end,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                mult = card.ability.extra.mult
            }
        end
    end,

    -- TODO: Variant sprites on spawn

    in_pool = function(self, args)
        return next(SMODS.find_card('j_mngy_backrooms')), { allow_duplicates = true }
    end,
}