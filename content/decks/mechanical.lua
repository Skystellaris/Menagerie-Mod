SMODS.Back {
    key = 'mechanical',
    atlas = 'placeholders',
    pos = { x = 4, y = 2 },
    config = {
        extra = {
            c_slots = 3
        }
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.extra.c_slots } }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.joker_rate = 0
                G.consumeables.config.card_limit = G.consumeables.config.card_limit + self.config.extra.c_slots
                add_tag(Tag('tag_buffoon'))
                play_sound('generic1', 0.9 + math.random()*0.1, 0.8)
                play_sound('holo1', 1.2 + math.random()*0.1, 0.4)
                return true;
            end
        }))
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return G.GAME.selected_back_key.key == 'b_mngy_white'
        end
    end
}