SMODS.Consumable {
    key = 'spectrometer',
    set = 'Spectral',
    atlas = 'placeholders',
    pos = { x = 2, y = 2 },
    config = { max_highlighted = 1 },
    attributes = {
        'destroy_card',
        'rank'
    },
    cost = 4,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.max_highlighted } }
    end,

    use = function(self, card, area, copier)
        local selected_card = G.hand.highlighted[1]
        local cards_this_rank = {}
        for _, v in pairs(G.playing_cards) do
            if v:get_id() == selected_card:get_id() then
                table.insert(cards_this_rank, v)
            end
        end
        SMODS.destroy_cards(cards_this_rank)
    end,

    can_use = function(self, card)
        return G.hand and #G.hand.highlighted <= card.ability.max_highlighted and #G.hand.highlighted > 0 and not SMODS.has_no_rank(G.hand.highlighted[1])
    end
}
