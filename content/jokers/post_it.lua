SMODS.Joker {
    key = 'post_it',
    atlas = 'placeholders',
    pos = { x = 1, y = 0 },
    rarity = 2,
    cost = 6,
    config = {
        extra = {
            stored_consumable = nil,
            area_to_send = nil
        }
    },
    attributes = {
        'consumable',
    },
    blueprint_compat = false,

    loc_vars = function(self, info_queue, card)
        if card.ability.extra.stored_consumable then
            info_queue[#info_queue+1] = G.P_CENTERS[card.ability.extra.stored_consumable]
            local consumable_name = localize { set = G.P_CENTERS[card.ability.extra.stored_consumable].set, key = card.ability.extra.stored_consumable, type = 'name_text'}
            return { key = self.key .. '_stored', vars = { consumable_name } }
        end
    end,

    use = function(self, card)
        if card.ability.extra.stored_consumable then
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.add_card({ key = card.ability.extra.stored_consumable, area = G[card.ability.extra.area_to_send] })
                    card.ability.extra.stored_consumable = nil
                    card.ability.extra.area_to_send = nil
                    card.ability.extra.c_sprite = nil
                    card.ability.extra.c_soul_sprite = nil
                    card:juice_up()
                    return true;
                end
            }))
        elseif G.pack_cards and #G.pack_cards.highlighted == 1 then
            card.ability.extra.stored_consumable = G.pack_cards.highlighted[1].config.center_key
            card.ability.extra.area_to_send = SMODS.card_select_area(G.pack_cards.highlighted[1], booster_obj) or 'consumeables'
            G.E_MANAGER:add_event(Event({
                func = function()
                    card:juice_up()
                    play_sound('gold_seal', 1.2, 0.4)
                    G.pack_cards.highlighted[1]:start_dissolve()
                    if G.GAME.pack_choices > 1 then
                        G.GAME.pack_choices = G.GAME.pack_choices - 1
                    else
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                G.FUNCS.end_consumeable(nil, 0.2)
                                return true;
                            end
                        }))
                    end
                    return true;
                end
            }))
        end
    end,

    can_use = function(self, card)
        if card.ability.extra.stored_consumable then
            if #G[card.ability.extra.area_to_send].cards < G[card.ability.extra.area_to_send].config.card_limit then
                return true
            else
                return false
            end
        elseif G.pack_cards and #G.pack_cards.highlighted == 1 then
            return SMODS.ConsumableTypes[G.pack_cards.highlighted[1].ability.set]
        end
    end,

    keep_on_use = function() return true end,

    draw = function(self, card, layer)
        if card.ability.extra.stored_consumable then
            local c_center = G.P_CENTERS[card.ability.extra.stored_consumable]
            if not card.ability.extra.c_sprite then
                card.ability.extra.c_sprite = SMODS.create_sprite(0, 0, G.CARD_W, G.CARD_H, c_center.atlas or 'Tarot', c_center.pos)
                if c_center.soul_pos then
                    card.ability.extra.c_soul_sprite = SMODS.create_sprite(0, 0, G.CARD_W/2, G.CARD_H/2, c_center.soul_atlas or c_center.atlas or 'centers', c_center.soul_pos or {x = 0, y = 1})
                end
                if card.ability.extra.stored_consumable == 'c_soul' then
                    card.ability.extra.c_soul_sprite = G.shared_soul
                end
            end
            card.ability.extra.c_sprite.role.draw_major = card
            card.ability.extra.c_sprite:draw_shader('dissolve', nil, nil, nil, card.children.center, -0.5)
            if card.ability.extra.c_soul_sprite then
                card.ability.extra.c_soul_sprite.role.draw_major = card
                card.ability.extra.c_soul_sprite:draw_shader('dissolve', nil, nil, nil, card.children.center, -0.5)
            end
        end
    end,

    load = function(self, card, card_table)
        local c_center = G.P_CENTERS[card_table.ability.extra.stored_consumable]
        if c_center then
            card_table.ability.extra.c_sprite = SMODS.create_sprite(0, 0, G.CARD_W, G.CARD_H, c_center.atlas or 'Tarot', c_center.pos)
            if c_center.soul_pos then
                card_table.ability.extra.c_soul_sprite = SMODS.create_sprite(0, 0, G.CARD_W/2, G.CARD_H/2, c_center.soul_atlas or c_center.atlas or 'centers', c_center.soul_pos or {x = 0, y = 1})
            end
            if card_table.ability.extra.stored_consumable == 'c_soul' then
                card_table.ability.extra.c_soul_sprite = G.shared_soul
            end
        end
    end
}
