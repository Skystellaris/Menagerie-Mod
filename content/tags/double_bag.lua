SMODS.Tag {
    key = 'double_bag',
    min_ante = 2,
    atlas = 'tags',
    pos = { x = 2, y = 1 },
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
                            SMODS.create_tag({key = _t, immediate = true})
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