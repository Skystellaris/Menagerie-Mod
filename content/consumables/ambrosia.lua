SMODS.Consumable {
    key = 'ambrosia',
    set = 'Spectral',
    atlas = 'placeholders',
    pos = { x = 2, y = 2 },
    attributes = {
        'generation',
        'jokers'
    },
    cost = 4,

    use = function(self, card, area, copier)
        local edition = SMODS.poll_edition({key = 'mngy_ambrosia', guaranteed = true})
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('timpani')
                SMODS.add_card({set = 'Joker', attributes = {'food'}, edition = edition})
                card:juice_up(0.3, 0.5)
                return true;
            end
        }))
    end,

    can_use = function(self, card)
        return #G.jokers.cards < G.jokers.config.card_limit
    end
}
