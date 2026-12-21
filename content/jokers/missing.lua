SMODS.Joker {
    key = 'missing',
    atlas = 'jokers_uncommon',
    pos = { x = 6, y = 0 },
    rarity = 2,
    cost = 5,
    blueprint_compat = false,
    config = {
        card_limit = 1
    },
    attributes = {
        'joker_slot',
        'mngy_empty_slot'
    },
    unlocked = false,

    check_for_unlock = function(self, args)
        if args.type == 'mngy_missing_click' then
            discover_card(self)
            G.E_MANAGER:add_event(Event({
                func = function()
                    args.card:set_sprites(self)
                    return true;
                end
            }))
            return true
        end
    end
}