SMODS.Consumable {
    key = 'makemake',
    set = 'Planet',
    atlas = 'placeholders',
    pos = { x = 0, y = 2 },
    attributes = {
        'hand_level',
        'space'
    },
    cost = 3,

    use = function(self, card, area, copier)
        G.GAME.mngy_makemake_levels = G.GAME.mngy_makemake_levels + 1
    end,

    can_use = function(self, card)
        return true
    end,

    set_card_type_badge = function(self, card, badges)
        badges[#badges + 1] = create_badge(localize('k_planet_q'), get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
    end
}
