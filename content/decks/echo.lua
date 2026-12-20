SMODS.Back {
    key = 'echo',
    atlas = 'decks',
    pos = { x = 7, y = 0 },
    config = {
        joker_slot = -1,
        jokers = { 'j_invisible' }
    },
    unlocked = false,

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.jokers[1], set = 'Joker' },
                self.config.joker_slot
            }
        }
    end,

    check_for_unlock = function(self, args)
        if args.type == 'mngy_lose_joker_slot' then
            return true
        end
    end
}