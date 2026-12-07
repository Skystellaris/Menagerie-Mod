SMODS.Challenge {
    key = 'meta_gaming',
    rules = {
        modifiers = {
            { id = 'hand_size', value = 2 },
            { id = 'dollars', value = 20 }
        },
        custom = {
            { id = 'mngy_all_mercury' },
            { id = 'mngy_start_in_shop' },
        }
    },
    deck = {
        type = 'Challenge Deck',
    },

    apply = function()
        G.E_MANAGER:add_event(Event({
            func = function()
                Menagerie.force_shop()
                return true;
            end
        }))
    end,

    calculate = function(self, context)
        if context.create_shop_card and context.set == 'Planet' then
            return {
                shop_create_flags = {
                    key = 'c_mercury'
                }
            }
        end
    end
}
