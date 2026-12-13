SMODS.Tag {
    key = 'sandstone',
    min_ante = 2,
    atlas = 'tags',
    pos = { x = 4, y = 0 },
    config = {
        dollars = 1,
        active = false
    },
    attributes = {
        'enhancements',
        'economy'
    },

    loc_vars = function(self, info_queue, tag)
        info_queue[#info_queue+1] = G.P_CENTERS.m_stone
        return { vars = { tag.config.dollars } }
    end,

    apply = function(self, tag, context)
        if context.type == 'round_start_bonus' and not tag.config.active then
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
                        cover_colour = G.C.GREEN,
                        align = 'cm',
                    })

                    tag.tag_sprite:set_sprite_pos({x = 1, y = 2})
                    tag:juice_up(0.3, 0.4)
                    play_sound('foil1', 1.2 + math.random() * 0.1, 0.4)
                    return true;
                end
            }))
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.7
            }))
        end

        if context.type == 'mngy_stone_trigger' and tag.config.active then
            G.E_MANAGER:add_event(Event({
                func = function()
                    tag:juice_up(0.3, 0.4)
                    return true;
                end
            }))
            SMODS.calculate_effect({ dollars = tag.config.dollars }, context.card)
        end

        if context.type == 'eval' and tag.config.active then
            tag:yep('-', G.C.GOLD, function() return true end)
            tag.triggered = true
        end
    end
}