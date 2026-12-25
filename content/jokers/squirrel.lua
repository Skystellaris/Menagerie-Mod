SMODS.Joker {
    key = 'squirrel',
    atlas = 'placeholders',
    pos = { x = 0, y = 0},
    rarity = 1,
    cost = 4,
    attributes = {
        'generation'
    },
    blueprint_compat = false,
    use_colour = G.C.RED,
    use_key = 'b_mngy_sacrifice',

    use = function(self, card)
        local squirrels = {}
        local rarities = {
            'Common',
            'Uncommon',
            'Rare',
            'Legendary'
        }

        for _, v in pairs(G.jokers.cards) do
            if v:get_key() == 'j_mngy_squirrel' then
                squirrels[#squirrels+1] = v
            end
        end

        local rarity = #squirrels > 4 and 4 or #squirrels

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.25,
            func = function()
                card:juice_up()
                play_sound('tarot1')
                local s = SMODS.add_card({ set = 'Joker', rarity = rarities[rarity] })
                s:start_materialize()
                return true;
            end
        }))
        delay(0.25)
        SMODS.destroy_cards(squirrels)
    end,

    can_use = function(self, card)
        return true
    end,

    keep_on_use = function() return true end,

    in_pool = function() return false end
}