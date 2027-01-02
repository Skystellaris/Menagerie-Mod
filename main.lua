Menagerie = {}
Menagerie.mod = SMODS.current_mod

--#region File Loading
local path = Menagerie.mod.path .. 'src/'
for _, v in pairs(NFS.getDirectoryItems(path)) do
    assert(SMODS.load_file('src/' .. v))()
end

assert(SMODS.load_file('content/attributes.lua'))()

local enabled_jokers = {
	-- Commons
	'jollibee',
	'apprentice',
	'rorschach',
	'coffee',
	'cherry_on_top',
	'twin_pop',
	'half_pop_l',
	'half_pop_r',
	'doppler',
	'concord',
	'lemnia',
	'bottled_water',
	'envious',
	-- 'mad_hatter',
	'paint_by_numbers',
	'punch_card',
	-- 'jokitty',
	'yield',
	'astral_projection',
	-- 'dart_monkey',
	'battersby',
	'blank_check',
	'earthworm',
	'collectable',
	'cardboard',
	'left_mitten',
	'clownfish',
	'jeanie',
	'poodle',
	'postcard',
	'ante_beats',
	'special_delivery',
	'mob_mentality',
	'flower_patch',
	'compressed',
	'double_dip',
	'jonkler',
	-- 'jokitty',
	-- 'goskitty',
	'jokaranda',
	'squirrel',

	-- Uncommons
	'magician',
	'druid',
	'overdrive_aces',
	'sowing_seeds',
	'earthrise',
	'wanted',
	'swiss_cheese',
	'missing',
	'hang_10',
	'magnetism',
	'beat_swap',
	'doppelganger',
	'aerial_ace',
	-- 'trapdoor',
	'coin_pusher',
	'desire_path',
	'crypto',
	'stargazing',
	-- 'balloon_boy',
	'acceleration',
	'ofuda',
	'ace_up_the_sleeve',
	'chameleon',
	'russian_roulette',
	'curiosity',
	'polymelia',
	'paleontologist',
	-- 'shield_bearing',
	'bright_geode',
	'stardust',
	'ancestral',
	'robins_nest',
	'cuckoo_egg', --Common but should go with it Robin's Nest
	'skipping_stone',
	'balancing_act',
	'post_it',
	'bonus_tickets',
	'fashionista',
	'sun_temple',
	'silver_wind',
	'intl_saboteur',
	'detective',
	'flashlight',
	'treasure_map',
	'inspiration',
	'sea_bunny',
	'sea_mine',
	'blacklight',
	'seismograph',
	'birthday_clown',
	-- 'ballpit',
	'double_bus',
	'shiny_charm',
	'wings_of_fire',
	-- 'blacksmith',
	-- 'batteries',
	-- 'triple_threat',
	-- 'seven_seas',

	-- Rares
	'blind_justice',
	'black_cat',
	'tetrominoker',
	'lovecraftian',
	'moon_rabbit',
	'stained_glass',
	'3d_glasses',
	-- 'tic_tac_toe',
	'nuclear_option',
	-- 'soul_food',
	'lucky_clover',
	'pro_skater',
	-- 'spinning',
	'secret',
	'jackolantern',
	'webcore',
	'ringleader',
	'back_to_the_past',
	'pot_of_gold',
	'emergency_evac',
	'shining_star',
	'egg_registry',
	'calculator',
	'keeping_beat',
	'malware',
	-- 'shooting_gallery',
	'backrooms',
	'almond_water',
	'wallpaper',
	-- 'still_life',
	'comedy_gold',
	-- 'joker_exe',
	'medusa',
	'horse_racing',
	'straight_man',
	-- 'merjoker',
	-- 'roadside_attraction',
	-- 'extraterrestrial',
	-- 'phantom_opera',
	-- 'random_encounter',
	-- 'wax',
	-- 'tamagotchi',
	-- 'straight_narrow',
	-- 'prophecy',

	-- Legendaries
	'armstrong',
	'acedo',
	-- 'sommers',
	'foole',
	'stanczyk',

	-- Scrapped
	-- 'whos_that',
	-- 'pineapple',
}

for i = 1, #enabled_jokers do
    assert(SMODS.load_file('content/jokers/' .. enabled_jokers[i] .. '.lua'))()
end

local enabled_decks = {
	'stacked',
	'loaned',
	'white',
	'hodgepodge',
	'padded',
	'sightseeing',
	'seeded',
	'accretion',
	'echo',
	--'cloudy',
	'battle',
	'stranded',
	'null',
	'cookie',
	'splatterpaint',
	'perfection',
	'mechanical',
	'sunken',
	'hollow',
	'ball_cup',
	'strata',
	'inscrypted',
	'dragon_scale',
	'advent'

	-- Scrapped
	-- 'hopscotch',
}

