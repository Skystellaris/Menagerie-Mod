SMODS.Voucher {
    key = 'feast',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_rations'},
    config = {
        extra = {
            decrease = 3
        }
    },
    attributes = {
        'shop',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.decrease } }
    end,

    calculate = function(self, card, context)
        if context.modify_shop_card and context.card:has_attribute('food') then
            context.card.mngy_feast = card.ability.extra.decrease
            context.card:set_cost()
        end

        if context.starting_shop then
            for _, v in pairs(G.shop_booster.cards) do
                v.mngy_feast = card.ability.extra.decrease
                v:set_cost()
            end
            for _, v in pairs(G.shop_vouchers.cards) do
                v.mngy_feast = card.ability.extra.decrease
                v:set_cost()
            end
        end
    end,

    redeem = function(self, card)
        for _, v in pairs(G.shop_jokers.cards) do
            if v:has_attribute('food') then
                v.mngy_feast = card.ability.extra.decrease
                v:set_cost()
            end
        end
        for _, v in pairs(G.shop_booster.cards) do
            v.mngy_feast = card.ability.extra.decrease
            v:set_cost()
        end
        for _, v in pairs(G.shop_vouchers.cards) do
            v.mngy_feast = card.ability.extra.decrease
            v:set_cost()
        end
    end
}
