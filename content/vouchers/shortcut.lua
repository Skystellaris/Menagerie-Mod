SMODS.Voucher {
    key = 'shortcut',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    attributes = {
        'skip',
        'shop'
    },

    calculate = function(self, card, context)
        if context.skip_blind and context.mngy_skipped_round == 'Small' then
            G.GAME.mngy_suppress_skip_trigger = true
            G.E_MANAGER:add_event(Event({
                trigger = 'immediate',
                func = function()
                    G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext1').config.object.pop_delay = 0
                    G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext1').config.object:pop_out(5)
                    G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext2').config.object.pop_delay = 0
                    G.blind_prompt_box:get_UIE_by_ID('prompt_dynatext2').config.object:pop_out(5)
                    G.E_MANAGER:add_event(Event({
                        trigger = 'before',
                        delay = 0.2,
                        func = function()
                            G.blind_prompt_box.alignment.offset.y = -10
                            G.blind_select.alignment.offset.y = 40
                            G.blind_select.alignment.offset.x = 0
                            return true
                        end
                    }))
                    G.E_MANAGER:add_event(Event({
                    trigger = 'immediate',
                    func = function()
                        G.blind_select:remove()
                        G.blind_prompt_box:remove()
                        G.blind_select = nil
                        delay(0.2)
                        return true
                    end}))
                    G.E_MANAGER:add_event(Event({
                        trigger = 'immediate',
                        func = function()
                            G.STATE = G.STATES.SHOP
                            G.GAME.shop_free = nil
                            G.GAME.shop_d6ed = nil
                            G.STATE_COMPLETE = false
                            G.GAME.mngy_suppress_skip_trigger = nil
                            for i = 1, #G.GAME.tags do
                            G.GAME.tags[i]:apply_to_run({type = 'immediate'})
                            end
                            save_run()
                            return true;
                        end
                    }))
                    return true
                end
            }))
        end
    end,
}