for i = 1, #enabled_decks do
    assert(SMODS.load_file('content/decks/' .. enabled_decks[i] .. '.lua'))()
end

local enabled_suits = {
	'shields'
}

for i = 1, #enabled_suits do
    assert(SMODS.load_file('content/suits/' .. enabled_suits[i] .. '.lua'))()
end

local enabled_enhancements = {
	'doodle',
	'aurora',
	'confetti',
	'fossil_trex',
	'fossil_helix',
	'fossil_bird',
}

for i = 1, #enabled_enhancements do
    assert(SMODS.load_file('content/enhancements/' .. enabled_enhancements[i] .. '.lua'))()
end

local enabled_consumables = {
	-- Tarots
	'comet',
	'daydream',
	'celebration',
	'night',
	'piggy_bank',

	-- Spectrals
	'spectrometer',
	'possession',
	'ambrosia',
	'reincarnation',
	'dowsing_rod',
	'white_hole',

	-- Planets
	'falling_star',
	'sedna',
	'rogue_planet',
}

for i = 1, #enabled_consumables do
    assert(SMODS.load_file('content/consumables/' .. enabled_consumables[i] .. '.lua'))()
end

local enabled_seals = {
	'green',
	'orange'
}

for i = 1, #enabled_seals do
    assert(SMODS.load_file('content/seals/' .. enabled_seals[i] .. '.lua'))()
end

local enabled_vouchers = {
	'sketch',
	'imagination',

	'rations',
	'feast',

	'exotic_attraction',
	'menagerie',

	'sketchy_contract',
	'devils_deal',

	'shortcut',
	'cut_corners',

	'tech_upgrade',
	'overcharge',

	'speedrun',
	'world_record',

	'rabbits_foot',
	'jackpot',

	'feather',
	-- 'goose',

	-- Scrapped
	-- 'freebie',
	-- 'giveaway',
}

for i = 1, #enabled_vouchers do
    assert(SMODS.load_file('content/vouchers/' .. enabled_vouchers[i] .. '.lua'))()
end

local enabled_tags = {
	'chameleon',
	'shrink',
	'wild',
	'hollow',
	'sandstone',
	'award',
	'think',
	'overpacked',
	'double_bag',
	'theme',
	-- 'rewind',
	'magic_trick',
	'rogue'
}

for i = 1, #enabled_tags do
    assert(SMODS.load_file('content/tags/' .. enabled_tags[i] .. '.lua'))()
end

local enabled_blinds = {
	'ocelot',
	'wolf',
	'split',
	'thread',
	'sol',
	'luna',
	'pilum',
	'stasis',
	'ship',
	'iridescent_menagerie',
}

for i = 1, #enabled_blinds do
    assert(SMODS.load_file('content/blinds/' .. enabled_blinds[i] .. '.lua'))()
end

local enabled_challenges = {
	'lone_royal',
	'time_is_money',
	'road_to_rome',
	'only_jokes',
	'starvation',
	'temptation',
	'fastest_line',
	'switcheroo',
	'equilibrium',
	'business_hours',
	'big_freeze',
	'error',
	-- 'going_bananas',
	-- 'poltergeist',
	-- 'tournament_legal',
	'meta_gaming',
	'boss_rush',
	-- 'countdown',
	'horrors',
	'clown_car',
	'tilled'
}

for i = 1, #enabled_challenges do
    assert(SMODS.load_file('content/challenges/' .. enabled_challenges[i] .. '.lua'))()
end

local enabled_packs = {
	'refreshment',
	'employment',
	'intangible',
	'black_market',
	'space_explorer',
	'empty',
	'supernatural',
	'roadtrip',
	'hidden_past',
	'spooky',
	'art',
	'schooled'
}

for i = 1, #enabled_packs do
    assert(SMODS.load_file('content/packs/' .. enabled_packs[i] .. '.lua'))()
end

local enabled_stickers = {
	'limited',
	'frozen',
	'fragile',
}

for i = 1, #enabled_stickers do
    assert(SMODS.load_file('content/stickers/' .. enabled_stickers[i] .. '.lua'))()
end

local enabled_stakes = {
	'silver',
	-- 'bronze',
}

for i = 1, #enabled_stakes do
    assert(SMODS.load_file('content/stakes/' .. enabled_stakes[i] .. '.lua'))()
end

local enabled_editions = {
	'ghostly',
	-- 'sleeved',
}

for i = 1, #enabled_editions do
    assert(SMODS.load_file('content/editions/' .. enabled_editions[i] .. '.lua'))()
end

assert(SMODS.load_file('content/achievements.lua'))()
--#endregion