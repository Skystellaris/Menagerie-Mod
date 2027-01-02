--Load Joker Display Definitions if JokerDisplay exists
if JokerDisplay then
	for _, v in pairs(NFS.getDirectoryItems(Menagerie.mod.path .. "localization/joker_display_definitions/")) do
		assert(SMODS.load_file("localization/joker_display_definitions/" .. v, Menagerie.mod.id))()
	end
end

return {
	descriptions = {
		Back = {
			b_mngy_stacked = {
				name = 'Stacked Deck',
				text = {
					'Cards held in hand at',
					'the {C:attention}end of a round{} are',
					'{C:attention}drawn first{} at the',
					'beginning of {C:attention}the next round{}'
				}
			},

			b_mngy_sightseeing = {
				name = "Sightseeing Deck",
				text = {
					'{C:mngy_mod}Menagerie{} Jokers are {X:attention,C:white}#1#X{}',
					'more likely to appear',
					'{C:attention}+2{} hand size if a',
					'{C:mngy_mod}Menagerie{} Joker held'
				}
			},

			b_mngy_seeded = {
				name = 'Seeded Deck',
				text = {
					'{C:attention}+1{} hand size for',
					'each empty {C:attention}Joker slot{}'
				},
				unlock = {
					'Have a hand size',
					'of at least {C:attention}12'
				}
			},

			b_mngy_accretion = {
				name = 'Accretion Deck',
				text = {
					'Level up {C:attention}every{} Poker Hand',
					'when a {C:attention}Boss Blind{} is defeated',
					'{C:planet}Planet{} cards and {C:attention}Celestial Packs{}',
					'cannot appear in the Shop'
				},
				unlock = {
					'{C:attention}Level Up{} a Hand',
					'to level {C:attention}10'
				}
			},

			b_mngy_echo = {
				name = 'Echo Deck',
				text = {
					'{C:red}#2#{} Joker Slot',
					'Start with {C:attention,T:j_invisible}#1#'
				},
				unlock = {
					'Lose a {C:attention}Joker Slot',
				}
			},

			b_mngy_loaned = {
				name = 'Loaned Deck',
				text = {
					"Go up to {C:red}-$#1#{} in debt",
					"Set {C:money}money{} to {C:red}$0",
					"when selecting {C:attention}Boss Blind{}"
				}
			},

			b_mngy_hodgepodge = {
				name = 'Hodgepodge Deck',
				text = {
					'All Jokers are {C:attention}guaranteed',
					'to have an {C:attention}editon{} or a {C:attention}sticker.',
					'Start run with a',
					'{C:blue}Common{} Joker with {C:attention}both{}'
				}
			},

			b_mngy_padded = {
				name = 'Padded Deck',
				text = {
					'Starting Deck includes {C:mngy_shields}Shields{},',
					'{C:attention}14{} random cards start',
					'with one random {C:attention}modification{}'
				},
				unlock = {
					'Discover all',
					'{C:mngy_mod}Menagerie {C:tarot}Tarots'
				}
			},

			b_mngy_white = {
				name = 'White Deck',
				text = {
					"{C:attention}+1{} card selection limit"
				}
			},

			b_mngy_cloudy = {
				name = 'Cloudy Deck'
			},

			b_mngy_stormy = {
				name = 'Stormy Deck'
			},

			b_mngy_battle = {
				name = 'Battle Deck',
				text = {
					"{C:red}#1#{} discards",
					"every round",
					"Deck contains only",
					"{C:clubs}Clubs{} and {C:mngy_shields}Shields"
				},
				unlock = {
					'Have a full Set of',
					'{C:mngy_shields}Shield{} Cards in',
					'the Deck'
				}
			},

			b_mngy_stranded = {
				name = 'Stranded Deck',
				text = {
					'{C:red}Destroyed{} Jokers',
					'can no longer appear'
				},
				unlock = {
					'Discover {C:attention}20',
					'{C:mngy_mod}Menagerie{} Jokers'
				}
			},

			b_mngy_null = {
				name = 'Null Deck',
				text = {
					'All {C:attention}listed {C:green,E:1,S:1.1}probabilities',
					'are set to {C:attention}0{}'
				},
				unlock = {
					'Discover {C:attention}100',
					'{C:mngy_mod}Menagerie{} Jokers'
				}
			},

			b_mngy_cookie = {
				name = 'Cookie Deck',
				text = {
					'All {C:attention}consumables{} give',
					'{C:money}$#1#{} when used',
				},
				unlock = {
					'Discover {C:attention}50',
					'{C:mngy_mod}Menagerie{} Jokers'
				}
			},

			b_mngy_splatterpaint = {
				name = 'Splatterpaint Deck',
				text = {
					'Starting Deck includes {C:mngy_shields}Shields.',
					'When a {C:attention}Boss Blind{} is defeated,',
					'a random Suit in your Deck',
					'becomes {C:attention}another{} random suit'
				},
				unlock = {
					'Discover {C:attention}75',
					'{C:mngy_mod}Menagerie{} Jokers'
				}
			},

			b_mngy_perfection = {
				name = 'Perfection Deck',
				text = {
					"{C:blue}#1#{} hands and {C:red}#2#{} discards",
					"every round",
					"Start with only",
					"{C:attention}one{} random suit"
				},
				unlock = {
					'Win a {C:money}Gold Stake{} run',
					'on {C:attention}any{} deck'
				}
			},

			b_mngy_hopscotch = {
				name = 'Hopscotch Deck',
				text = {
					'{C:red}#1#{} Shop Slots.',
					'Creates {C:attention}+#2#{} extra',
					'Skip Tags when skipping'
				}
			},

			b_mngy_mechanical = {
				name = 'Mechanical Deck',
				text = {
					'Start run with a',
					'{C:attention,T:tag_buffoon}Buffoon Tag{}.',
					'{C:attention}+#1#{} Consumable Slots.',
					'{C:attention}Jokers{} cannot appear',
					'in the shop',
				},
				unlock = {
					'Win a run',
					'on {C:attention,T:b_mngy_white}White Deck',
				}
			},

			b_mngy_sunken = {
				name = 'Sunken Deck',
				text = {
					'Start run with a {C:dark_edition}Negative {C:attention,T:j_splash}Splash{}.',
					'{C:red}Discarded{} cards are sent to',
					'the bottom of the {C:attention}Deck'
				},
				unlock = {
					'Win a run',
					'with {C:attention,T:j_splash}Splash'
				}
			},

			b_mngy_hollow = {
				name = 'Hollow Deck',
				text = {
					'{C:attention,T:mngy_empty,T_set:Other}Empty Jokers{} are {X:attention,C:white}#1#X{}',
					'more likely to appear',
				},
				unlock = {
					'Win a run',
					'with an {C:attention,T:mngy_empty,T_set:Other}Empty Joker'
				}
			},

			b_mngy_ball_cup = {
				name = 'Ball-Cup Deck',
				text = {
					'{C:attention}+#1#{} Boosters in Shop.',
					'Shop Boosters are {C:attention}flipped{}',
					'and {C:attention}shuffled{}'
				},
				unlock = {
					'Win a run',
					'on {C:attention,T:b_mngy_hodgepodge}Hodgepodge Deck',
				}
			},

			b_mngy_tilled = {
				name = 'Tilled Deck',
				text = {
					'Start with {C:attention,T:j_mngy_sowing_seeds}#1#',
					'and {C:money}$#2#{}.',
					'Earn {C:red}no money{} from',
					'{C:attention}beating blinds{}, {C:attention}interest{},',
					'or {C:attention}remaining hands'
				}
			},

			b_mngy_strata = {
				name = 'Strata Deck',
				text = {
					'{C:attention,T:m_stone}Stone Cards{} are',
					'retriggered {C:attention}1{} time.',
					'{C:tarot,T:c_tower}The Tower{} is more common'
				},
				unlock = {
					'Obtain a {C:attention}Fossil Card',
				}
			},
			
			b_mngy_dragon_scale = {
				name = 'Dragon Scale Deck',
				text = {
					'Start run with',
					'{C:attention,T:v_mngy_exotic_attraction}Exotic Attraction{} and',
					'{C:attention,T:v_mngy_menagerie}Menagerie{}'
				},
				unlock = {
					'Win a run',
					'on {C:attention,T:b_mngy_loaned}Loaned Deck',
				}
			},
			
			b_mngy_inscrypted = {
				name = 'Inscrypted Deck',
				text = {
					'Create a {C:attention,T:j_mngy_squirrel}Squirrel Joker',
					'every ante',
					'{C:inactive}(Must have room)'
				},
				unlock = {
					'Win a run',
					'on {C:attention,T:b_mngy_stacked}Stacked Deck',
				}
			},

			b_mngy_advent = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8'
				}
			},

			--#region Advent variants
			b_mngy_advent_1 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}Create 1 random tag'
				}
			},

			b_mngy_advent_2 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}Create 3 {C:dark_edition,s:0.8,T:e_negative}Negative {C:attention,s:0.8,T:c_mngy_falling_star}Falling Stars'
				}
			},

			b_mngy_advent_3 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}+1 Discard'
				}
			},

			b_mngy_advent_4 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}Create 1 {C:attention,s:0.8,T:tag_ethereal,T_set:Tag}Ethereal Tag'
				}
			},

			b_mngy_advent_5 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}+1 Hand Size'
				}
			},

			b_mngy_advent_6 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}Level up every Hand'
				}
			},

			b_mngy_advent_7 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}Apply a random Voucher'
				}
			},

			b_mngy_advent_8 = {
				name = 'Advent Deck',
				text = {
					'Produces {C:attention}gifts{} after',
					'each {C:attention}Boss Blind,',
					'stopping after {C:attention}Ante 8',
					'{C:inactive,s:0.8}Next reward:',
					'{C:inactive,s:0.8}Give a random held Joker {C:dark_edition,s:0.8,T:e_negative}Negative'
				}
			},
			--#endregion
		},

		Enhanced = {
			m_mngy_doodle = {
				name = 'Doodle Card',
				text = {
					'Never scores.',
					'{C:green}#1# in #2#{} chance to {C:attention}retrigger{}',
					'each adjacent card {C:attention}#3#{} time',
					'{s:0.8,C:inactive}(Cannot retrigger other doodle cards)'
				}
			},

			m_mngy_aurora = {
				name = 'Aurora Card',
				text = {
					'{X:mult,C:white}X1.0{} Mult, gains',
					'{X:mult,C:white}X0.1{} Mult per previously',
					'scored {C:attention}Aurora Card{} this hand',
					'{C:inactive,s:0.8}(Counts itself)'
				}
			},

			m_mngy_confetti = {
				name = 'Confetti Card',
				text = {
					'When scored, changes to a',
					'random {C:attention}Suit{}.',
					'Gives {X:red,C:white}X#1#{} per change',
					'{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive} Mult)',
				}
			},

            m_mngy_stone = {
                name="Stone Card",
                text={
                    "{C:chips}+#1#{} Chips, no rank or suit.",
					"{C:attention}Cracks{} when retriggered,",
					"breaking open after {C:attention}4{} cracks.",
					"Broken {C:attention}Stone Cards{} may contain",
					"{C:attention}Fossils{} or give {C:money}$10"
                },
            },

			m_mngy_fossil_trex = {
				name = "Fossil Card",
				text = {
					{'No rank or suit,',
					'always {C:attention}Fragile{}'},
					{'{C:attention,E:1,s:1.1}T-Rex',
					'{X:mult,C:white}X#1#{} Mult'}
				}
			},

			m_mngy_fossil_helix = {
				name = "Fossil Card",
				text = {
					{'No rank or suit,',
					'always {C:attention}Fragile{}'},
					{'{C:attention,E:1,s:1.1}{C:attention,E:1,s:1.1}Ammonite',
					'{C:money}$#1#{} when scored,',
					'{C:money}$#2#{} when held in hand'}
				}
			},

			m_mngy_fossil_bird = {
				name = "Fossil Card",
				text = {
					{'No rank or suit,',
					'always {C:attention}Fragile{}'},
					{'{C:attention,E:1,s:1.1}Archaeopteryx',
					'{C:green}1 in 2{} chance to create',
					'a {C:tarot}Tarot{} Card when scored',
					'{C:inactive}(Must have room)'}
				}
			},
		},

		Tarot = {
			c_mngy_comet = {
				name = "The Comet",
				text = {
					"Converts up to",
					"{C:attention}#1#{} selected cards",
					"to {V:1}#2#{}",
				},
			},

			c_mngy_daydream = {
				name = "The Daydream",
				text = {
					"Enhances {C:attention}#1#{}",
					"selected card to",
					"{C:attention}#2#s",
				},
			},

			c_mngy_celebration = {
				name = "The Celebration",
				text = {
					"Enhances {C:attention}#1#{}",
					"selected cards to",
					"{C:attention}#2#s",
				},
			},

			c_mngy_night = {
				name = "The Night",
				text = {
					"Enhances {C:attention}#1#{}",
					"selected cards to",
					"{C:attention}#2#s",
				},
			},

			c_mngy_piggy_bank = {
				name = 'Piggy Bank',
				text = {
					'All held consumables gain',
					'{C:money}$#1#{} of sell value'
				}
			}
		},

		Planet = {
			c_mngy_falling_star = {
				name = 'Falling Star',
				text = {
					'{C:green}#1# in #2#{} chance to create a',
					'random {C:dark_edition}Negative {C:planet}Planet{} card'
				}
			},

			c_mngy_sedna = {
				name = 'Sedna',
				text = {{
					'Transfers {C:attention}1{} level of the',
					'{C:attention}lowest level{} poker hand to',
					'the {C:attention}most played{} poker hand'
				}, {
                    "{S:0.8}({S:0.8,V:1}lvl.#1#{S:0.8}){} Level up",
                    "{C:attention}#2#",
                    "{C:mult}+#3#{} Mult and",
                    "{C:chips}+#4#{} chips",
				}}
			},

			c_mngy_rogue_planet = {
				name = 'Rogue Planet',
				text = {
					'Creates a',
					'{C:attention}Rogue Tag{}',
				}
			}
		},

		Spectral = {
			c_mngy_spectrometer = {
				name = 'Spectrometer',
				text = {
					'{C:red}Destroy{} all cards that',
					'share the {C:attention}Rank{} of',
					'{C:attention}#1#{} selected card'
				}
			},

			c_mngy_possession = {
				name = 'Possession',
				text = {
					'Add {C:dark_edition}Negative{} to',
					'a random {C:attention}Consumable'
				}
			},

			c_mngy_ambrosia = {
				name = 'Ambrosia',
				text = {
					'Creates a random',
					'{C:attention}Food{} Joker with',
					'an {C:dark_edition}Edition'
				}
			},

            c_mngy_reincarnation={
                name= "Reincarnation",
                text={
                    "Add a {C:attention}Green Seal{}",
                    "to {C:attention}#1#{} selected",
                    "card in your hand",
                },
            },

            c_mngy_dowsing_rod={
                name= "Dowsing Rod",
                text={
                    "Add a {C:attention}Orange Seal{}",
                    "to {C:attention}#1#{} selected",
                    "card in your hand",
                },
            },

			c_mngy_white_hole = {
				name = 'White Hole',
				text = {
					'{C:red}Downgrade{} every {C:attention}poker hand',
					'by {C:attention}1{} level and upgrade your',
					'{C:attention}most played{} poker hand by',
					'number of levels {C:attention}decreased',
					'{C:inactive}(Currently: #1#)'
				}
			}
		},

		Joker = {
			-- Common
			j_mngy_jollibee = {
				name = 'Jollibee',
				text = {
					'{C:chips}+#1#{} Chips'
				}
			},

			j_mngy_apprentice = {
				name = 'Apprentice',
				text = {
					'{C:attention}+#1#{} Booster Pack',
					'in Shop'
				}
			},

			j_mngy_rorschach = {
				name = 'Rorschach Joker',
				text = {
					'{C:spades}Spade{} cards are',
					'treated as {C:mngy_suits}any suit{}'
				}
			},

			j_mngy_coffee = {
				name = 'Coffee',
				text = {
					'{C:attention}Retriggers{} the Joker',
					'to the left {C:attention}1{} time',
					'for the next {C:attention}#1#{} hand(s)'
				},
				unlock = {
					'Copy {C:attention}Blueprint\'s',
					'effect'
				}
			},

			j_mngy_cherry_on_top = {
				name = 'Cherry On Top',
				text = {
					'When a {C:attention}Boss Blind{}',
					'is defeated, {C:attention}level up{} the',
					'last played hand by {C:attention}#1#{} levels',
					'and {C:red}consume{} this Joker'
				}
			},

			j_mngy_twin_pop = {
				name = 'Twin Pop',
				text = { {
					'Levels up {C:attention}#1#{} by',
					'{C:attention}#2#{} level when #1#',
					'is played for',
					'the next {C:attention}#3#{} round(s)', },
					{ '{C:red}Melts{} into {C:attention}two halves{}',
						'when depleted' }
				}
			},

			j_mngy_half_pop_l = {
				name = 'Left-Pop',
				text = {
					'Levels up {C:attention}#1#{} by',
					'{C:attention}#2#{} level when #1#',
					'is played for',
					'the next {C:attention}#3#{} round(s)',
				}
			},

			j_mngy_half_pop_r = {
				name = 'Right-Pop',
				text = {
					'Levels up {C:attention}#1#{} by',
					'{C:attention}#2#{} level when #1#',
					'is played for',
					'the next {C:attention}#3#{} round(s)',
				}
			},

			j_mngy_doppler = {
				name = 'Doppler Effect',
				text = {
					'{X:mult,C:white,s:1.4}X#1#{}',
					'When score {C:attention}catches fire{},',
					'swap to {X:mult,C:white}X#2#{}'
				}
			},

			j_mngy_concord = {
				name = 'Concord',
				text = {
					'{C:chips}#1#{} Chips',
					'{C:green}#2# in #3#{} chance this',
					'card {C:red}goes extinct{} and',
					'gives an {C:attention}adjacent{} Joker',
					'a random {C:dark_edition}Edition{}',
					'at end of round'
				}
			},

			j_mngy_lemnia = {
				name = 'Lemnia',
				text = {
					'When a hand is played,',
					'gives an {C:attention}adjacent{} Joker',
					'a random {C:dark_edition}Edition{}',
					'{C:green}#1# in #2#{} chance this',
					'card is {C:red}destroyed{}',
					'at end of round'
				}
			},

			j_mngy_bottled_water = {
				name = 'Bottled Water',
				text = {
					'{C:money}Sell{} this Joker during',
					'a round to gain',
					'{C:blue}+#1#{} Hands for the round'
				}
			},

			j_mngy_envious = {
				name = "Envious Joker",
				text = {
					"Played cards with",
					"{C:mngy_shields}#2#{} suit give",
					"{C:mult}+#1#{} Mult when scored",
				},
				unlock = {
					'Add a {C:mngy_shields}Shield card',
					'to the Deck'
				}
			},

			j_mngy_paint_by_numbers = {
				name = 'Paint By Numbers',
				text = {
					'Each scoring {C:attention}Numbered card{}',
					'gives {C:chips}+#1#{} Chips for each',
					'unique scoring {C:attention}Suit'
				}
			},

			j_mngy_punch_card = {
				name = 'Punch Card',
				text = {
					'When {C:attention}Blind{} is selected,',
					'{C:green}#1# in #2#{} chance to create',
					'a {C:attention}#3#.',
					'Chance increases by {C:green}+#4#{}',
					'if chance {C:attention}fails{}, resets',
					'to {C:red}0{} when {C:attention}succeeding{}'
				}
			},

			j_mngy_yield = {
				name = 'Yield Sign',
				text = {
					'{C:blue}Hands{}, {C:red}discards{}, and',
					'{C:attention}hand size{} cannot be {C:attention}reduced',
					'by {C:attention}active{} Jokers or Blinds when held'
				},
				unlock = {
					'Lose a run to',
					'{C:attention}The Manacle{}, {C:attention}The Water{},',
					'or {C:attention}The Needle{}'
				}
			},

			j_mngy_astral_projection = {
				name = 'Astral Projection',
				text = {
					'See top {C:attention}#1#{} cards',
					'in the Deck'
				}
			},

			j_mngy_dart_monkey = {
				name = 'Dart Monkey',
				text = {}
			},

			j_mngy_battersby = {
				name = 'Big Battersby',
				text = {
					"{X:mult,C:white}X#1#{} Mult for",
					"each {C:attention}Joker{} card",
					"excluding itself",
					"{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive} Mult)",
				}
			},

			j_mngy_blank_check = {
				name = 'Blank Check',
				text = {
					'Gives {C:money}$#1#{} to {C:money}$#2#',
					'at end of round'
				}
			},

			j_mngy_earthworm = {
				name = 'Earthworm',
				text = {
					'{X:chips,C:white}X#1#{} Chips on {C:attention}first',
					'{C:attention}hand{} of round'
				}
			},

			j_mngy_collectable = {
				name = 'Collectable Joker',
				text = {
					{'Gains {C:mult}+#1#{} Mult for each',
					'unique poker hand played',
					'this Ante while held',
					'{C:inactive}(Currently: {C:mult}+#3#{C:inactive} Mult)',},
					{'When {C:attention}#2#{} unique poker hands',
					'are played, this card gains',
					'a random {C:dark_edition}Edition',}
				},
				unlock = {
					'Win a run with',
					'all held Jokers',
					'having an {C:dark_edition}Edition'
				}
			},

			j_mngy_cardboard = {
				name = 'Cardboard Joker',
				text = {
					'Gives {X:mult,C:white}X#1#{} Mult at the',
					'end of {C:attention}final hand{} of round if',
					'total score will not beat blind.',
					'{C:red}Self destructs{} on trigger'
				},
				unlock = {
					'Lose a run to a',
					'{C:attention}Finisher Boss{}',
					'while scoring at least',
					'{C:attention}75%{} of the blind size'
				}
			},

			j_mngy_left_mitten = {
				name = 'Left Mitten',
				text = {
					'If the {C:attention}leftmost{} scoring card',
					'is the {C:attention}lowest{} scoring rank,',
					'it and this Joker',
					'permanently gain {C:mult}+#1#{} Mult',
					'{C:inactive}(Currently: {C:mult}+#2#{C:inactive} Mult)',
				}
			},

			j_mngy_clownfish = {
				name = 'Clownfish',
				text = {
					'{C:attention}Doubles{} the {C:chips}Chip{} values',
					'of played cards'
				}
			},

            j_mngy_jeanie = {
                name = 'Jeanie',
                text = {
                    'In the first {C:attention}3{} hands',
					'of a round, give',
                    '{C:chips}+#1#{} Chips, {C:mult}+#2#{} Mult,',
                    'and {C:money}$#3#{} respectively'
                }
            },

			j_mngy_poodle = {
				name = 'Poodle',
				text = {
					'{C:chips}+#1#{} Chips.',
					'{C:red}Pops{} if score',
					'{C:attention}catches fire'
				},
				unlock = {
					'Have a score',
					'{C:attention}catch fire'
				}
			},

			j_mngy_postcard = {
				name = 'Postcard',
				text = {
					'When {C:money}sold{}, this Joker will appear',
					'in the {C:attention}next Ante\'s Shop{} and gain',
					'{C:chips}+20{} Chips for the rest',
					'of the run',
					'{C:inactive}(Currently: {C:chips}+#1#{C:inactive} Chips)',
				},
				unlock = {
					'Sell {C:attention}16{} Jokers',
					'in a single run'
				}
			},

			j_mngy_cuckoo_egg = {
				name = 'Cuckoo Egg',
				text = {
					'{C:attention}Egg{} cannot increase',
					'its {C:attention}sell value{} when held.',
					'Gains {C:red}#1#${} of {C:attention}sell value{}',
					'at end of round'
				},
				unlock = {
					'This Joker might be',
					'{C:attention}laid{} by another',
					'Joker'
				}
			},

			j_mngy_robins_nest = {
				name = 'Robin\'s Nest',
				text = {
					'Creates an {C:attention}Egg{} when',
					'a {C:attention}Boss Blind{} is defeated'
				}
			},

			j_mngy_ante_beats = {
				name = { 'Ante Beats to', 'Play/Win to' },
				text = {
					"{C:mult}+#1#{} Mult per discard",
					"{C:mult}-#2#{} Mult per hand played",
					"{C:inactive}(Currently: {C:mult}+#3#{C:inactive} Mult)",
				}
			},

			j_mngy_special_delivery = {
				name = 'Special Delivery',
				text = {
					'When acquired, select a',
					'{C:tarot}Tarot{} or {C:planet}Planet{} card.',
					'After {C:attention}#1#{} rounds, sell this',
					'card to {C:attention}create{} the chosen card',
                    "{C:inactive}(Currently {C:attention}#2#{C:inactive}/#1#)",
					'{C:inactive,s:0.8}(Card to spawn: #3#)',
				}
			},

			j_mngy_mob_mentality = {
				name = 'Mob Mentality',
				text = {
					'Scored cards have a',
					'{C:green}#1# in #2#{} chance to be',
					'retriggered {C:attention}#3#{} time if',
					'the previous scored card',
					'shares a {C:attention}Suit'
				}
			},

			j_mngy_flower_patch = {
				name = 'Flower Patch',
				text = {
					'{C:mult}+#1#{} Mult if played hand',
					'contains {C:attention}3 or more{} Suits'
				}
			},

			j_mngy_compressed = {
				name = 'Compressed Joker',
				text = {
					'{X:mult,C:white}X#1#{} Mult.',
					'Mult {C:attention}degrades',
					'at end of round',
					'{C:inactive,s:0.8}(Cannot go below X1)'
				}
			},

			j_mngy_double_dip = {
				name = 'Double Dipped Cone',
				text = {
					'{C:chips}+#1#{} Chips per',
					'{C:attention}Double Down{} this run',
                    '{C:inactive}(Currently {C:chips}+#2#{C:inactive})',
				}
			},

			j_mngy_jonkler = {
				name = 'Jonkler',
				text = {
					'{X:chips,C:white}X#1#{} Cihps'
				}
			},

			j_mngy_jokitty = {
				name = 'Jokitty',
				text = {}
			},

			j_mngy_goskitty = {
				name = 'Goskitty',
				text = {}
			},

			j_mngy_jokaranda = {
				name = {'Professor', 'Jokaranda'},
				text = {
					'{C:attention}Buffoon Packs{} are',
					'{C:money}$#1#{} cheaper and',
					'contain {C:attention}#2#{} extra choice'
				}
			},

			j_mngy_squirrel = {
				name = 'Squirrel Joker',
				text = {
					'{C:red,E:1}Sacrifice{} all held',
					'{C:attention}Squirrel Jokers{} to',
					'create a random {C:attention}Joker{}',
					'with a {C:attention}rarity{} based',
					'on number sacrificed'
				}
			},

			-- Uncommon
			j_mngy_magician = {
				name = 'Magician',
				text = {
					'{C:attention}+#1#{} Voucher',
					'in Shop'
				}
			},

			j_mngy_druid = {
				name = 'Druid',
				text = {
					'{C:money}+$#1#{} dollars per {C:blue}Hand',
					'at end of round',
					'{C:red}-#2#{} interest cap'
				}
			},

			j_mngy_overdrive_aces = {
				name = 'Overdrive Aces',
				text = {
					'{C:attention}Aces{} can fill the gaps',
					'in {C:attention}straights{} and connect',
					'{C:attention}Kings{} to {C:attention}2s{}',
					'{C:inactive,s:0.8}(Ex: 2, A, K, Q, J) '
				}
			},

			j_mngy_sowing_seeds = {
				name = 'Sowing Seeds',
				text = {
					'When {C:money}sold{}, create a',
					'{V:1}#1#{} Joker.',
					'Rarity {C:attention}increases{} if',
					'every rank is {C:red}discarded{}',
					'in a single round'
				}
			},

			j_mngy_earthrise = {
				name = 'Earthrise',
				text = {
					'Every {C:blue}Hand{} is considered',
					'the {C:attention}first{} hand of the round.',
					'Every {C:red}Discard{} is considered',
					'the {C:attention}first{} discard of the round'
				},
				unlock = {
					'Win a run where',
					'max {C:blue}Hands{} equal',
					'max {C:red}Discards'
				}
			},

			j_mngy_wanted_target = {
				name = 'WANTED Joker',
				text = {
					'When {C:attention}Blind{} is set,',
					'selects a {C:green}random{} card',
					'from the {C:attention}Deck{}.',
					'{C:red}Discard{} the selected card',
					'to {C:red}destroy{} it, or {C:blue}play{} the',
					'selected card to give {C:money}$#1#{}',
					'{C:inactive}Target:{} #2# of {V:1}#3#{}'
				}
			},

			j_mngy_wanted = {
				name = 'WANTED Joker',
				text = {
					'When {C:attention}Blind{} is set,',
					'selects a {C:green}random{} card',
					'from the {C:attention}Deck{}.',
					'{C:red}Discard{} the selected card',
					'to {C:red}destroy{} it, or {C:blue}play{} the',
					'selected card to give {C:money}$#1#{}',
					'{C:inactive}Target: None{}'
				}
			},

			j_mngy_swiss_cheese = {
				name = 'Swiss Cheese Joker',
				text = {
					'Each scoring {C:attention}2{}, {C:attention}3{}, and {C:attention}4',
					'is returned to the',
					'{C:attention}top{} of the {C:attention}Deck'
				}
			},

			j_mngy_missing = {
				name = 'Missing Joker?',
				text = {
					'{C:inactive}???'
				},
				unlock = {
					'{C:attention}Click{} this card',
					'to unlock',
				}
			},

			j_mngy_hang_10 = {
				name = 'Hang 10!',
				text = {
					'{C:green}#1# in #2#{} chance to',
					'create a {C:tarot}#4#{}',
					'after hand is scored',
					'Chance {C:attention}increases{} by {C:green}#3#{}',
					'for each {C:attention}10{} scored',
					'{C:inactive,s:0.8}(Chance resets at end of round)'
				}
			},

			j_mngy_lucky_clover = {
				name = 'Lucky Clover',
				text = {
					'{C:attention}Lucky Cards{} have an',
					'additional {C:green}#1# in #2#{} chance to',
					'give {X:mult,C:white}X#3#{} Mult',
					'and a {C:green}#4# in #5#{} chance to',
					'give this Joker {C:green}+#6#{} to',
					'{C:attention}Lucky Card{} {C:green,E:1,S:1.1}probabilities',
					'{C:inactive}(Max of {C:green}+#7#{C:inactive},',
					'{C:inactive}Currently: {C:green}+#8#{C:inactive})'
				}
			},

			j_mngy_magnetism = {
				name = 'Magnetism',
				text = {
					'When a {C:attention}#1#{}',
					'is drawn, draw one {C:attention}extra',
					'{C:attention}#1#{} from the deck',
					'if one is available'
				},
				unlock = {
					'Have more cards held',
					'in hand than hand size',
					'while holding a',
					'{C:attention}Steel Card'
				}
			},

			j_mngy_beat_swap_even = {
				name = 'Beat Swap-Metro',
				text = {
					'Retrigger {V:1}Even{}',
					'cards {C:attention}#1#{} time.',
					'{C:attention}Switches{} to {V:2}Odd{} after',
					'a hand is played'
				}
			},

			j_mngy_beat_swap_odd = {
				name = 'Beat Swap-Metro',
				text = {
					'Retrigger {V:1}Odd{}',
					'cards {C:attention}#1#{} time.',
					'{C:attention}Switches{} to {V:2}Even{} after',
					'a hand is played'
				}
			},

			j_mngy_doppelganger = {
				name = 'Doppelganger',
				text = {
					'{C:attention}"When Blind is selected"{} effects',
					'also trigger at {C:attention}end of round{}'
				}
			},

			j_mngy_aerial_ace = {
				name = 'Aerial Ace',
				text = {
					'{C:attention}Aces{} are retriggered, and give',
					'{C:money}$#1#{} when scored on the',
					'{C:attention}first hand{} of a round',
				}
			},

			j_mngy_coin_pusher = {
				name = 'Coin Pusher',
				text = {
					'Discarded {C:attention}Gold Cards{}',
					'each give {C:money}$#1#{}',
					'After discarding {C:attention}#3# Gold Cards{},',
					'give the {C:attention}next{} discarded',
					'hand {C:attention}Gold Seals{}',
					'{C:inactive}(Currently: {V:1}#2#{C:inactive}/#3#)'
				},
				unlock = {
					'Discard {C:attention}5 {C:money}Gold Cards{}',
					'at once'
				}
			},

			j_mngy_desire_path = {
				name = 'Desire Path',
				text = {
					'The {C:attention}last{} hand of',
					'a round is always treated',
					'as a {C:attention}#1#.',
					'If last hand contains',
					'a {C:attention}#2#{}, then',
					'hand is treated as a',
					'{C:attention}#3#{} instead'
				},
				unlock = {
					'Win a run with your',
					'final poker hand being',
					'a {C:attention}Straight Flush'
				}
			},

			j_mngy_3d_glasses = {
				name = 'Now in 3D!',
				text = {
					'Retrigger {C:dark_edition}Foil{} or {C:dark_edition}Holographic{}',
					'cards {C:attention}#1#{} time.',
					'Retrigger each {X:attention,C:white}X2{} times if',
					'scored hand contains {C:attention}both'
				}
			},

			j_mngy_nuclear_option = {
				name = 'Nuclear Option',
				text = {
					"When {C:attention}Blind{} is selected,",
					"set {C:red}discards{} to {C:attention}1{}.",
					"{C:red}Destroy{} all discarded cards",
				},
				unlock = {
					'Destroy {C:attention}20{} cards',
					'in a single run'
				}
			},

			j_mngy_crypto = {
				name = 'Crypto Joker',
				text = {
					'Rerolls cost {C:money}$#1#{} less',
					'where value is equal to this',
					'Joker\'s {C:attention}sell value{}.',
					'{C:attention}Sell value{} decreases by',
					'{C:red}#2#${} every shop'
				}
			},

			j_mngy_stargazing = {
				name = 'Stargazing Joker',
				text = {
					'{C:attention}Aurora Cards{} will also',
					'trigger while {C:attention}held in hand'
				},
				unlock = {
					'Get an {C:attention}Aurora Card',
					'to {X:mult,C:white}X2{} Mult'
				}
			},

			j_mngy_balloon_boy = {
				name = 'Balloon Boy',
				text = {}
			},

			j_mngy_acceleration = {
				name = 'Ace-celeration',
				text = {
					'{C:attention}Aces{} are retriggered {C:attention}once',
					'and have a {C:green}#1# in #2#{} chance to be',
					'retriggered {C:attention}again.{}',
					'Chance increases by {C:green}1{} for',
					'each previously retriggered {C:attention}Ace'
				}
			},

			j_mngy_ofuda = {
				name = 'Ofuda Joker',
				text = {
					'When acquired, select a',
					'{C:attention}Boss Blind{} to {C:red}ban{} for',
					'as long as this Joker',
					'is held',
					'{C:inactive,s:0.8}(Banned Boss: #1#)',
				},
				unlock = {
					'Defeat the',
					'{C:mngy_mod}Iridescent Menagerie',
					'boss blind'
				}
			},

			j_mngy_ace_up_the_sleeve = {
				name = 'Ace Up The Sleeve',
				text = {
					'Creates a random {C:attention}Tag',
					'when played hand is {C:dark_edition}secret',
					'and contains an {C:attention}Ace'
				}
			},

			j_mngy_chameleon = {
				name = 'Chameleon Joker',
				text = {
					'When {C:attention}Blind{} is selected,',
					'this Joker {C:attention}transforms{} into',
					'another random Joker.',
					'{C:green}50%{} chance to transform',
					'into an {C:attention}already owned{} Joker',
					'{C:inactive,s:0.8}(Currently: #1#)',
				},
				unlock = {
					'Hidden within',
					'a {C:dark_edition}???',
				}
			},

			j_mngy_russian_roulette = {
				name = 'Russian Roulette',
				text = {
					{
						'Scored cards have a',
						'{C:green}#1# in #2#{} chance to be {C:red}destroyed'
					},
					{
						'This Joker has a {C:green}#1# in #2#{} chance',
						'to {C:red}self-destruct{} and create',
						'a {C:tarot}Death{} when {C:attention}Blind{} is selected'
					}
				}
			},

			j_mngy_curiosity = {
				name = 'Curiosity',
				text = {
					'{C:attention}Stone Cards{} are',
					'retriggered {C:attention}#1#{} time.',
					'Rarer Stone excavations',
					'are {C:attention}more likely'
				}
			},

			j_mngy_polymelia = {
				name = 'Polymelia',
				text = {
					'{C:attention}+#1#{} card selection limit'
				}
			},

			j_mngy_paleontologist = {
				name = 'Paleontologist',
				text = {
					'{C:attention}Stone Cards{} are {C:attention}cracked{},',
					'and are {C:attention}guaranteed{} to',
					'become {C:attention}Fossil Cards{}'
				},
				unlock = {
					'Play 3 different',
					'{C:attention}Fossil Cards{} in',
					'a single hand'
				}
			},

			j_mngy_shield_bearing = {
				name = 'Shield-Bearing Joker',
				text = {
					'Cards with {C:mngy_shields}Shields{} suit',
					'cannot be {C:red}destroyed{} or {C:red}debuffed'
				}
			},

			j_mngy_bright_geode = {
				name = 'Bright Geode',
				text = {
					'{C:green}#2# in #3#{} chance for',
					'cards held in hand with',
					'{C:mngy_shields}Shields{} suit to',
					'be scored'
				},
				unlock = {
					'Have at least',
					'{C:attention}20 {C:mngy_shields}Shield{} cards',
					'in your Deck'
				}
			},

			j_mngy_stardust = {
				name = 'Stardust',
				text = {
					'Converts {C:attention}#1#%{} of total',
					'{C:chips}Chips{} to {C:mult}Mult{} if current {C:chips}Chips{}',
					'is greater than current {C:mult}Mult{}.',
					'If {C:mult}Mult{} is greater than {C:chips}Chips{},',
					'this Joker gives {C:chips}+#2#{} instead'
				}
			},

			j_mngy_ancestral = {
				name = 'Ancestral Joker',
				text = {
					'At end of round,',
					'all cards remaining in {C:attention}Deck',
					'gain {C:mult}+#1#{} permanent Mult'
				}
			},

			j_mngy_skipping_stone = {
				name = 'Skipping Stone',
				text = {
					'This Joker creates a random',
					'{C:attention}Tag{} when skipping a {C:attention}Blind{},',
					'and {C:attention}doubles{} the random Tag',
					'if the {C:attention}previous Blind{}',
					'was skipped'
				},
				unlock = {
					'Skip the {C:attention}Small{}',
					'and {C:attention}Big{} Blinds',
					'in the same Ante'
				}
			},

			j_mngy_balancing_act = {
				name = 'Balancing Act',
				text = {
					'If played hand is a {C:attention}Two Pair,',
					'balance {C:chips}Chips{} and {C:mult}Mult'
				},
				unlock = {
					'Win a run with',
					'{C:attention}Two Pair{} being the',
					'most played poker hand'
				}
			},

			j_mngy_post_it = {
				name = 'Post-It Joker',
				text = {
					'{C:attention}Use{} this Joker to',
					'{C:attention}save{} a selected Consumable',
					'created by a {C:attention}Booster{}'
				}
			},

			j_mngy_post_it_stored = {
				name = 'Post-It Joker',
				text = {
					'{C:attention}Use{} this Joker to',
					'create its saved {C:attention}Consumable',
					'{C:inactive}(Stored: #1#)'
				}
			},

			j_mngy_bonus_tickets = {
				name = 'Bonus Tickets',
				text = {
					{
						'{C:attention}Bonus Cards{} have a {C:green}#1# in #2#',
						'chance to be retriggered {C:attention}#3#{} time'
					},
					{
						'{C:attention}Bonus Cards{} have a {C:green}#4# in #5#',
						'chance to give {C:money}$#6#{}'
					}
				}
			},

			j_mngy_fashionista = {
				name = 'Fashionista Joker',
				text = {
					'A random Joker gains {C:dark_edition}Foil',
					'when this Joker is acquired.',
					'{C:dark_edition}Foil{} gives an extra',
					'{C:chips}+50{} Chips'
				}
			},

			j_mngy_sun_temple = {
				name = 'Sun Temple',
				text = {
					'{C:attention}Stone Cards{} are treated as',
					'{C:hearts}Hearts{}, {C:diamonds}Diamonds{}, and {C:attention}Aces'
				}
			},

			j_mngy_silver_wind = {
				name = 'Silver Winds',
				text = {
					'Playing a {C:clubs}Club {C:attention}Flush{} has a',
					'{C:green}#1# in #2#{} chance to give {C:money}$#3#{} and',
					'a {C:green}#4# in #5#{} chance to create a',
					'{C:dark_edition}Spectral Card',
				}
			},

			j_mngy_intl_saboteur = {
				name = 'International Saboteur',
				text = {
					'When score {C:attention}catches fire{},',
					'reduce next Blind\'s size by {C:attention}#1#%'
				}
			},

			j_mngy_detective = {
				name = 'Detective',
				text = {
					"After every {C:red}discard{},",
					'one {C:green}random{} card will be',
					'drawn {C:attention}face-down{}.',
					'If a scored card was {C:attention}face-down{},',
					'that card gives {X:mult,C:white}X#1#{} Mult',
					'for every scoring card'
				}
			},

			j_mngy_flashlight = {
				name = 'Flashlight',
				text = {
					'Dragging this Joker over',
					'a {C:attention}face-down{} card',
					'{C:attention}reveals{} it.',
					'If a scored card was',
					'{C:attention}face-down{}, that card',
					'gives {C:chips}+#1#{} Chips',
				}
			},

			j_mngy_treasure_map = {
				name = 'Treasure Map',
				text = {
					{'When a {C:attention}#1#{} is',
					'obtained, {C:red}destroy{} this card and',
					'gain {C:money}$#2#{}, a {C:attention}Golden Joker{},',
					'and a {C:attention}Negative Tag{}'},
					{'{C:attention}#1#{} becomes {C:attention}#3#%{} more common',
					'for each {C:attention}Boss Blind{} defeated',
					'{C:inactive}(Currently: {C:attention}#4#%{C:inactive})'}
				},
				unlock = {
					'Win a run after',
					'skipping at least',
					'{C:attention}5{} Blinds'
				}
			},

			j_mngy_inspiration = {
				name = 'Inspiration',
				text = {
					'{C:attention}Copies{} the ability of',
					'the first Joker in each {C:attention}Shop{}.',
					'If the Shop has no Jokers,',
					'this card becomes {C:attention}Brainstorm{}',
					'until the {C:attention}next{} Shop'
				},
				unlock = {
					'Copy {C:attention}Brainstorm\'s',
					'effect'
				}
			},

			j_mngy_sea_bunny = {
				name = 'Sea Bunny',
				text = {
					'Once per hand, {C:attention}trade{} a',
					'selected {C:attention}Consumable{} for',
					'another of the {C:attention}same type{}'
				}
			},

			j_mngy_sea_mine = {
				name = 'Sea Mine',
				text = {
					'{C:red,E:1}EXPLODES IN #1# SECONDS',
					'{C:attention}Sell{} to defuse'
				},
				unlock = {
					'A certain {C:attention}sea creature',
					'can bring you this {C:dark_edition}special gift{}'
				}
			},

			j_mngy_blacklight = {
				name = 'Blacklight Joker',
				text = {
					'All {C:tarot}Tarot{} cards have a',
					'{C:green}5%{} chance to become',
					'{C:dark_edition}Negative'
				}
			},

			j_mngy_seismograph = {
				name = 'Seismograph',
				text = {
					'{C:attention}Stone Cards{} held in',
					'hand are {C:attention}scored'
				}
			},

			j_mngy_birthday_clown = {
				name = 'Birthday Clown',
				text = {
					'{C:attention}Confetti Cards{} scale',
					'{C:attention}twice{} as fast'
				}
			},

			j_mngy_double_bus = {
				name = 'Double Decker Bus',
				text = {
					'Each played {C:attention}2{} gives',
					'{C:money}$#1#{} when scored.',
                    'Each {C:attention}Double Down{} this ante',
					'{C:attention}doubles{} amount of money given',
                    '{C:inactive}(Currently {C:money}$#2#{C:inactive})',
				}
			},

			j_mngy_shiny_charm = {
				name = 'Shiny Charm',
				text = {
					'Every {C:attention}#1#th {C:inactive}[#2#]{} Joker',
					'seen in the {C:attention}shop{} is',
					'guaranteed to be {C:dark_edition}Negative'
				}
			},

			j_mngy_wings_of_fire = {
				name = 'Wings of Fire',
				text = {
					'Gains {C:money}$#1#{} of {C:attention}sell value',
					'if score {C:attention}catches fire{}.',
					'Gives {C:mult}+Mult{} equal to',
					'this card\'s {C:attention}sell value',
					'{C:inactive}(Currently: {C:mult}+#2# {C:inactive}Mult)'
				}
			},

			j_mngy_blacksmith = {
				name = 'Blacksmith',
				text = {}
			},

			j_mngy_batteries = {
				name = 'Double J Batteries',
				text = {}
			},

			j_mngy_triple_threat = {
				name = 'Triple Threat',
				text = {}
			},

			j_mngy_seven_seas = {
				name = {'Sailing the', 'Seven Seas'},
				text = {}
			},

			-- Rare
			j_mngy_blind_justice = {
				name = 'Blind Justice',
				text = {
					'Each played and unscoring',
					'{C:attention}Face{} card gives {X:mult,C:white}X#1#{} Mult'
				}
			},

			j_mngy_black_cat = {
				name = 'Black Cat',
				text = {
					'Gives {C:money}$#1#{} when',
					'a {C:green}probability {C:red}fails'
				},
				unlock = {
					'Fail {C:attention}3{}',
					'probability checks',
					'in a single hand'
				}
			},

			j_mngy_tetrominoker = {
				name = 'Tetrominoker',
				text = {
					'Draw {C:attention}#1#{} extra cards',
					'at start of round',
					'If a {C:attention}#2#{} is drawn',
					'into first hand, {C:red}destroy{} all',
					'cards in the {C:attention}#2#'
				}
			},

			j_mngy_lovecraftian = {
				name = 'Lovecraftian Joker',
				text = {
					'When {C:attention}Blind{} is selected,',
					'{E:1,C:red}sacrifice{} a random held {C:attention}Consumable',
					'Will {E:1,C:red}sacrifice{} a random held {C:attention}Joker',
					'if no consumables are held',
					'Effect varies depending',
					'on {E:1,C:red}sacrifice{}'
				}
			},

			j_mngy_moon_rabbit = {
				name = 'Moon Rabbit',
				text = {
					'At end of round, create',
					'a {C:dark_edition}Negative {C:attention}Food Joker',
					'or a {C:dark_edition}Negative {C:tarot}The Moon'
				}
			},

			j_mngy_stained_glass = {
				name = 'Stained Glass Joker',
				text = {
					'{C:mngy_suits}Wild Cards{} are',
					'treated as {C:attention}Glass Cards{}.',
					'When a Glass Card {C:red}breaks{},',
					'make a random card',
					'held in hand {C:mngy_suits}Wild{}'
				}
			},

			j_mngy_pro_skater = {
				name = 'Pro Skater',
				text = {
					'Selects {C:attention}3{} random poker hands',
					'at the start of each round',
					'Gains {X:mult,C:white}X#2#{} after playing',
					'all 3 hands {C:attention}consecutively{}',
					'{C:inactive}(Next hand: #3#)',
					'{C:inactive}(Currently: {X:mult,C:white}X#1#{C:inactive})',
				}
			},

			j_mngy_secret = {
				name = 'The Secret',
				text = {
					'{C:dark_edition}???',
				},
				unlock = {
					'Win a run without',
					'playing any {C:dark_edition}secret',
					'poker hands'
				}
			},

			j_mngy_jackolantern = {
				name = 'Jack-O-Lantern',
				text = {
					'Gains {X:mult,C:white}X#1#{} Mult for',
					'each scoring {C:attention}Jack{}',
					'{C:green}#3# in #4#{} chance for each',
					'scoring {C:attention}Jack{} to be {C:red}destroyed{},',
					'{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive})',
				},
				unlock = {
					'Win a run with',
					'no {C:attention}Jacks{} remaining',
					'in the Deck'
				}
			},

			j_mngy_ringleader = {
				name = 'Ringleader',
				text = {
					'{X:mult,C:white}X#1#{} Mult for each',
					'{C:attention}unique{} Joker rarity held',
					'{C:inactive,s:0.8}(Does not count this card)',
					'{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive} Mult)'
				}
			},

			j_mngy_back_to_the_past = {
				name = 'Back to the Past',
				text = {
					'{C:chips}+#1#{} Chips.',
					'If score {C:attention}Catches Fire{},',
					'{C:red}destroy{} this card and',
					'go back {C:attention}#2#{} Ante'
				}
			},

			j_mngy_emergency_evac = {
				name = 'Emergency Evacuation',
				text = {
					'Rerolling the Shop {C:red}destroys',
					'a {C:green}random{} card in your Deck'
				},
                unlock={
                    "Reroll the shop a",
                    "total of {C:attention}50{} times",
                    "{C:inactive}(#1#)",
                },
			},

			j_mngy_webcore = {
				name = 'Webcore Joker',
				text = {
					'Gives {X:mult,C:white}X#1#{} Mult for',
					'each {C:attention}unique{} Poker Hand played',
					'in the previous ante',
					'{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive} Mult)',
				},
				unlock = {
					'Play {C:attention}every{} unique',
					'poker hand in',
					'a single run'
				}
			},

			j_mngy_pot_of_gold = {
				name = 'Pot of Gold',
				text = {
					{'Playing a card with a {C:attention}Seal{}',
					'cycles it through the colors',
					'of the rainbow',
					'{C:inactive,s:0.8}(Red > Orange > Gold > Green >', '{C:inactive,s:0.8} Blue > Purple > Red)'},
					{'Adds a {C:attention}Gold Seal{} to a',
					'random held card on',
					'the {C:attention}final hand{} of round'}
				}
			},

			j_mngy_shining_star = {
				name = 'Shining Star',
				text = {
					'Scoring cards with {C:attention}Suits{}',
					'unique to the scoring hand',
					'give {X:mult,C:white}X#1#{} Mult'
				},
			},

			j_mngy_egg_registry = {
				name = 'Egg Registry',
				text = {
					'When a Joker or Consumable',
					'would gain {C:attention}sell value{}, this Joker',
					'gains {C:attention}sell value{} instead.',
					'Gives {X:mult,C:white}X#1#{} Mult for',
					'each {C:money}${} of {C:attention}sell value',
					'{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive} Mult)',
				}
			},

			j_mngy_calculator = {
				name = 'Calculator',
				text = {
					'Numbered cards held in hand',
					'have a {C:green}#2# in X{} chance',
					'to give {X:mult,C:white}#1#{} Mult,',
					'where the denominator is',
					'the card\'s {C:attention}Rank'
				}
			},

			j_mngy_keeping_beat = {
				name = 'Keeping Beat',
				text = {
					'When an {C:attention}Ace{}, {C:attention}2{}, {C:attention}3{}, and {C:attention}4{}',
					'are scored {C:attention}in that order{},',
					'this card cards {X:mult,C:white}X#1#{} Mult.',
					'{X:mult,C:white}Xmult{} resets when one of the',
					'specified ranks are played',
					'out of order',
					'{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive} Mult)',
				}
			},

			j_mngy_malware = {
				name = 'Malware',
				text = {
					'{C:red}Destroyed{} playing cards with',
					'modifiers {C:attention}spread{} their modifiers',
					'to {C:attention}adjacent{} playing cards'
				}
			},

			j_mngy_shooting_gallery = {
				name = 'Shooting Gallery',
				text = {}
			},

			j_mngy_backrooms = {
				name = 'The Backrooms',
				text = {
					'{C:mult}+0{} Mult'
				}
			},

			--#region Backrooms Cards
			j_mngy_almond_water = {
				name = 'Almond Water',
				text = {
					'{C:money}Sell{} this Joker during',
					'a round to gain',
					'{C:blue}+#1#{} Hands for the round'
				}
			},

			j_mngy_wallpaper = {
				name = 'Wallpaper',
				text = {
					'{C:mult}+#1#{} Mult'
				}
			},

			j_mngy_still_life = {
				name = 'Still Life',
				text = {

				}
			},
			--#endregion

			j_mngy_comedy_gold = {
				name = 'Comedy Gold',
				text = {
					'{C:attention}Gold Cards{} and {C:attention}Gold Seals',
					'give {C:attention}X#1#{} payout.',
					'{C:green}#2# in #3#{} chance for',
					'{C:money}$0{} instead'
				}
			},

            j_mngy_medusa = {
                name="Medusa",
                text={
                    {"All played {C:attention}face{} cards",
                    "become {C:attention}Stone{} cards",
                    "when scored"},
					{"This card gains",
					"{X:mult,C:white}X#1#{} Mult for every",
					"card turned to Stone",
					"{C:inactive}(Currently: {X:mult,C:white}X#2#{C:inactive} Mult)"},
                },
            },

			j_mngy_horse_racing = {
				name = 'Horse Racing',
				text = {
					'{X:mult,C:white}X1{} Mult, {X:mult,C:white}X2{} Mult,',
					'{X:mult,C:white}X3{} Mult, or {X:mult,C:white}X4{} Mult'
				}
			},

			j_mngy_straight_man = {
				name = 'The Straight Man',
				text = {
					'Each played {C:attention}2{}, {C:attention}3{}, {C:attention}4{},',
					'and {C:attention}5{} gives {X:mult,C:white}X#1#{} Mult',
					'when in a {C:attention}Straight'
				},
				unlock = {
					'Win a run',
					'with {C:attention}Hack'
				}
			},

			j_mngy_merjoker = {
				name = 'MerJoker',
				text = {}
			},

			j_mngy_roadside_attraction = {
				name = 'Roadside Attraction',
				text = {}
			},

			j_mngy_extraterrestrial = {
				name = 'Extraterrestrial',
				text = {}
			},

			j_mngy_phantom_opera = {
				name = 'Phantom Opera',
				text = {}
			},

			j_mngy_random_encounter = {
				name = 'Random Encounter',
				text = {}
			},

			j_mngy_wax = {
				name = 'Wax Joker',
				text = {}
			},

			j_mngy_tamagotchi = {
				name = 'Tamagotchi',
				text = {}
			},

			j_mngy_straight_narrow = {
				name = 'Straight & Narrow',
				text = {}
			},

			j_mngy_prophecy = {
				name = 'Prophecy',
				text = {}
			},

			-- Legendary
			j_mngy_armstrong = {
				name = 'Armstrong',
				text = {
					'{C:attention}+1{} Consumable slot for',
					'every {C:attention}10 {C:inactive}[#1#] {C:tarot}Tarot{} cards',
					'used while held.',
					'An extra {C:tarot}Arcana Pack{}',
					'spawns in each {C:attention}Shop'
				},
                unlock={
                    "{E:1,s:1.3}?????",
                },
			},

			j_mngy_acedo = {
				name = 'Acedo',
				text = {
					'All owned {C:attention}Aces{}',
					'are scored'
				},
                unlock={
                    "{E:1,s:1.3}?????",
                },
			},

			j_mngy_sommers = {
				name = 'Sommers',
				text = {},
                unlock={
                    "{E:1,s:1.3}?????",
                },
			},

			j_mngy_foole = {
				name = 'Foole',
				text = {
					'When a {C:attention}Queen{}',
					'is scored while no {C:red}discards{}',
					'have been used, create a',
					'{C:dark_edition}Negative {C:attention}Fool'
				},
                unlock={
                    "{E:1,s:1.3}?????",
                },
			},

			j_mngy_stanczyk = {
				name = 'Stañczyk',
				text = {
					'{C:attention}Retriggers{} all numbered',
					'cards {C:attention}#1#{} times'
				},
                unlock={
                    "{E:1,s:1.3}?????",
                },
			},

			-- New Vanilla Effects
            j_mngy_trousers={
                name="Spare Trousers",
                text={
                    "This Joker gains {C:mult}+#1#{} Mult",
					"and {C:chips}+#1#{} Chips if played hand",
                    "contains a {C:attention}#2#",
                    "{C:inactive}(Currently {C:red}+#3#{C:inactive} Mult, {C:chips}+#4#{C:inactive} Chips)",
                },
            },

			j_mngy_red_card = {
                name="Red Card",
                text={
                    "This Joker gains",
                    "{C:red}+#1#{} Mult per choice skipped",
                    "in a {C:attention}Booster Pack{}",
                    "{C:inactive}(Currently {C:red}+#2#{C:inactive} Mult)",
                },
			},

			-- Scrapped
			j_mngy_whos_that = {
				name = 'Who\'s That Joker?',
				text = {
					'Sell this card to create',
					'a {C:green}random{} Joker that',
					'has not yet been seen',
					'during this run'
				}
			},

			j_mngy_pineapple = {
				name = 'Pineapple',
				text = {
					'Earn {C:money}$#1#{} at end of round if',
					'{C:attention}#2#{} was played',
					'this round.',
					'{C:green}#3# in #4#{} chance to be',
					'{C:red}destroyed{} at end of round'
				}
			},
		},

		Voucher = {
			v_mngy_sketch = {
				name = 'Sketch',
				text = {
					'{C:attention}+#1#{} card selection limit'
				}
			},

			v_mngy_imagination = {
				name = 'Imagination',
				text = {
					'{C:attention}+#1#{} card selection limit'
				},
				unlock = {
					'Play at least {C:attention}100{} ',
					'unscoring cards before',
					'winning a run'
				}
			},

			v_mngy_rations = {
				name = 'Rations',
				text = {
					'The {C:attention}first{} bought',
					'item in every Shop is',
					'{C:money}$#1#{} less'
				}
			},

			v_mngy_feast = {
				name = 'Feast',
				text = {
					'The first {C:attention}#1#{} bought',
					'items in every Shop',
					'are {C:money}free{}'
				},
				unlock = {
					'Consume {C:attention}5{}',
					'Food Jokers'
				}
			},

			v_mngy_exotic_attraction = {
				name = 'Exotic Attraction',
				text = {
					'{C:common}Common{} Jokers are {C:attention}less{} likely',
					'to appear in the {C:attention}Shop{}'
				}
			},

			v_mngy_menagerie = {
				name = 'Menagerie',
				text = {
					'{C:rare}Rare{} Jokers are {C:attention}more{} likely',
					'to appear in the {C:attention}Shop{}'
				},
				unlock = {
					'Have {C:attention}5 {C:rare}Rare{} Jokers',
					'at the same time'
				}
			},

			v_mngy_freebie = {
				name = 'Freebie',
				text = {
					'After {C:attention}first hand{} is drawn,',
					'draw {C:attention}1{} extra card of',
					'a random {C:attention}Rank{}',
					'already in hand',
					'{C:inactive,s:0.8}(If possible)'
				}
			},

			v_mngy_giveaway = {
				name = 'Giveaway',
				text = {
					'Cards drawn by {C:attention}Freebie{}',
					'gain a random {C:attention}modifier{}'
				}
			},

			v_mngy_sketchy_contract = {
				name = 'Sketchy Contract',
				text = {
					'{C:attention}+#1#{} Joker slot',
					'for the next {C:attention}#2#{} Rounds'
				}
			},

			v_mngy_devils_deal = {
				name = 'Devil\'s Deal',
				text = {
					'{C:red}-#1#{} Joker slot',
					'{C:attention}+#1# {C:blue}Hand{}, {C:attention}Hand Size{},',
					'and {C:attention}Consumable slot{}'
				},
				unlock = {
					'Use {C:dark_edition}Ectoplasm{} at least',
					'{C:attention}2{} times before winning a run'
				}
			},

			v_mngy_shortcut = {
				name = 'Shortcut',
				text = {
					'Skipping the first {C:attention}Blind',
					'of an Ante opens the {C:attention}Shop'
				}
			},

			v_mngy_cut_corners = {
				name = 'Cut Corners',
				text = {
					'Skipping the second {C:attention}Blind',
					'of an Ante will still',
					'{C:attention}set{} the blind'
				},
				unlock = {
					'{C:attention}Double Down{} at least',
					'{C:attention}5{} times before winning a run'
				}
			},

			v_mngy_tech_upgrade = {
				name = 'Tech Upgrade',
				text = {
					'Playing cards in {C:attention}Booster Packs{}',
					'are guaranteed to have',
					'at least {C:attention}1{} modifier'
				}
			},

			v_mngy_overcharge = {
				name = 'Overcharge',
				text = {
					'Playing cards in {C:attention}Booster Packs{}',
					'are guaranteed to have',
					'at least {C:attention}2{} modifiers'
				},
				unlock = {
					'Win a run with a playing card',
					'that has an {C:attention}Enhancement{},',
					'{C:dark_edition}Edition{}, and {C:attention}Seal{} in the Deck'
				}
			},

			v_mngy_speedrun = {
				name = 'Speedrun',
				text = {
					'{C:attention}+#1#{} Ante',
					'Skipping gives {C:attention}2{} Tags'
				}
			},

			v_mngy_world_record = {
				name = 'World Record',
				text = {
					'{C:attention}+#1#{} Joker slots until',
					'a {C:attention}Finisher Blind{} is defeated'
				},
				unlock = {
					'Win a run in',
					'{C:attention}10{} or fewer Rounds'
				}
			},

			v_mngy_rabbits_foot = {
				name = 'Rabbit\'s Foot',
				text = {
                    "{C:green}+#1#{} to all {C:attention}listed",
                    "{C:green,E:1,S:1.1}probabilities",
				}
			},

			v_mngy_jackpot = {
				name = 'Jackpot',
				text = {
					'{C:tarot}Wheel of Fortune{} can now',
					'give {C:attention}every {C:dark_edition}Edition{},',
					'and can {C:attention}upgrade{} Editions',
					'when possible',
					'{C:inactive,s:0.8}(Holo -> Polychrome; Foil -> Sleeved;', '{C:inactive,s:0.8}Ghost -> Negative)'
				},
				unlock = {
					'Have at least {C:attention}5{}',
					'unique {C:dark_edition}Editions{} on Jokers',
					'at the same time'
				}
			},

			v_mngy_feather = {
				name = 'Down Feather',
				text = {
					'{C:attention,E:2}Doubling Down{} no longer',
					'increases {C:purple}Blind Size'
				}
			}
		},

		Tag = {
			tag_mngy_chameleon = {
				name = 'Chameleon Tag',
				text = {
					'Creates a',
					'{C:attention}Chameleon Joker',
					'{C:inactive,S:0.8}(WIP Tag)'
				}
			},

			tag_mngy_shrink = {
				name = 'Shrink Tag',
				text = {
					'{C:attention}Halves{} the {C:purple}Blind Size',
					'of the next set {C:attention}Blind'
				}
			},

			tag_mngy_wild = {
				name = 'Wild Tag',
				text = {
					'The {C:attention}first {C:red}Discard',
					'of a round becomes {C:attention}Wild'
				}
			},

			tag_mngy_hollow = {
				name = 'Hollow Tag',
				text = {
					'Creates a {C:attention}Joker with',
					'the {C:attention}Empty Slot{} attribute'
				}
			},

			tag_mngy_sandstone = {
				name = 'Sandstone Tag',
				text = {
					'Played {C:attention}Stone{} cards give',
					'{C:money}$#1#{} when scored during',
					'the next {C:attention}Blind'
				}
			},

			tag_mngy_award = {
				name = 'Award Tag',
				text = {
					'Gives a random {C:attention}Joker',
					'a random {C:dark_edition}Edition'
				}
			},

			tag_mngy_think = {
				name = 'Think Tag',
				text = {
					'Shop has an {C:attention}Inspiration{}',
					'or a {C:perishable}Perishable {C:attention}Brainstorm'
				}
			},

			tag_mngy_overpacked = {
				name = 'Overpacked Tag',
				text = {
					'Next {C:attention}Ante{} will have',
					'{C:attention}1{} additional Booster Pack',
					'slot in the {C:attention}Shop'
				}
			},

			tag_mngy_double_bag = {
				name = 'Double Bag Tag',
				text = {
					'Creates {C:attention}2',
					'Booster Pack Tags'
				}
			},

			tag_mngy_theme = {
				name = 'Theme Tag',
				text = {
                    "Gives a free",
                    "{C:green}random {C:attention}Themed Pack",
				}
			},

			tag_mngy_magic_trick = {
				name = 'Magic Trick Tag',
				text = {
					'A random held {C:attention}Joker{} turns',
					'into another random {C:attention}Joker'
				}
			},

			tag_mngy_rogue = {
				name = 'Rogue Planet Tag',
				text = {
					'{C:attention}+1{} level to the',
					'{C:attention}next{} played or',
					'discarded Poker Hand'
				}
			}
		},

		Blind = {
			bl_mngy_ocelot = {
				name = 'The Ocelot',
				text = {
					'Discards a random card',
					'from the Deck for',
					'every card played'
				}
			},

			bl_mngy_wolf = {
				name = 'The Wolf',
				text = {
					'#1# in #2# chance to',
					'return all discarded',
					'cards to hand'
				}
			},

			bl_mngy_split = {
				name = 'The Split',
				text = {
					'Hands also use Discards,',
					'Discards also use Hands'
				}
			},

			bl_mngy_thread = {
				name = 'The Thread',
				text = {
					'Discarding destroys an',
					'equal amount of random',
					'cards in the Deck'
				}
			},

			bl_mngy_sol = {
				name = 'The Sol',
				text = {
					'Played cards',
					'lose enhancements'
				}
			},

			bl_mngy_luna = {
				name = 'The Luna',
				text = {
					'Discarded cards',
					'lose enhancements'
				}
			},

			bl_mngy_pilum = {
				name = 'The Pilum',
				text = {
					'All Shield cards',
					'are debuffed'
				}
			},

			bl_mngy_stasis = {
				name = 'The Stasis',
				text = {
					'Held in Hand effects',
					'do not trigger'
				}
			},

			bl_mngy_ship = {
				name = 'The Ship',
				text = {
					'Cards cannot be',
					'retriggered'
				}
			},

			bl_mngy_iridescent_menagerie = {
				name = 'Iridescent Menagerie',
				text = {
					'Must play at least',
					'three unique suits'
				}
			},
		},

		Other = {
			mngy_empty = {
				name = 'Empty Slot',
				text = {
					'This card counts as an',
					'Empty Slot for',
					'Joker Stencil-like effects'
				}
			},

			mngy_inspired = {
				name = 'Inspired',
				text = {
					'This card will turn',
					'back into {C:attention}Inspiration',
					'just before the next shop'
				}
			},

			mngy_green_seal = {
				name = 'Green Seal',
				text = {
					'Returns this card to',
					'{C:attention}Deck{} after scoring and',
					'permanently gains {C:chips}+#1#{} Chips'
				}
			},

			mngy_orange_seal = {
				name = 'Orange Seal',
				text = {
					'If {C:attention}held{} in hand at',
					'end of round, gives an {C:attention}adjacent',
					'card a random {C:attention}Enhancement{}.',
					'If a {C:attention}Boss Blind{} is defeated,',
					'give a random {C:dark_edition}Edition{} instead'
				}
			},

			-- Thematic Pack descriptions
			mngy_themed_contents = {
				name = 'Pack Contents',
				text = {
					'None yet...'
				}
			},

			p_mngy_refreshment = {
				name = 'Refreshment Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_employment = {
				name = 'Employment Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_intangible = {
				name = 'Intangible Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_black_market = {
				name = 'Black Market Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_space_explorer = {
				name = 'Space Explorer Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_empty = {
				name = 'Empty Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_supernatural = {
				name = 'Supernatural Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_roadtrip = {
				name = 'Roadtrip Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_hidden_past = {
				name = 'Hidden Past Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_spooky = {
				name = 'Spooky Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_art = {
				name = 'Art Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			p_mngy_schooled = {
				name = 'Schooled! Pack',
				text = {
                    "Choose {C:attention}#1#{} of up to",
                    "{C:attention}#2#{C:joker} Themed Joker{} cards",
				},
				unlock = {
					'Win a run with',
					'{C:attention}#1#'
				}
			},

			mngy_limited = {
				name = 'Limited',
				text = {
					'Card cannot be {C:attention}duplicated{},',
					'{C:attention}copied{}, or {C:attention}retriggered'
				}
			},

			mngy_frozen = {
				name = 'Frozen',
				text = {
					'Card is {C:red}debuffed',
					'during the {C:attention}first hand',
					'of a round',
				}
			},

			mngy_fragile = {
				name = 'Fragile',
				text = {
					'Card is {C:red}destroyed{} if',
					'{C:attention}enhancement{} is changed,',
					'or if {C:attention}duplicated{}',
					'{C:inactive,s:0.8}(Also destroys duplicate)'
				}
			},

			mngy_silver_sticker = {
                name="Silver Sticker",
                text={
                    "Used this Joker",
                    "to win on {C:attention}Silver",
                    "{C:attention}Stake{} difficulty",
                },
			},

			mngy_fossil_info = {
				name = 'Fossil Card',
				text = {
					'No rank or suit,',
					'{C:attention}Extra effect{} based on',
					'type of Fossil'
				}
			},

			mngy_double_down_info = {
				text = {
					'{E:2,C:attention}Double Down{} starts the round,',
					'gives the Blind\'s {C:attention}Skip Tag{},',
					'and applies {X:purple,C:white}X#1#{} Blind Size',
					'{C:inactive,s:0.8}(Increases by 1 per use)'
				}
			},

			mngy_double_down_info_no_size = {
				text = {
					'{E:2,C:attention}Double Down{} starts the round,',
					'and gives the Blind\'s {C:attention}Skip Tag{}',
				}
			},
		},

		Stake = {
			stake_mngy_silver = {
				name = 'Silver Stake',
				text = {
                    "Shop can have {C:attention}Limited{} Jokers",
                    "{C:inactive,s:0.8}(Can't be duplicated, copied,",
					"{C:inactive,s:0.8}or retriggered)",
                    "{s:0.8}Applies all previous Stakes",
				}
			},

            stake_mngy_blue={
                name="Blue Stake",
                text={
                    "Playing cards give {C:chips}2{} less Chips",
                    "{s:0.8}Applies all previous Stakes",
                },
            },
		},

		Edition = {
			e_mngy_ghostly = {
				name = 'Ghostly',
				text = {
					'{C:attention}Retriggers{} this card {C:attention}#1#{} time.',
					'{C:green}#2# in #3#{} chance to either',
					'{C:red}self destruct{} or',
					'become {C:dark_edition}Negative'
				}
			}
		}
	},
	misc = {
		dictionary = {
			k_mngy_ranks_left = 'Ranks left: ',
			k_mngy_banished_ex = 'Banished!',
			k_mngy_plus_joker_slots = '+1 Joker Slot',
			k_mngy_hand_order = 'Hand order: ',
			k_mngy_combo = 'Combo',
			k_mngy_magnetized_ex = 'Magnetized!',
			k_mngy_again_reversed = '!niaga',
			k_mngy_punched_ex = 'Punched!',
			k_mngy_bang_ex = 'Bang!',
			k_mngy_bounty_redeemed_ex = 'Bounty Redeemed!',
			k_mngy_caution_ex = 'Caution!',
			k_mngy_splattered_ex = 'Splattered!',
			k_mngy_kaboom = 'Kaboom',
			k_mngy_going_back_ex = 'Going Back!',
			k_mngy_popped_ex = 'Popped!',
			k_mngy_nostalgic = 'Nostalgic',
			k_mngy_one_ex = "One!",
			k_mngy_two_ex = "Two!",
			k_mngy_three_ex = "Three!",
			k_mngy_four_ex = "Four!",
			k_mngy_loaded = "Locked and Loaded",
			k_mngy_treasure = "Thar be treasure!",
			k_mngy_yarr_ex = 'Yarr!',
			k_mngy_inspired = 'Inspired',
			k_mngy_crash = 'Crash...',
			k_mngy_val_down = 'Value Down!',
			k_mngy_blocked_ex = 'Blocked!',
			k_mngy_delivery_ex = 'Package Delivered!',
			k_mngy_order_placed_ex = 'Order Placed!',
			k_mngy_posted_ex = 'Posted!',
			k_mngy_infected_ex = 'Infected!',
			k_mngy_banned_ex = 'Banned!',
			k_mngy_enhanced_ex = 'Enhanced!',
			k_mngy_bad_joke = 'Bad joke...',
			k_mngy_stone = 'Stone',
			k_mngy_plus_discard = '+1 Discard',
			k_mngy_advent_8 = 'Give a random held Joker Negative',

			-- Config labels
			b_mngy_custom_menu = 'Toggle Custom Menu',
			b_mngy_disable_negative_score = 'Disable Negative Scoring',
			b_mngy_vanilla_changes = 'Enable Vanilla Changes',
			b_mngy_restart_settings = "(Must restart to apply changes)",

			-- UI labels
			b_mngy_ofuda_header = 'Choose a Boss to Ban',
			b_mngy_ban_it = 'Ban It!',
			b_mngy_delivery_header = 'Choose a Consumable to Order',
			b_mngy_place_order = 'Place Order',
			b_mngy_only_straights = 'Only Straights can be played',
			b_mngy_trade = 'TRADE',
			b_mngy_sacrifice = 'SACRIFICE',
			k_mngy_themed_pack = 'Themed Pack',
			b_mngy_double_down = 'Double Down',
		},
		v_dictionary = {
			a_mngy_advent_day = 'Day #1#!'
		},
		labels = {
			-- Seals
			mngy_green_seal = 'Green Seal',
			mngy_orange_seal = 'Orange Seal',

			-- Stickers
			mngy_limited = 'Limited',
			mngy_frozen = 'Frozen',
			mngy_fragile = 'Fragile',

			-- Editions
			mngy_ghostly = 'Ghostly'
		},
		suits_singular = {
			mngy_Shields = 'Shield'
		},
		suits_plural = {
			mngy_Shields = 'Shields'
		},
		achievement_names = {
			ach_mngy_nope = 'Nope!',
			ach_mngy_class = 'Top of the Class',
			ach_mngy_jacks = 'Jack O\' Panic',
			ach_mngy_combo = 'C-C-Combo!',
			ach_mngy_fruit = 'Forbidden Fruit',
			ach_mngy_empty = 'No Jokers Here',
			ach_mngy_locked_in = 'Locked In',
			ach_mngy_rainbow = 'Under the Rainbow',
			ach_mngy_perfection = 'Perfection Perfected',
			ach_mngy_sinful = 'The Sinful 5',
			ach_mngy_rocks = 'Colourful Rocks',
			ach_mngy_ten_triggers = '10 Triggers Down',
			ach_mngy_expensive = 'Expensive Tastes',
			ach_mngy_loan_shark = 'Loan Shark',
			ach_mngy_harvest = 'Patient Harvest',
			ach_mngy_around_the_world = 'Around the World and Back',
			ach_mngy_lucky_archaeology = 'Lucky Archaeology',
			ach_mngy_unga_bunga = 'Unga Bunga!',
		},
		achievement_descriptions = {
			-- Unlocked
			ach_mngy_nope = 'Use a Wheel of Fortune with a 0 in 4 chance to hit',
			ach_mngy_class = 'Retrigger a single Ace three times',
			ach_mngy_jacks = 'Destroy 4 Jacks at the once',
			ach_mngy_combo = 'Destroy 3 Straight Flushes with Tetrominoker in one run',
			ach_mngy_fruit = 'Have Lemnia or Concord give a Negative Edition',
			ach_mngy_empty = 'Have 5 Jokers with the Empty modifier',
			ach_mngy_locked_in = 'Win a Gold Stake run with 5 Eternal Jokers',
			ach_mngy_rainbow = 'Have 6 different Seals in the Deck at once',
			ach_mngy_perfection = 'Win a run on the Perfection Deck while never having more than 1 Joker',
			ach_mngy_sinful = 'Have Greedy, Lusty, Wrathful, Gluttonous, and Envious Joker all at once',
			ach_mngy_rocks = 'Have Arrowhead, Rough Gem, Bloodstone, Onyx Agate, and Bright Geode all at once',
			ach_mngy_ten_triggers = 'Retrigger a single card 10 times in the same hand',
			ach_mngy_expensive = 'Sell an Egg worth $50 or more',
			ach_mngy_loan_shark = 'Win a run while never having more than $10',
			ach_mngy_harvest = 'Create a Legendary Joker from Sowing Seeds',
			ach_mngy_around_the_world = 'Obtain a Postcard that has at least 160 Chips',
			ach_mngy_lucky_archaeology = 'Find a Suit-Stone Joker from excavating a Stone card',
			ach_mngy_unga_bunga = 'Excavate 5 Stone Cards in one run',

			-- Hidden
			ach_mngy_nope_hidden = 'Wheel always hits',
			ach_mngy_class_hidden = 'A+++',
			ach_mngy_jacks_hidden = 'Quad Pumpkin Carvin\'',
			ach_mngy_combo_hidden = 'Triple Tetrominoes',
			ach_mngy_fruit_hidden = 'Nothing could be sweeter',
			ach_mngy_empty_hidden = 'Not quite Empty',
			ach_mngy_locked_in_hidden = 'Lock it in',
			ach_mngy_rainbow_hidden = 'Indigo-less Seals',
			ach_mngy_perfection_hidden = 'The Perfect Solo Run',
			ach_mngy_sinful_hidden = 'Such common sins...',
			ach_mngy_rocks_hidden = 'Suit-based Excavation',
			ach_mngy_ten_triggers_hidden = 'Retrigger Mania',
			ach_mngy_expensive_hidden = 'Shaken, not Scrambled',
			ach_mngy_loan_shark_hidden = 'On the run with Vagabond',
			ach_mngy_harvest_hidden = 'Planted from Spring to Winter',
			ach_mngy_around_the_world_hidden = 'Express shipping in 8 Antes or your money back!',
			ach_mngy_lucky_archaeology_hidden = 'Chipping away at hidden stones',
			ach_mngy_unga_bunga_hidden = 'Rock Smash! Unga angry >:(',
		},
		challenge_names = {
			c_mngy_lone_royal = 'Lone Royal',
			c_mngy_time_is_money = 'Time is Money',
			c_mngy_road_to_rome = 'Road to Rome',
			c_mngy_only_jokes = 'Only Jokes',
			c_mngy_starvation = 'Starvation',
			c_mngy_temptation = 'Temptation',
			c_mngy_fastest_line = 'The Fastest Line',
			c_mngy_switcheroo = 'Switcheroo',
			c_mngy_equilibrium = 'Equilibrium',
			c_mngy_business_hours = 'Business Hours',
			c_mngy_big_freeze = 'The Big Freeze',
			c_mngy_error = 'ERROR',
			c_mngy_meta_gaming = 'Meta-Gaming',
			c_mngy_boss_rush = 'Boss Rush',
			c_mngy_horrors = 'The Horrors',
			c_mngy_clown_car = 'Clown Car',
			c_mngy_tilled = 'Tilled',
		},
		v_text = {
			ch_c_mngy_no_win_ante = { '{C:red}No{} win ante' },
			ch_c_mngy_money_goal = { 'Win by reaching {C:money}$#1#{}' },
			ch_c_mngy_only_jokers = { 'Only {C:attention}Jokers{} can appear in the shop' },
			ch_c_mngy_only_buffoons = { 'Only {C:attention}Buffoon Packs{} can appear in the shop' },
			ch_c_mngy_only_food = { 'Only {C:attention}Food Jokers{} can appear' },
			ch_c_mngy_perishable_food = { 'All {C:attention}Food Jokers{} are {C:attention,T:perishable,T_set:Other,T_vars:5;5}Perishable' },
			ch_c_mngy_fast_food = { '{C:attention}Food Jokers{} are scale down {C:attention}twice{} as fast' },
			ch_c_mngy_free_rerolls = { 'All rerolls are {C:green}free' },
			ch_c_mngy_only_straights = { 'Only {C:attention}Straights{} score' },
			ch_c_mngy_last_shop = { 'Only visit the {C:attention}last Shop{} each Ante' },
			ch_c_mngy_level_down_boss = { 'Hand Levels {C:red}decrease{} by {C:attention}1{} after every {C:attention}Boss Blind' },
			ch_c_mngy_error = { '{C:inactive}t3x7 N0t f0Und' },
			ch_c_mngy_all_mercury = { 'All {C:planet}Planet{} cards are {C:attention,T:c_mercury}Mercury' },
			ch_c_mngy_start_in_shop = { 'Run starts in the {C:attention}Shop' },
			ch_c_mngy_boss_rush = { 'All {C:attention}Blinds{} are {C:red}Boss Blinds{}' },
			ch_c_mngy_boss_slots = { '{C:attention}+1{} permanent Joker Slot when a unique {C:attention}Boss Blind{} is defeated' },
			ch_c_mngy_balance = { 'Balance {C:blue}Chips{} and {C:red}Mult{} when calculating score for played hand' },

			ch_m_winning_ante = { "Winning Ante: {C:attention}#1#" }
		},
	}
}
