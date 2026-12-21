SMODS.Joker {
    key = 'ofuda',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 6,
    config = {
        extra = {
            banned_boss = nil
        }
    },
    attributes = {
        'boss_blind',
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        local boss_name = localize('k_none')
        if card.ability.extra.banned_boss and card.ability.extra.banned_boss ~= '' then
            info_queue[#info_queue+1] = G.P_BLINDS[card.ability.extra.banned_boss]
            boss_name = localize { set = 'Blind', key = card.ability.extra.banned_boss, type = 'name_text'}
        end
        return { vars = { boss_name } }
    end,

    add_to_deck = function(self, card, from_debuff)
        G.FUNCS.overlay_menu {
            definition = Menagerie.ofuda_menu(card),
            config = { no_esc = true }
        }
    end,

    remove_from_deck = function(self, card, from_debuff)
        G.GAME.banned_keys[card.ability.extra.banned_boss] = nil
    end,

    check_for_unlock = function(self, args)
        return args.type == 'mngy_defeat_iridescent'
    end
}
