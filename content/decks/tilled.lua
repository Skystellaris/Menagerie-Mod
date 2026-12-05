SMODS.Back {
    key = 'tilled',
    atlas = 'placeholders',
    pos = { x = 4, y = 2 },
    config = {
        dollars = 96,
        jokers = { 'j_mngy_sowing_seeds' }
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.jokers[1], set = 'Joker' },
                self.config.dollars + 4
            }
        }
    end,

    apply = function(self, back)
        G.GAME.modifiers.no_interest = true
        G.GAME.modifiers.no_blind_reward = { Small = true, Big = true, Boss = true }
        G.GAME.modifiers.no_extra_hand_money = true
    end,
}