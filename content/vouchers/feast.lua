SMODS.Voucher {
    key = 'feast',
    atlas = 'placeholders',
    pos = { x = 1, y = 3 },
    requires = {'v_mngy_rations'},
    config = {
        extra = {
            freebies = 3,
            reset = 3
        }
    },
    attributes = {
        'shop',
    },
    unlocked = false,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.reset } }
    end,

    calculate = function(self, card, context)
        if context.modify_shop_card and card.ability.extra.freebies > 0 then
            context.card.mngy_feast = true
            context.card:set_cost()
        end

        if context.starting_shop then
            for _, v in pairs(G.shop_booster.cards) do
                v.mngy_feast = true
                v:set_cost()
            end
            for _, v in pairs(G.shop_vouchers.cards) do
                v.mngy_feast = true
                v:set_cost()
            end
        end

        if context.ending_shop then
            card.ability.extra.freebies = card.ability.extra.reset
        end

        if ((context.buying_card and context.card.config.center_key ~= 'v_mngy_feast') or (context.open_booster and context.from_shop)) and card.ability.extra.freebies > 0 then
            card.ability.extra.freebies = card.ability.extra.freebies - 1
            if card.ability.extra.freebies <= 0 then
                for _, v in pairs(G.shop_jokers.cards) do
                    v.mngy_feast = nil
                    v:set_cost()
                end
                for _, v in pairs(G.shop_booster.cards) do
                    v.mngy_feast = nil
                    v:set_cost()
                end
                for _, v in pairs(G.shop_vouchers.cards) do
                    v.mngy_feast = nil
                    v:set_cost()
                end
            end
        end
    end,

    redeem = function(self, card)
        for _, v in pairs(G.shop_jokers.cards) do
            v.mngy_feast = true
            v:set_cost()
        end
        for _, v in pairs(G.shop_booster.cards) do
            v.mngy_feast = true
            v:set_cost()
        end
        for _, v in pairs(G.shop_vouchers.cards) do
            v.mngy_feast = true
            v:set_cost()
        end
    end,

    check_for_unlock = function(self, args)
        if args.type == 'mngy_food_consumed' then
            return args.amt >= 5
        end
    end
}
