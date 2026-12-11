SMODS.Back {
    key = 'retro',
    atlas = 'placeholders',
    pos = { x = 4, y = 2 },
    config = {
        boosters = 3
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { self.config.boosters } }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.modifiers.extra_boosters = 3
                return true;
            end
        }))
    end,

    calculate = function(self, back, context)
        if context.starting_shop then
            G.E_MANAGER:add_event(Event({
                func = function()
                    if #G.shop_booster.cards > 0 then
                        G.shop_booster:unhighlight_all()
                        for _, booster in ipairs(G.shop_booster.cards) do
                            G.E_MANAGER:add_event(Event({
                                trigger = 'after',
                                delay = 0.2,
                                func = function()
                                    booster:juice_up()
                                    play_sound('tarot2')
                                    return true;
                                end
                            }))
                        end
                        delay(0.35 * G.SPEEDFACTOR)
                        G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                            delay = 0.2,
                            func = function()
                                play_sound('card1')
                                for _, booster in ipairs(G.shop_booster.cards) do
                                    booster:flip()
                                end
                                return true;
                            end
                        }))
                        if #G.shop_booster.cards > 1 then
                            G.E_MANAGER:add_event(Event({
                                trigger = 'after',
                                delay = 0.45 * G.SPEEDFACTOR,
                                func = function()
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            G.shop_booster:shuffle('mngy_retro')
                                            play_sound('cardSlide1', 0.85)
                                            return true
                                        end,
                                    }))
                                    delay(0.35 * G.SPEEDFACTOR)
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            G.shop_booster:shuffle('mngy_retro')
                                            play_sound('cardSlide1', 1.15)
                                            return true
                                        end
                                    }))
                                    delay(0.35 * G.SPEEDFACTOR)
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            G.shop_booster:shuffle('mngy_retro')
                                            play_sound('cardSlide1', 1)
                                            return true
                                        end
                                    }))
                                    delay(0.5 * G.SPEEDFACTOR)
                                    return true
                                end
                            }))
                        end
                    end
                    return true;
                end
            }))
        end
    end,
}
