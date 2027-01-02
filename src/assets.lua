--#region Colors and Gradients
Menagerie.C = {
	MNGY_INSIDE  = HEX('F9E79F'), -- inner swirl
	MNGY_MIDDLE  = HEX('FFABAB'), -- band blended between the other two
	MNGY_OUTSIDE = HEX('FF6F91'), -- outer swirl

	MNGY_SHIELDS_LC = HEX('804299'),

	MNGY_SEA_BUNNY_TRADE = HEX('10226e'),
}

SMODS.Gradient {
	key = "suits",
	colours = {
		G.C.SUITS.Spades,
		G.C.SUITS.Hearts,
		G.C.SUITS.Clubs,
		G.C.SUITS.Diamonds
	},
	cycle = 8,
}

G.ARGS.LOC_COLOURS["mngy_suits"] = SMODS.Gradients['mngy_suits']

SMODS.Gradient({
	key = "text_rainbow",
	cycle = 10,
	colours = {
		HEX("FFB0B2"),
		HEX("FFD7B0"),
		HEX("FFFAB0"),
		HEX("BFFFB0"),
		HEX("B0FFED"),
		HEX("B0E7FF"),
		HEX("B0B0FF"),
		HEX("E0B0FF"),
	},
})

Menagerie.mod.badge_colour = SMODS.Gradients['mngy_text_rainbow']
G.ARGS.LOC_COLOURS["mngy_mod"] = SMODS.Gradients['mngy_text_rainbow']

--#endregion

--#region Shaders
SMODS.Shader({
	key = 'confetti_menu_bg',
	path = 'confetti_menu_bg.fs',
	original_key = 'confetti_menu_bg'
})

-- Vanilla 'splash' shader with three positional bands (inside/middle/outside)
SMODS.Shader({
	key = 'menu_bg',
	path = 'menu_bg.fs'
})

SMODS.Shader({
	key = 'ghostly',
	path = 'ghostly.fs'
})
--#endregion

--#region Sprites

SMODS.Atlas {
	key = 'decks',
	path = 'decks.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'sunken',
	path = 'Soggy Deck.png',
	px = 71,
	py = 98
}

SMODS.Atlas {
	key = 'cloudy-stormy',
	path = 'cloudy-stormy.png',
	px = 71,
	py = 95,
	--atlas_table = 'STATE_ATLAS'
}

SMODS.Atlas {
	key = 'jokers_common',
	path = 'jokers_common.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'punch_card',
	path = 'punch_card.png',
	px = 69,
	py = 93
}

SMODS.Atlas {
	key = 'yield',
	path = 'yield.png',
	px = 99,
	py = 98
}

SMODS.Atlas {
	key = 'seeds',
	path = 'sowing_seeds.png',
	px = 71,
	py = 95,
	atlas_table = 'STATE_ATLAS'
}

SMODS.Atlas {
	key = 'jokers_uncommon',
	path = 'jokers_uncommon.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'beat_swap',
	path = 'jokers_uncommon.png',
	px = 71,
	py = 95,
	atlas_table = 'STATE_ATLAS'
}

SMODS.Atlas {
	key = 'trapdoor',
	path = 'trapdoor.png',
	px = 68,
	py = 97
}

SMODS.Atlas {
	key = 'jokers_rare',
	path = 'jokers_rare.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'pro_skater',
	path = 'pro_skater.png',
	px = 73,
	py = 73
}

SMODS.Atlas {
	key = 'suits',
	path = 'suits.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'enhancements',
	path = 'enhancements.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'stone',
	path = 'Stone Layers.png',
	px = 71,
	py = 95,
	atlas_table = 'STATE_ATLAS'
}

SMODS.Atlas {
	key = 'stone_static',
	path = 'Stone Layers.png',
	px = 71,
	py = 95,
}

SMODS.Atlas {
	key = 'consumables',
	path = 'Consumables.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'stickers',
	path = 'stickers.png',
	px = 71,
	py = 95
}

SMODS.Atlas {
	key = 'tags',
	path = 'Tags.png',
	px = 34,
	py = 34
}

SMODS.Atlas {
    key = 'blinds',
    path = "Blinds.png",
    atlas_table = 'ANIMATION_ATLAS',
    frames = 21,
    px = 34,
    py = 34
}

SMODS.Atlas {
	key = 'ui_assets',
	path = 'ui_assets.png',
	px = 18,
	py = 18
}

SMODS.Atlas {
	key = 'stakes',
	path = 'stakes.png',
	px = 29,
	py = 29
}

SMODS.Atlas {
	key = 'logo_bg',
	path = 'Logo_Background.png',
	px = 500,
	py = 105
}

SMODS.Atlas {
	key = 'logo_wordmark',
	path = 'Logo_Wording.png',
	px = 500,
	py = 91
}

-- Placeholders

SMODS.Atlas {
	key = 'placeholders',
	path = 'placeholders.png',
	px = 71,
	py = 95
}

--#endregion

--#region Sounds
for i = 1, 3 do
	SMODS.Sound {
		key = 'combo'..i,
		path = 'combo'..i..'.ogg'
	}
end

SMODS.Sound {
	key = 'combo_finish',
	path = 'combo_finish.ogg'
}

SMODS.Sound {
	key = 'combo_fail',
	path = 'combo_fail.ogg'
}

SMODS.Sound {
	key = 'explosion',
	path = 'explosion.ogg'
}

SMODS.Sound {
	key = 'horse',
	path = 'horse.ogg'
}

--#endregion

--#region Prototypes

Menagerie.ThemedBooster = SMODS.Booster:extend {
	kind = 'Themed',
	group_key = 'k_mngy_themed_pack',
	weight = 0.3,
	atlas = 'mngy_placeholders',
    pos = { x = 2, y = 3 },
    config = {
        extra = 2,
        choose = 1
    },
	attributes = {
		'mngy_themed'
	},
	unlocked = false,

	standard_pulls = {
		'j_joker',
		'j_greedy_joker',
		'j_lusty_joker',
		'j_wrathful_joker',
		'j_gluttenous_joker'
	},
	rare_pull = 'j_mngy_envious',

    loc_vars = function(self, info_queue, card)
		info_queue[#info_queue+1] = Menagerie.themed_list(self.standard_pulls, self.rare_pull)
        return { vars = { math.min(card.ability.choose + (G.GAME.modifiers.booster_choice_mod or 0), math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))), math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0)) } }
    end,

	locked_loc_vars = function(self, info_queue, card)
		info_queue[#info_queue+1] = G.P_CENTERS[self.rare_pull]
		return { vars = { localize{ set = 'Joker', type = 'name_text', key = self.rare_pull } } }
	end,

	create_card = function(self, card, i)
		local key = pseudorandom_element(self.standard_pulls, 'mngy_themed_standard_'..i) -- Currently does not block on purpose

		if pseudorandom('mngy_themed_rare_'..i) > 0.997 then
			key = self.rare_pull
		end

        return SMODS.create_card({ key = key, area = G.pack_cards, skip_materialize = true })
    end,

	check_for_unlock = function(self, args)
		if args.type == 'win' then
			return next(SMODS.find_card(self.rare_pull))
		end
	end
}

--#endregion