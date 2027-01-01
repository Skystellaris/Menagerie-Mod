Menagerie.mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = { align = "m", r = 0.1, padding = 0.1, colour = G.C.BLACK, minw = 8, minh = 6 },
        nodes = {
            { n = G.UIT.R, config = { align = "cl", padding = 0, minh = 0.1 }, nodes = {} },

            -- Custom Menu Toggle
            {
                n = G.UIT.R,
                config = { align = "cl", padding = 0 },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cl", padding = 0.05 },
                        nodes = {
                            create_toggle { col = true, label = "", scale = 1, w = 0, shadow = true, ref_table = Menagerie.mod.config, ref_value = "menu" },
                        }
                    },
                    {
                        n = G.UIT.C,
                        config = { align = "c", padding = 0 },
                        nodes = {
                            { n = G.UIT.T, config = { text = localize('b_mngy_custom_menu'), scale = 0.45, colour = G.C.UI.TEXT_LIGHT } },
                        }
                    },
                }
            },

            -- Negative Score Toggle
            {
                n = G.UIT.R,
                config = { align = "cl", padding = 0 },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cl", padding = 0.05 },
                        nodes = {
                            create_toggle { col = true, label = "", scale = 1, w = 0, shadow = true, ref_table = Menagerie.mod.config, ref_value = "disable_negative_score" },
                        }
                    },
                    {
                        n = G.UIT.C,
                        config = { align = "c", padding = 0 },
                        nodes = {
                            { n = G.UIT.T, config = { text = localize('b_mngy_disable_negative_score'), scale = 0.45, colour = G.C.UI.TEXT_LIGHT } },
                        }
                    },
                }
            },

            { n = G.UIT.R, config = { minh = 0.04, minw = 4, colour = G.C.L_BLACK } },

            -- Vanilla Changes Toggle
            {
                n = G.UIT.R,
                config = { align = "cl", padding = 0 },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cl", padding = 0.05 },
                        nodes = {
                            create_toggle { col = true, label = "", scale = 1, w = 0, shadow = true, ref_table = Menagerie.mod.config, ref_value = "vanilla_changes" },
                        }
                    },
                    {
                        n = G.UIT.C,
                        config = { align = "c", padding = 0 },
                        nodes = {
                            { n = G.UIT.T, config = { text = localize('b_mngy_vanilla_changes'), scale = 0.45, colour = G.C.UI.TEXT_LIGHT } },
                        }
                    },
                }
            },

            {
                n = G.UIT.R,
                config = { align = "cm", padding = 0.5 },
                nodes = {
                    { n = G.UIT.T, config = { text = localize('b_mngy_restart_settings'), scale = 0.40, colour = G.C.UI.TEXT_LIGHT } },
                }
            },

        }
    }
end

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

G.FUNCS.exit_overlay_menu_mngy_ofuda = function(e)
    G.FUNCS.exit_overlay_menu()
    local card = e.config.ref_table
    if not G.GAME.banned_keys[card.ability.extra.banned_boss] then
        G.GAME.banned_keys[card.ability.extra.banned_boss] = true
        SMODS.calculate_effect({ message = localize('k_mngy_banned_ex'), colour = G.C.RED }, card)
    end
    if card.ability.extra.banned_boss == G.GAME.round_resets.blind_choices.Boss then
        G.from_boss_tag = true
        G.FUNCS.reroll_boss()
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

