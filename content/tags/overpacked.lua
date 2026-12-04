SMODS.Tag {
    key = 'overpacked',
    min_ante = 2,
    atlas = 'tag_placeholder',
    pos = { x = 0, y = 0 },
    config = {
        active = false
    },
    attributes = {
        'shop'
    },

    apply = function(self, tag, context)
        if context.type == 'mngy_new_ante_apply' then
            if not tag.config.active then
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        tag.config.active = true
                        attention_text({
                            text = '+',
                            colour = G.C.WHITE,
                            scale = 1,
                            hold = 0.3 / G.SETTINGS.GAMESPEED,
                            cover = tag.HUD_tag,
                            cover_colour = G.C.ORANGE,
                            align = 'cm',
                        })

                        -- tag.pos.y = tag.pos.y + 1
                        tag:juice_up(0.3, 0.4)
                        play_sound('foil1', 1.2 + math.random() * 0.1, 0.4)
                        G.GAME.modifiers.extra_boosters = (G.GAME.modifiers.extra_boosters or 0) + 1
                        return true;
                    end
                }))
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.7
                }))
            elseif tag.config.active then
                tag:yep('-', G.C.ORANGE, function()
                    G.GAME.modifiers.extra_boosters = G.GAME.modifiers.extra_boosters - 1
                    return true
                end)
                tag.triggered = true
            end
        end
    end
}