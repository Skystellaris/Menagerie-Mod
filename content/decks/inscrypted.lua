SMODS.Back {
    key = 'inscrypted',
    atlas = 'decks',
    pos = { x = 8, y = 1 },
    unlocked = false,

    calculate = function(self, back, context)
        if context.end_of_round and context.main_eval and context.beat_boss and #G.jokers.cards + G.GAME.joker_buffer < G.jokers.config.card_limit then
            G.GAME.joker_buffer = G.GAME.joker_buffer + 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.joker_buffer = 0
                    local s = SMODS.add_card({ key = 'j_mngy_squirrel' })
                    s:start_materialize()
                    return true;
                end
            }))
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return G.GAME.selected_back_key.key == 'b_mngy_stacked'
        end
    end
}