SMODS.Joker {
    key = 'flower_patch',
    atlas = 'placeholders',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 4,
    config = {
        extra = {
            mult = 17
        }
    },
    attributes = {
        'mult',
        'suit',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            local suits = {}
            local wild = false

            for i, v in pairs (context.scoring_hand) do
                suits[v.base.suit] = true
                if SMODS.has_any_suit(v) then
                    wild = true
                end
            end

            if SMODS.table_size(suits) >= 3 or wild then
                return {
                    mult = card.ability.extra.mult
                }
            end
        end
    end,
}