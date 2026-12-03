SMODS.Tag {
    key = 'double_bag',
    min_ante = 2,
    atlas = 'tag_placeholder',
    pos = { x = 0, y = 0 },
    attributes = {
        'tag'
    },

    apply = function(self, tag, context)
        if context.type == 'immediate' then
            local lock = tag.ID
            G.CONTROLLER.locks[lock] = true
            tag:yep('+', G.C.DARK_EDITION, function()
                for i = 1, 2 do
                    local _t = SMODS.poll_object({ type = 'Tag', attributes = { 'booster' } })
                    G.E_MANAGER:add_event(Event({
                        delay = 0.5,
                        trigger = 'after',
                        func = function()
                            add_tag(Tag(_t))
                            play_sound('generic1', 0.9 + math.random()*0.1, 0.8)
                            play_sound('holo1', 1.2 + math.random()*0.1, 0.4)
                            return true;
                        end
                    }))
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        end
    end
}