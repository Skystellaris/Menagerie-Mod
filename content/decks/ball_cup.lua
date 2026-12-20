SMODS.Back {
    key = 'ball_cup',
    atlas = 'placeholders',
    pos = { x = 4, y = 2 },
    config = {
        boosters = 3
    },
    unlocked = false,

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
            G.CONTROLLER.locks['mngy_ball_cup'] = true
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
                            delay = 0.3,
                            func = function()
                                play_sound('card1')
                                for i, booster in ipairs(G.shop_booster.cards) do
                                    -- Set booster's back sprite to something more identifiable
                                    booster.children.back = Sprite(booster.T.x, booster.T.y, booster.T.w, booster.T.h, G.ASSET_ATLAS["centers"], i % 2 == 1 and G.P_CENTERS['b_red'].pos or G.P_CENTERS['b_blue'].pos)
                                    booster.children.back.states.hover = booster.states.hover
                                    booster.children.back.states.click = booster.states.click
                                    booster.children.back.states.drag = booster.states.drag
                                    booster.children.back.states.collide.can = false
                                    booster.children.back:set_role({major = booster, role_type = 'Glued', draw_major = booster})

                                    -- Flip the booster
                                    booster:flip()
                                end
                                return true;
                            end
                        }))
                        if #G.shop_booster.cards > 1 then
                            G.E_MANAGER:add_event(Event({
                                trigger = 'after',
                                delay = 0.5 * G.SPEEDFACTOR,
                                func = function()
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            G.shop_booster:shuffle('mngy_ball_cup')
                                            play_sound('cardSlide1', 0.85)
                                            return true
                                        end,
                                    }))
                                    delay(0.4 * G.SPEEDFACTOR)
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            G.shop_booster:shuffle('mngy_ball_cup')
                                            play_sound('cardSlide1', 1.15)
                                            return true
                                        end
                                    }))
                                    delay(0.4 * G.SPEEDFACTOR)
                                    G.E_MANAGER:add_event(Event({
                                        func = function()
                                            G.CONTROLLER.locks['mngy_ball_cup'] = nil
                                            G.shop_booster:shuffle('mngy_ball_cup')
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

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return G.GAME.selected_back_key.key == 'b_mngy_hodgepodge'
        end
    end
}
