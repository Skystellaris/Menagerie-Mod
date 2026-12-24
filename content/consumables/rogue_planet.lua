SMODS.Consumable {
    key = 'rogue_planet',
    set = 'Planet',
    atlas = 'consumables',
    pos = { x = 1, y = 1 },
    attributes = {
        'tag',
        'space'
    },
    cost = 3,

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_TAGS['tag_mngy_rogue']
    end,

    use = function(self, card, area, copier)
        SMODS.create_tag({key = 'tag_mngy_rogue'})
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.25,
            func = function()
                card:juice_up()
                return true;
            end
        }))
        delay(0.3)
    end,

    can_use = function(self, card)
        return true
    end,

    set_card_type_badge = function(self, card, badges)
        badges[#badges + 1] = create_badge(localize('k_planet_q'), get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
    end
}
