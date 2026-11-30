SMODS.Back {
    key = 'padded',
    atlas = 'decks',
    pos = { x = 4, y = 0 },
    include_shields = true,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local chosen_cards = {}
                for i = 1, 14 do

                    local _c = pseudorandom_element(G.playing_cards, 'padded'..i)
                    local k = 1

                    while _c.mngy_padded_chosen do
                        _c = pseudorandom_element(G.playing_cards, 'padded'..i..k)
                    end

                    _c.mngy_padded_chosen = true
                    table.insert(chosen_cards, _c)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            _c.mngy_padded_chosen = nil
                            return true;
                        end
                    }))
                end

                for i, v in ipairs(chosen_cards) do
                    local chosen_mod = Menagerie.get_random_card_modifier(v, true)

                    if chosen_mod then
                        if G.P_SEALS[chosen_mod] then
                            v:set_seal(chosen_mod, true, true)
                        elseif G.P_CENTERS[chosen_mod].set == 'Edition' then
                            v:set_edition(chosen_mod, true, true)
                        elseif G.P_CENTERS[chosen_mod].set == 'Enhanced' then
                            v:set_ability(G.P_CENTERS[chosen_mod])
                        end
                    end
                end
                return true;
            end
        }))
    end
}