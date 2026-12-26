SMODS.Back {
    key = 'sunken',
    atlas = 'sunken',
    pos = { x = 0, y = 0 },
    display_size = { w = 71, h = 98 },
    pixel_size = { w = 71, h = 98 },
    unlocked = false,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local _c = SMODS.add_card({key = 'j_splash', edition = 'e_negative'})
                _c:start_materialize()
                return true;
            end
        }))
    end,

    calculate = function(self, back, context)
        if context.stay_flipped and context.from_area == G.hand and context.to_area == G.discard then
            return {
                modify = {to_area = G.deck}
            }
        end
    end,

    locked_loc_vars = function(self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS.j_splash
    end,

    check_for_unlock = function(self, args)
        if args.type == 'win' then
            return next(SMODS.find_card('j_splash'))
        end
    end
}
