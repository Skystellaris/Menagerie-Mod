SMODS.Challenge {
    key = 'clown_car',
    rules = {
        modifiers = {
            { id = 'joker_slots', value = 0 },
        },
        custom = {
            { id = 'mngy_boss_slots' },
        }
    },
    deck = {
        type = 'Challenge Deck',
    },

    calculate = function(self, context)
        if context.end_of_round and context.main_eval and context.beat_boss and G.GAME.mngy_clown_car_primed then
            G.GAME.mngy_clown_car_bosses[G.GAME.mngy_clown_car_primed] = true
            G.GAME.mngy_clown_car_primed = nil
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.jokers:change_size(1)
                    return true;
                end
            }))
            return {
                message = localize('k_mngy_plus_joker_slots')
            }
        end

        if context.setting_blind and context.blind.boss and not G.GAME.mngy_clown_car_bosses[context.blind.key] and G.GAME.round_resets.ante <= G.GAME.win_ante then
            G.GAME.mngy_clown_car_primed = context.blind.key
        end
    end,

    apply = function()
        G.GAME.mngy_clown_car_bosses = {}
    end
}
