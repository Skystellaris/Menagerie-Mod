SMODS.Enhancement {
    key = 'confetti',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            xmult = 1,
            gain = 0.05
        },
    },
    attributes = {
        'xmult',
        'suit'
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.gain, card.ability.extra.xmult, } }
    end,

    calculate = function(self, card, context)

        if context.main_scoring and context.cardarea == G.play then
            local valid_suits = {}
            for _, v in pairs(SMODS.Suits) do
                if SMODS.add_to_pool(v, {suit = v.key}) and v.key ~= card.base.suit then
                    table.insert(valid_suits, v.key)
                end
            end

            local chosen_suit = pseudorandom_element(valid_suits, 'mngy_confetti')
            G.E_MANAGER:add_event(Event({
                func = function()
                    SMODS.change_base(card, chosen_suit)
                    return true;
                end
            }))
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "xmult",
                scalar_value = "gain"
            })
            return {
                xmult = card.ability.extra.xmult
            }
        end
    end,
}

SMODS.DrawStep { -- Derived from Ortalab
    key = 'confetti',
    order = 25,
    func = function(self, layer)
        if SMODS.has_enhancement(self, 'm_mngy_confetti') then
            if not Menagerie.confetti_sprite then
                Menagerie.confetti_sprite = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS['mngy_enhancements'],
                    { x = 3, y = 0 })
            end
            Menagerie.confetti_sprite.role.draw_major = self
            if self.edition and not self.delay_edition then
                for k, v in pairs(G.P_CENTER_POOLS.Edition) do
                    if self.edition[v.key:sub(3)] and v.shader then
                        if type(v.draw) == 'function' then
                            v:draw(self, layer)
                        else
                            Menagerie.confetti_sprite:draw_shader(v.shader, nil, self.ARGS.send_to_shader, nil,
                                self.children.center)
                        end
                    end
                end
                if self.edition.negative then
                    Menagerie.confetti_sprite:draw_shader('negative_shine', nil, self.ARGS.send_to_shader, nil,
                        self.children.center)
                end
            elseif not self:should_draw_base_shader() then
                -- Don't render base dissolve shader.
            elseif not self.greyed then
                Menagerie.confetti_sprite:draw_shader('dissolve', nil, nil, nil, self.children.center)
            end
        end
    end,
    conditions = { vortex = false, facing = 'front' },
}
