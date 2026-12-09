SMODS.Voucher {
    key = 'rations',
    atlas = 'placeholders',
    pos = { x = 0, y = 3 },
    config = {
        extra = {
            decrease = 5
        }
    },
    attributes = {
        'shop',
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.decrease } }
    end,

    calculate = function(self, card, context)
        if context.ending_shop then
            G.GAME.mngy_rations_purchase = false
        end

        if ((context.buying_card and context.card.config.center_key ~= 'v_mngy_rations') or (context.open_booster and context.from_shop)) and not G.GAME.mngy_rations_purchase and not G.GAME.used_vouchers['v_mngy_feast'] then
            G.GAME.mngy_rations_purchase = true
            for _, v in pairs(G.shop_jokers.cards) do
                v.mngy_rations = nil
                v:set_cost()
            end
            for _, v in pairs(G.shop_booster.cards) do
                v.mngy_rations = nil
                v:set_cost()
            end
            for _, v in pairs(G.shop_vouchers.cards) do
                v.mngy_rations = nil
                v:set_cost()
            end
        end

        if context.modify_shop_card and not G.GAME.mngy_rations_purchase and not G.GAME.used_vouchers['v_mngy_feast'] then
            context.card.mngy_rations = card.ability.extra.decrease
            context.card:set_cost()
        end

        if context.starting_shop and not G.GAME.mngy_rations_purchase and not G.GAME.used_vouchers['v_mngy_feast'] then
            for _, v in pairs(G.shop_booster.cards) do
                v.mngy_rations = card.ability.extra.decrease
                v:set_cost()
            end
            for _, v in pairs(G.shop_vouchers.cards) do
                v.mngy_rations = card.ability.extra.decrease
                v:set_cost()
            end
        end
    end,

    redeem = function(self, card)
        G.GAME.mngy_rations_purchase = false
        for _, v in pairs(G.shop_jokers.cards) do
            v.mngy_rations = card.ability.extra.decrease
            v:set_cost()
        end
        for _, v in pairs(G.shop_booster.cards) do
            v.mngy_rations = card.ability.extra.decrease
            v:set_cost()
        end
        for _, v in pairs(G.shop_vouchers.cards) do
            v.mngy_rations = card.ability.extra.decrease
            v:set_cost()
        end
    end
}