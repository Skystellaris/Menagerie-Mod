SMODS.Challenge {
    key = 'only_jokes',
    rules = {
        custom = {
            { id = 'mngy_only_jokers' },
            { id = 'mngy_only_buffoons' }
        }
    },
    deck = {
        type = 'Challenge Deck',
    },
    restrictions = {
        banned_cards = {
            { id = 'v_tarot_merchant' },
            { id = 'v_tarot_tycoon' },
            { id = 'v_planet_merchant' },
            { id = 'v_planet_tycoon' },
            { id = 'v_magic_trick' },
            { id = 'v_illusion' },
        },
    },

    apply = function()
        for _, v in pairs(SMODS.ConsumableTypes) do
            G.GAME[v.key:lower() .. '_rate'] = 0
        end

        for _, v in pairs(G.P_CENTERS) do
            if v.set == 'Booster' and v.kind ~= 'Buffoon' then
                G.GAME.banned_keys[v.key] = true
            end
        end
    end
}