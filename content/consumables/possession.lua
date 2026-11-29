SMODS.Consumable {
    key = 'possession',
    set = 'Spectral',
    atlas = 'placeholders',
    pos = { x = 2, y = 2 },
    attributes = {
        'modify_card',
        'edition'
    },
    cost = 4,

    use = function(self, card, area, copier)
        local valid_cards = {}
        for _, v in pairs(G.consumeables.cards) do
            if v ~= card and not v.edition then
                table.insert(valid_cards, v)
            end
        end
        local chosen_card = pseudorandom_element(G.consumeables.cards, 'mngy_possession')
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                chosen_card:set_edition('e_negative', true)
                card:juice_up(0.3, 0.5)
                return true;
            end
        }))
    end,

    can_use = function(self, card)
        if G.consumeables and #G.consumeables.cards > (card.area == G.consumeables and 1 or 0) then
            local can_use = false
            for _, v in pairs(G.consumeables.cards) do
                if v ~= card and not v.edition then
                    can_use = true
                    break
                end
            end
            return can_use
        end
    end
}