function Menagerie.delivery_menu(card)
    local valid_consumables = {}
    for k, v in pairs(G.P_CENTER_POOLS['Planet']) do
        table.insert(valid_consumables, v.key)
    end
    for k, v in pairs(G.P_CENTER_POOLS['Tarot']) do
        table.insert(valid_consumables, v.key)
    end

    return {
        n = G.UIT.ROOT, config = {align = "cm", minw = G.ROOM.T.w * 5, minh = G.ROOM.T.h * 5, padding = 0.1, r = 0.1, colour = { G.C.GREY[1], G.C.GREY[2], G.C.GREY[3], 0.7 }}, nodes = {
            {n = G.UIT.R, config = { r = 0.1, colour = G.C.JOKER_GREY, padding = 0.05, align = "cm" }, nodes = {
                {n = G.UIT.C, config = { colour = G.C.L_BLACK, r = 0.1, padding = 0.2, align = "cm" }, nodes = {
                    {n=G.UIT.R, config = {align = 'cm', padding = 0.25}, nodes = {{n=G.UIT.T, config = {text = localize('b_mngy_delivery_header'), scale = 0.75, colour = G.C.WHITE}}}},
                    {n=G.UIT.R, config = {align = 'cm', padding = 0.25}, nodes = {
                        SMODS.GUI.dropdown_select {
                            options = valid_consumables,
                            no_unselect = false,
                            display_choice_func = function(opt) return opt ~= '' and localize{ set = G.P_CENTERS[opt].set, type = 'name_text', key = opt} or opt end,
                            id = 'ofuda_input',
                            default = '',
                            align = 'cl',
                            scale = 0.5,
                            minw = 4,
                            minh = 0.6,
                            max_menu_h =  3,
                            ref_table = card.ability.extra,
                            ref_value = 'c_key',
                            border_colour = G.C.BLUE,
                            dropdown_bg_colour = G.C.BLACK,
                            selected_colour = lighten(G.C.BLACK, 0.1)
                        }
                    }},
                    {n = G.UIT.R, config = {id = "overlay_menu_back_button", ref_table = card, align = "cm", minw = 2.5, padding = 0.1, r = 0.1, hover = true, colour = G.C.RED, button = "exit_overlay_menu_mngy_delivery", func = "mngy_can_choose_consumable", shadow = true, focus_args = { nav = "wide", button = "b" }}, nodes = {
                        {n = G.UIT.R, config = { align = "cm", padding = 0, no_fill = true }, nodes = {
                            {n = G.UIT.T, config = {text = localize("b_mngy_place_order"), scale = 0.65, colour = G.C.UI.TEXT_LIGHT, shadow = true}},
                        }},
                    }},
                }}
            }}
        }
    }
end

G.FUNCS.exit_overlay_menu_mngy_delivery = function(e)
    G.FUNCS.exit_overlay_menu()
    local card = e.config.ref_table
    SMODS.calculate_effect({ message = localize('k_mngy_order_placed_ex'), colour = G.C.ORANGE }, card)
end

G.FUNCS.mngy_can_choose_consumable = function(e)
  if e.config.ref_table.ability.extra.c_key and e.config.ref_table.ability.extra.c_key ~= '' then
      e.config.colour = G.C.ORANGE
      e.config.button = 'exit_overlay_menu_mngy_delivery'
  else
    e.config.colour = G.C.UI.BACKGROUND_INACTIVE
    e.config.button = nil
  end
end

G.FUNCS.mngy_dd_popup = function()
    local desc_nodes = {{}}
    local key = 'mngy_double_down_info'
    if G.GAME.used_vouchers.v_mngy_feather then
        key = key .. '_no_size'
    end
    localize { type = 'descriptions', key = key, set = 'Other', vars = { 2 + G.GAME.mngy_double_downs }, nodes = desc_nodes[#desc_nodes], text_colour = G.C.UI.TEXT_DARK, colour = G.C.WHITE }

    return {n=G.UIT.ROOT, config = {align = 'cm', colour = G.C.CLEAR}, nodes={
          {n=G.UIT.C, config={align = "cm", func = 'show_infotip',object = Moveable()}, nodes={
          {n=G.UIT.R, config={padding = 0.05, r = 0.12, colour = lighten(G.C.JOKER_GREY, 0.5), emboss = 0.07}, nodes={
            {n=G.UIT.R, config={align = "cm", padding = 0.07, r = 0.1, colour = adjust_alpha(darken(G.C.BLACK, 0.1), 0.8)}, nodes={
              desc_from_rows(desc_nodes[#desc_nodes]),
            }}
          }}
        }},
      }}
end
