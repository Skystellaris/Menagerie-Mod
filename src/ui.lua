function Menagerie.ofuda_menu(card)
    local valid_bosses = {}
    for k, v in pairs(G.P_BLINDS) do
        local should_add = true
        for kk, _ in pairs(G.GAME.banned_keys) do
            if k == kk then should_add = false end
        end
        if not v.boss then should_add = false end
        if should_add then
            table.insert(valid_bosses, k)
        end
    end

    return {
        n = G.UIT.ROOT, config = {align = "cm", minw = G.ROOM.T.w * 5, minh = G.ROOM.T.h * 5, padding = 0.1, r = 0.1, colour = { G.C.GREY[1], G.C.GREY[2], G.C.GREY[3], 0.7 }}, nodes = {
            {n = G.UIT.R, config = { r = 0.1, colour = G.C.JOKER_GREY, padding = 0.05, align = "cm" }, nodes = {
                {n = G.UIT.C, config = { colour = G.C.L_BLACK, r = 0.1, padding = 0.2, align = "cm" }, nodes = {
                    {n=G.UIT.R, config = {align = 'cm', padding = 0.25}, nodes = {{n=G.UIT.T, config = {text = localize('b_mngy_ofuda_header'), scale = 0.75, colour = G.C.WHITE}}}},
                    {n=G.UIT.R, config = {align = 'cm', padding = 0.25}, nodes = {
                        SMODS.GUI.dropdown_select {
                            options = valid_bosses,
                            no_unselect = false,
                            display_choice_func = function(opt) return opt ~= '' and localize{ set = 'Blind', type = 'name_text', key = opt} or opt end,
                            id = 'ofuda_input',
                            default = '',
                            align = 'cl',
                            scale = 0.5,
                            minw = 4,
                            minh = 0.6,
                            max_menu_h =  3,
                            ref_table = card.ability.extra,
                            ref_value = 'banned_boss',
                            border_colour = G.C.BLUE,
                            dropdown_bg_colour = G.C.BLACK,
                            selected_colour = lighten(G.C.BLACK, 0.1)
                        }
                    }},
                    {n = G.UIT.R, config = {id = "overlay_menu_back_button", ref_table = card, align = "cm", minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.RED, button = "exit_overlay_menu_mngy_ofuda", func = "mngy_can_ban_blind", shadow = true, focus_args = { nav = "wide", button = "b" }}, nodes = {
                        {n = G.UIT.R, config = { align = "cm", padding = 0, no_fill = true }, nodes = {
                            {n = G.UIT.T, config = {text = localize("b_mngy_ban_it"), scale = 0.65, colour = G.C.UI.TEXT_LIGHT, shadow = true}},
                        }},
                    }},
                }}
            }}
        }
    }
end

G.FUNCS.exit_overlay_menu_mngy_ofuda = function()
    G.FUNCS.exit_overlay_menu()
    for _, v in pairs(SMODS.find_card('j_mngy_ofuda')) do
        if not G.GAME.banned_keys[v.ability.extra.banned_boss] then
            G.GAME.banned_keys[v.ability.extra.banned_boss] = true
            SMODS.calculate_effect({ message = localize('k_mngy_banned_ex'), colour = G.C.RED }, v)
        end
        if v.ability.extra.banned_boss == G.GAME.round_resets.blind_choices.Boss then
            G.from_boss_tag = true
            G.FUNCS.reroll_boss()
        end
    end
end

G.FUNCS.mngy_can_ban_blind = function(e)
  if e.config.ref_table.ability.extra.banned_boss and e.config.ref_table.ability.extra.banned_boss ~= '' then
      e.config.colour = G.C.RED
      e.config.button = 'exit_overlay_menu_mngy_ofuda'
  else
    e.config.colour = G.C.UI.BACKGROUND_INACTIVE
    e.config.button = nil
  end
end
