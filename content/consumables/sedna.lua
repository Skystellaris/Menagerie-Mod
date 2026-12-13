SMODS.Consumable {
    key = 'sedna',
    set = 'Planet',
    atlas = 'placeholders',
    pos = { x = 0, y = 2 },
    attributes = {
        'hand_level',
        'space'
    },
    cost = 3,

    loc_vars = function(self, info_queue, card)
        local lowest_level
        for k, v in pairs(G.GAME.hands) do
            if SMODS.is_poker_hand_visible(k) then
                if not lowest_level or lowest_level > v.level then
                    lowest_level = v.level
                end
            end
        end

        local _handname, _played, _order = 'High Card', -1, 100
        for k, v in pairs(G.GAME.hands) do
            if v.played > _played or (v.played == _played and _order > v.order) then
                _played = v.played
                _handname = k
            end
        end

        return {
            vars = {
                G.GAME.hands[_handname].level,
                localize(_handname, 'poker_hands'),
                G.GAME.hands[_handname].l_mult * lowest_level,
                G.GAME.hands[_handname].l_chips * lowest_level,
                colours = { (G.GAME.hands[_handname].level == 1 and G.C.UI.TEXT_DARK or G.C.HAND_LEVELS[math.min(7, G.GAME.hands[_handname].level)]) }
            }
        }
    end,

    use = function(self, card, area, copier)
        local lowest_level
        local lowest_hand
        for k, v in pairs(G.GAME.hands) do
            if SMODS.is_poker_hand_visible(k) then
                if v.level > 1 and (not lowest_level or lowest_level > v.level) then
                    lowest_level = v.level
                    lowest_hand = k
                end
            end
        end
        if lowest_hand then
            SMODS.upgrade_poker_hands({ hands = {lowest_hand}, level_up = -1, from = card })

            local _handname, _played, _order = 'High Card', -1, 100
            for k, v in pairs(G.GAME.hands) do
                if v.played > _played or (v.played == _played and _order > v.order) then
                    _played = v.played
                    _handname = k
                end
            end
            SMODS.upgrade_poker_hands({ hands = {_handname}, level_up = 1, from = card })
        end
    end,

    can_use = function(self, card)
        local lowest_level
        local lowest_hand
        for k, v in pairs(G.GAME.hands) do
            if SMODS.is_poker_hand_visible(k) then
                if v.level > 1 and (not lowest_level or lowest_level > v.level) then
                    lowest_level = v.level
                    lowest_hand = k
                end
            end
        end
        return lowest_hand
    end,

    set_card_type_badge = function(self, card, badges)
        badges[#badges + 1] = create_badge(localize('k_dwarf_planet'),
            get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
    end
}
