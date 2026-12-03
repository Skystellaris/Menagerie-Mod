SMODS.Consumable {
    key = 'white_hole',
    set = 'Spectral',
    atlas = 'placeholders',
    pos = { x = 2, y = 2 },
    hidden = true,
    soul_set = 'Planet',
    attributes = {
        'hand_level',
        'space'
    },

    loc_vars = function(self, info_queue, card)
        local _handname, _played, _order = 'High Card', -1, 100
        for k, v in pairs(G.GAME.hands) do
            if v.played > _played or (v.played == _played and _order > v.order) then
                _played = v.played
                _handname = k
            end
        end
        return { vars = { localize(_handname, 'poker_hands') } }
    end,

    use = function(self, card, area, copier)
        local levels_taken = 0

        update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
            { handname = localize('k_all_hands'), chips = '...', mult = '...', level = '' })
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                play_sound('tarot2')
                card:juice_up(0.8, 0.5)
                G.TAROT_INTERRUPT_PULSE = true
                return true
            end
        }))
        update_hand_text({ delay = 0 }, { mult = '-', StatusText = true })
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
                play_sound('tarot2')
                card:juice_up(0.8, 0.5)
                return true
            end
        }))
        update_hand_text({ delay = 0 }, { chips = '-', StatusText = true })
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.9,
            func = function()
                play_sound('tarot2')
                card:juice_up(0.8, 0.5)
                G.TAROT_INTERRUPT_PULSE = nil
                return true
            end
        }))
        update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.9, delay = 0 }, { level = '+1' })
        delay(1.3)
        for k, v in pairs(G.GAME.hands) do
            if v.level > 1 then
                level_up_hand(card, k, true, -1)
                levels_taken = levels_taken + 1
            end
        end
        update_hand_text({ sound = 'button', volume = 0.7, pitch = 1.1, delay = 0 }, { mult = 0, chips = 0, handname = '', level = '' })

        local _handname, _played, _order = 'High Card', -1, 100
        for k, v in pairs(G.GAME.hands) do
            if v.played > _played or (v.played == _played and _order > v.order) then
                _played = v.played
                _handname = k
            end
        end
        if levels_taken > 0 then
            SMODS.upgrade_poker_hands({ hands = {_handname}, level_up = levels_taken, from = card })
        end
    end,

    can_use = function(self, card)
        return true
    end
}
