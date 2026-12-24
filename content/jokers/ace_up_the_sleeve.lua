SMODS.Joker {
    key = 'ace_up_the_sleeve',
    atlas = 'placeholders',
    pos = { x = 1, y = 0},
    rarity = 2,
    cost = 5,
    attributes = {
        'ace',
        'rank',
        'hand_type',
        'tag'
    },

    calculate = function(self, card, context)
        if context.before and context.scoring_name and not SMODS.PokerHands[context.scoring_name].visible then
            for _, v in pairs(context.scoring_hand) do
                if v:get_id() == 14 then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            card:juice_up()
                            SMODS.create_tag({immediate = true})
                            return true;
                        end
                    }))
                    return nil, true
                end
            end
        end
    end,
}