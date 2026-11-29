SMODS.Joker {
    key = 'fashionista',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 7,
    attributes = {
        'edition',
        'passive'
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.e_foil
    end,

    add_to_deck = function(self, card, from_debuff)
        local valid_jokers = { card }

        for _, v in pairs(G.jokers.cards) do
            if not v.edition then
                table.insert(valid_jokers, v)
            end
        end

        local card_to_affect = pseudorandom_element(valid_jokers, 'mngy_fashionista')

        card_to_affect:set_edition('e_foil')
    end,
}