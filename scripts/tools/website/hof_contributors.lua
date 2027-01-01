-- Auto-generated from data/contributors.json
local function GetMimeEmotes()
	local emotes = {}

	for i = 1, 13 do
		local emote = "mime"..i
		emotes[#emotes + 1] = emote
	end

	return emotes
end

local contributors =
{
	{
		name = "adai1198",
		icon = "contributor_adai1198.tex",
		badges = { "donator", "developer" },
		specialbadges = { "supporter" },
		favoritefoods = { "coffee", "icedtea", "bubbletea", "sweetpotatosouffle", "chickenwings" },
		puppet = 
		{
			prefab = "wormwood",
			base_skin = "wormwood_pumpkin",

			skinmode =
			{
				type = "stage_4",
				play_emotes = true,
			},

			clothing =
			{
				body = "body_wormwood_pumpkin",
				hand = "hand_wormwood_pumpkin",
				legs = "legs_wormwood_pumpkin",
				feet = nil,
			},

			emotes = 
			{
				"emote_flex",
				"emoteXL_waving1",
				"emoteXL_waving2",
			},

			portrait = "playerportrait_bg_amuletorangeplanet",
		},
	},
	{
		name = "alisonetc",
		icon = "contributor_alisonetc.tex",
		badges = { "donator" },
		favoritefoods = { "coffee", "twistedtequila", "musselbouillabaise", "monstermuffin", "gorge_manicotti" },
		puppet = 
		{
			prefab = "wolfgang",
			base_skin = "wolfgang_western",

			skinmode =
			{
				type = "mighty_skin",
				play_emotes = true,
			},

			clothing =
			{
				body = "body_wolfgang_western",
				hand = nil,
				legs = "legs_wolfgang_western",
				feet = nil,
			},

			emotes = 
			{
				"emote_flex",
				"emoteXL_waving2",
				"emoteXL_waving3",
			},

			portrait = "playerportrait_bg_hambatnautical",
		},
	},
	{
		name = "Bombobbit",
		icon = "contributor_bombobbit.tex",
		badges = { "wikiwriter" },
		favoritefoods = { "coconutwater", "chimas", "twistedtequila", "sugarbombs_explosive", "opalpreciouscream" },
		puppet = 
		{
			prefab = "wurt",
			base_skin = "wurt_toadstool_d",

			clothing =
			{
				body = "body_flannel_purple_grape",
				hand = "hand_shortgloves_purple_violet",
				legs = "legs_pinstripe_pants_purple_violet",
				feet = "feet_bunnyslippers_purple_mauve",
			},

			emotes = 
			{
				"emote_yawn",
				"emote_sleepy",
				{ "emoteXL_loop_dance7", pre = "emoteXL_pre_dance7" },
			},

			portrait = "playerportrait_bg_researchlab3crystal",
		},
	},
	{
		name = "CookieV",
		icon = "contributor_cookiev.tex",
		badges = { "contentcreator" },
		favoritefoods = { "coffee", "rainparfait", "gorge_mushroomburger", "gorge_candy", "gorge_breaded_cutlet" },
		puppet = 
		{
			prefab = "wolfgang",
			base_skin = "wolfgang_victorian",

			skinmode =
			{
				type = "mighty_skin",
				play_emotes = true,
			},

			clothing =
			{
				body = "body_wolfgang_nature",
				hand = nil,
				legs = nil,
				feet = "feet_willow_spring",
			},

			emotes = 
			{
				"emote_flex",
				"emote_swoon",
				"emoteXL_bonesaw",
			},

			portrait = "playerportrait_bg_beeboxcrystal",
		},
	},
	{
		name = "DemonRebuilt",
		icon = "contributor_demon_rebuilt.tex",
		badges = { "contentcreator" },
		favoritefoods = { "gorge_shooter_sandwich", "gorge_shooter_sandwich", "gorge_shooter_sandwich", "gorge_shooter_sandwich", "gorge_shooter_sandwich"  },
		puppet = 
		{
			prefab = "wx78",
			base_skin = "wx78_victorian",

			clothing =
			{
				body = "body_wx78_victorian",
				hand = "hand_wx78_victorian",
				legs = "legs_wx78_victorian",
				feet = nil,
			},

			emotes = 
			{
				{ "emote_loop_carol",    pre = "emote_pre_carol"    },
				{ "emoteXL_loop_dance6", pre = "emoteXL_pre_dance6" },
				{ "emoteXL_loop_dance8", pre = "emoteXL_pre_dance8" },
			},

			portrait = "playerportrait_bg_lightningrodnautical",
		},
	},
	{
		name = "Dmitry Grach",
		icon = "contributor_dmitry.tex",
		badges = { "guidecreator" },
		specialbadges = { "supporter", "secret" },
		favoritefoods = { "completebreakfast", "spooky_burgerzilla", "bowlofgears", "longpigmeal", "teagreen" },
		puppet = 
		{
			prefab = "webber",
			base_skin = "webber_boy",

			clothing =
			{
				body = "body_warly_chef",
				hand = "hand_winona_victorian",
				legs = "legs_oni",
				feet = nil,
			},

			emotes = 
			{
				"research",
				"emoteXL_bonesaw",
				"emoteXL_waving2",
			},

			portrait = "playerportrait_bg_camp",
		},
	},
	{
		name = "Dr_Brzeszczot",
		icon = "contributor_dr_brzeszczot.tex",
		badges = { "loc_pl" },
		favoritefoods = { "gorge_bacon_wrapped", "mandrakebaobuns", "bbqribs", "festive_panettone", "spooky_pumpkincream" },
		puppet = 
		{
			prefab = "wilson",
			base_skin = "wilson_barber",

			clothing =
			{
				body = "body_wilson_barber",
				hand = "hand_wilson_masquerade",
				legs = "legs_wilson_pirate",
				feet = nil,
			},

			emotes = 
			{
				"emote_yawn",
				"emoteXL_annoyed",
				"emoteXL_waving2",
			},

			portrait = "playerportrait_bg_lanterncrystal",
		},
	},
	{
		name = "Eventide",
		icon = "contributor_eventide.tex",
		badges = { "donator", "betatester", "loc_pt" },
		specialbadges = { "supporter", "secret", "heatwaves" },
		favoritefoods = { "jawsbreaker", "gorge_bacon_wrapped", "onigiris", "sugarbombs", "nukacola_quantum" },
		puppet = 
		{
			prefab = "wathgrithr",
			base_skin = "wathgrithr_victorian",

			clothing =
			{
				body = "body_wilson_nature",
				hand = "hand_willow_nature",
				legs = "legs_skirt_plaid_green_pistachio",
				feet = "feet_wendy_handmedown",
			},

			emotes = 
			{
				"research",
				"emoteXL_kiss",
				"emoteXL_waving2",
			},

			portrait = "playerportrait_bg_quagmiretournamentgold",
		},
	},
	{
		name = "Fliphe",
		icon = "contributor_fliphe.tex",
		badges = { "artist", "betatester" },
		favoritefoods = { "lunarsoup", "livingsandwich", "chimas", "smores", "pinacolada" },
		puppet = 
		{
			prefab = "woodie",
			base_skin = "woodie_survivor",

			clothing =
			{
				body = "body_woodie_survivor",
				hand = nil,
				legs = nil,
				feet = nil,
			},

			emotes = 
			{
				"emote_shrug",
				"emote_sleepy",
				"emote_impatient",
			},

			portrait = "playerportrait_bg_forestaltar",
		},
	},
	{
		name = "Francierton Games",
		icon = "contributor_francierton_games.tex",
		badges = { "guidecreator", "contentcreator" },
		specialbadges = { "supporter" },
		favoritefoods = { "gorge_pot_roast", "poi", "spooky_brain_noodles", "wine_watermelon", "juice_sporecap_dark" },
		puppet = 
		{
			prefab = "warly",
			base_skin = "warly_candyman",

			clothing =
			{
				body = "body_warly_candyman",
				hand = "hand_warly_candyman",
				legs = "legs_warly_candyman",
				feet = "feet_warly_candyman",
			},

			emotes = 
			{
				"emote_shrug",
				"emote_slowclap",
				"emoteXL_annoyed",
			},

			portrait = "playerportrait_bg_beargerfursack_rose",
		},
	},
	{
		name = "glooms",
		icon = "contributor_glooms.tex",
		badges = { "donator", "artist", "betatester" },
		favoritefoods = { "feijoada", "chickenwings", "mandrakepie", "frenchonionsoup", "duckyouglermz" },
		puppet = 
		{
			prefab = "waxwell",
			base_skin = "waxwell_pirate",

			clothing =
			{
				body = "body_wes_formal",
				hand = "hand_willow_haunteddoll",
				legs = "legs_wortox_rose",
				feet = "feet_willow_haunteddoll",
			},

			emotes = 
			{
				"emote_hat_tip",
				"emote_slowclap",
				"emoteXL_annoyed",
			},

			portrait = "playerportrait_bg_panflutean",
		},
	},
	{
		name = "HEMOGRO",
		icon = "contributor_hemogro.tex",
		badges = { "loc_kr" },
		favoritefoods = { "gorge_carrot_cake", "gorge_bread_pudding", "milkshake_prismatic", "spooky_popsicle", "beer" },
		puppet = 
		{
			prefab = "walter",
			base_skin = "walter_yule",

			clothing =
			{
				body = "body_walter_pirate",
				hand = "hand_walter_ancient",
				legs = "legs_walter_rose",
				feet = "feet_workboot_brown_chocolate",
			},

			emotes = 
			{
				"emote_flex",
				{ "emoteXL_loop_dance0", pre = "emoteXL_pre_dance0" },
				"emoteXL_waving1",
			},

			portrait = "playerportrait_bg_plates",
		},
	},
	{
		name = "Jazzy Games",
		icon = "contributor_jazzy_games.tex",
		badges = { "donator", "contentcreator" },
		favoritefoods = { "nukacola_quantum", "gorge_pizza", "jellybean_super", "lotusbowl", "gorge_meatpie" },
		puppet = 
		{
			prefab = "waxwell",
			base_skin = "waxwell_gladiator",

			clothing =
			{
				body = "body_waxwell_gladiator",
				hand = "hand_waxwell_gladiator",
				legs = "legs_waxwell_gladiator",
				feet = "feet_waxwell_gladiator",
			},

			emotes = 
			{
				"emote_hat_tip",
				"emote_impatient",
				"emoteXL_angry",
			},

			portrait = "playerportrait_bg_pottedfernrose",
		},
	},
	{
		name = "Jelly Sapinho",
		icon = "contributor_jelly_sapinho.tex",
		badges = { "betatester" },
		favoritefoods = { "lotusbowl", "fortunecookie", "gorge_hamburger", "brigadeiro", "nukacola_bramble" },
		puppet = 
		{
			prefab = "wurt",
			base_skin = "wurt_ice",

			clothing =
			{
				body = "body_wurt_ice",
				hand = nil,
				legs = "legs_wurt_ice",
				feet = nil,
			},

			emotes = 
			{
				{ "emote_loop_carol", pre = "emote_pre_carol" },
				"emoteXL_waving2",
				"emoteXL_waving3",
			},

			portrait = "playerportrait_bg_yule1",
		},
	},
	{
		name = "K.S.P Forever",
		icon = "contributor_ksp_forever.tex",
		specialbadges = { "supporter" },
		favoritefoods = { "gorge_steak_frites", "gorge_jelly_sandwich", "gorge_breaded_cutlet", "gorge_pizza", "feijoada" },
		puppet = 
		{
			prefab = "willow",
			base_skin = "willow_yule",

			clothing =
			{
				body = "body_willow_spring",
				hand = "hand_wanda_victorian",
				legs = nil,
				feet = "feet_maryjanes_white_pure",
			},

			emotes = 
			{
				{ "emote_loop_carol", pre = "emote_pre_carol" },
				"emote_yawn",
				"emoteXL_waving3",
			},

			portrait = "playerportrait_bg_forestfire",
		},
	},
	{
		name = "Leonidas IV",
		icon = "contributor_leonidas_iv.tex",
		badges = { "donator", "developer" },
		specialbadges = { "supporter" },
		favoritefoods = { "chickeneggstew", "coconutwater", "gorge_creamy_fish", "gorge_onion_cake", "spidercake" },
		puppet = 
		{
			prefab = "skinpuppet_woodlegs",
			base_skin = "skinpuppet_woodlegs",

			clothing =
			{
				body = nil,
				hand = nil,
				legs = nil,
				feet = nil,
			},

			emotes = 
			{
				"emote_sleepy",
				"emote_yawn",
				"emoteXL_waving1",
			},

			portrait = "playerportrait_bg_steeringwheelnautical",
		},
	},
	{
		name = "LeWasp",
		icon = "contributor_lewasp.tex",
		badges = { "developer" },
		favoritefoods = { "gorge_grilled_cheese", "duckyouglermz", "watercup", "coffee", "nukashine" },
		puppet = 
		{
			prefab = "webber",
			base_skin = "webber_formal",

			clothing =
			{
				body = "body_webber_formal",
				hand = nil,
				legs = nil,
				feet = nil,
			},

			emotes = 
			{
				"emote_sleepy",
				"emote_yawn",
				"emoteXL_waving1",
			},

			portrait = "playerportrait_bg_lanterninsect",
		},
	},
	{
		name = "LunarShadow",
		icon = "contributor_lunarshadow.tex",
		badges = { "donator" },
		favoritefoods = { "icedtea", "kyno_syrup", "nachos", "jelly_pineapple", "jelly_banana" },
		puppet =
		{
			prefab = "wormwood",
			base_skin = "wormwood_rose",

			skinmode =
			{
				type = "stage_4",
				play_emotes = true,
			},

			clothing =
			{
				body = "body_walter_nature",
				hand = nil,
				legs = "legs_wortox_nature",
				feet = "feet_warly_nature",
			},

			emotes =
			{
				"emote_slowclap",
				{ "emote_loop_carol",    pre = "emote_pre_carol"     },
				{ "emoteXL_loop_dance8", pre = "emoteXL_pre_dance8"  },
			},

			portrait = "playerportrait_bg_dragonflyfurnacecrystal",
		},
	},
	{
		name = "Malthy",
		icon = "contributor_malthy.tex",
		badges = { "donator" },
		favoritefoods = { "coffee", "beer", "paleale", "mandrakebeer", "piraterum" },
		puppet = 
		{
			prefab = "woodie",
			base_skin = "woodie_hippie",

			clothing =
			{
				body = "body_woodie_hippie",
				hand = "hand_woodie_hippie",
				legs = "legs_woodie_hippie",
				feet = "feet_woodie_hippie",
			},

			emotes =
			{
				"emote_slowclap",
				"emoteXL_sad",
				"emoteXL_annoyed",
			},

			portrait = "playerportrait_bg_flames",
		},
	},
	{
		name = "meboosta",
		icon = "contributor_meboosta.tex",
		specialbadges = { "supporter" },
		favoritefoods = { "coffee", "gorge_cheesecake", "gorge_candy", "gorge_pot_roast", "pinkcake" },
		puppet = 
		{
			prefab = "warly",
			base_skin = "warly_chef",

			clothing =
			{
				body = "body_warly_chef",
				hand = nil,
				legs = "legs_tweed_knickerbocker_brown_chocolate",
				feet = "feet_walter_ventriloquist",
			},

			emotes =
			{
				"emote_hat_tip",
				{ "emote_loop_toast",    pre = "emote_pre_toast"    },
				{ "emoteXL_loop_dance6", pre = "emoteXL_pre_dance6" },
			},

			portrait = "playerportrait_bg_iceboxcrystal",
		},
	},
	{
		name = "Milanjorim7",
		icon = "contributor_milanjorim7.tex",
		badges = { "artist" },
		favoritefoods = { "souljuice", "brigadeiro", "snakebonesoup", "smores", "hothound" },
		puppet = 
		{
			prefab = "wortox",
			base_skin = "wortox_noeyeddeer_d",

			clothing =
			{
				body = "body_wortox_noeyeddeer",
				hand = nil,
				legs = nil,
				feet = nil,
			},

			emotes = 
			{
				"emote_impatient",
				"emote_fistshake",
				{ "emoteXL_loop_dance7", pre = "emoteXL_pre_dance7" },
			},

			portrait = "playerportrait_bg_fancyarch",
		},
	},
	{
		name = "Mina",
		icon = "contributor_mina.tex",
		badges = { "donator" },
		specialbadges = { "supporter" },
		favoritefoods = { "warlytea", "coffee", "mandrakebeer", "kokonutcookies", "bowlofpopcorn" },
		puppet = 
		{
			prefab = "wes",
			base_skin = "wes_western",

			clothing =
			{
				body = "body_walter_shadow",
				hand = nil,
				legs = "legs_waxwell_pirate",
				feet = "feet_willow_yule",
			},

			emotes = 
			{
				"emote_swoon",
				"emoteXL_bonesaw",
				"emoteXL_waving3",
				unpack(GetMimeEmotes()),
			},

			portrait = "playerportrait_bg_cottontree",
		},
	},
	{
		name = "NanaHugs",
		icon = "contributor_nanahugs.tex",
		badges = { "donator", "contentcreator" },
		favoritefoods = { "trufflesgrinder", "fltsandwich", "chickenrotisserie", "midnightfeast", "gorge_fishburger" },
		puppet = 
		{
			prefab = "wathgrithr",
			base_skin = "wathgrithr_ice",

			clothing =
			{
				body = "body_wathgrithr_ice",
				hand = "hand_wathgrithr_ice",
				legs = nil,
				feet = "feet_wathgrithr_ice",
			},

			emotes = 
			{
				"emote_swoon",
				"emoteXL_kiss",
				"emoteXL_waving3",
			},

			portrait = "playerportrait_bg_wardrobecrystal",
		},
	},
	{
		name = "Nuka-Cherry",
		icon = "contributor_nuka_cherry.tex",
		badges = { "donator", "betatester" },
		specialbadges = { "supporter", "heatwaves" },
		favoritefoods = { "nukacola", "nukacola_quantum", "nukacola_dark", "nukacola_twist", "nukacola_bramble" },
		puppet = 
		{
			prefab = "willow",
			base_skin = "willow_spring",

			clothing =
			{
				body = "body_wilson_nature",
				hand = "hand_willow_nature",
				legs = "legs_skirt_plaid_yellow_butter",
				feet = "feet_willow_spring",
			},

			emotes = 
			{
				"research",
				"emote_hat_tip",
				"emoteXL_waving3",
			},

			portrait = "playerportrait_bg_flames",
		},
	},
	{
		name = "Pasta Prophet",
		icon = "contributor_pasta_prophet.tex",
		badges = { "contentcreator" },
		favoritefoods = { "wine_cave_banana", "wine_pineapple", "coffee", "festive_pumpkinpie", "gorge_onion_soup" },
		puppet = 
		{
			prefab = "warly",
			base_skin = "warly_survivor",

			clothing =
			{
				body = "body_warly_nature",
				hand = nil,
				legs = nil,
				feet = "feet_warly_lunar",
			},

			emotes = 
			{
				"research",
				"emoteXL_waving3",
				"emoteXL_happycheer",
			},

			portrait = "playerportrait_bg_foods",
		},
	},
	{
		name = "Pep",
		icon = "contributor_pep.tex",
		badges = { "donator", "artist" },
		specialbadges = { "supporter", "secret" },
		favoritefoods = { "coffee", "gummyworms", "crabkingfeast", "swordfishfeast", "gorge_crab_ravioli" }, -- BRO PUT HIS OWN FOOD
		puppet =
		{
			prefab = "wickerbottom",
			base_skin = "wickerbottom_rose",

			clothing =
			{
				body = "body_wickerbottom_rose",
				hand = "hand_wickerbottom_spiderwitch",
				legs = nil,
				feet = nil,
			},

			emotes =
			{	
				"emote_hat_tip",
				{ "emoteXL_loop_dance6", pre = "emoteXL_pre_dance6" },
				{ "emote_loop_carol",    pre = "emote_pre_carol"    },
			},

			portrait = "playerportrait_bg_telebasecrystal",
		},
	},
	{
		name = "Raccoon",
		icon = "contributor_raccoon.tex",
		badges = { "donator" },
		favoritefoods = { "gorge_steak_frites", "chickenburger", "completebreakfast", "gorge_carrot_cake", "icedtea" },
		puppet = 
		{
			prefab = "warly",
			base_skin = "warly_chef",

			clothing =
			{
				body = "body_warly_victorian",
				hand = nil,
				legs = "legs_warly_victorian",
				feet = "feet_warly_victorian",
			},

			emotes = 
			{
				"emoteXL_waving1",
				"emoteXL_happycheer",
				"emoteXL_annoyed",
			},

			portrait = "playerportrait_bg_fishboxnautical",
		},
	},
	{
		name = "Rodra",
		icon = "contributor_rodra.tex",
		badges = { "donator" },
		specialbadges = { "supporter" },
		favoritefoods = { "gorge_cheeseburger", "brownie", "berrysundae", "brigadeiro", "gorge_meat_skewers" },
		puppet = 
		{
			prefab = "wagstaff",
			base_skin = "wagstaff",

			clothing =
			{
				body = nil,
				hand = nil,
				legs = nil,
				feet = nil,
			},

			emotes = 
			{
				"emote_impatient",
				"emoteXL_facepalm",
				"emoteXL_waving2",
			},

			portrait = "playerportrait_bg_factory",
		},
	},
	{
		name = "Saikuno",
		icon = "contributor_saikuno.tex",
		badges = { "loc_vi" },
		favoritefoods = { "roastedhazelnuts", "pinkcake", "cottoncandy", "toadstoolcola", "coffee_mocha" },
		puppet = 
		{
			prefab = "wendy",
			base_skin = "wendy_nature",

			clothing =
			{
				body = "body_wanda_rose",
				hand = "hand_winona_20s",
				legs = nil,
				feet = "feet_walter_pirate",
			},

			emotes = 
			{
				"emote_swoon",
				"emoteXL_waving3",
				"emoteXL_happycheer",
			},

			portrait = "playerportrait_bg_pottedferncotl",
		},
	},
	{
		name = "Silver the Absol",
		icon = "contributor_silver_the_absol.tex",
		specialbadges = { "supporter", "heatwaves" }, -- Awarded since they did the previous unofficial patch.
		favoritefoods = { "gorge_crab_ravioli", "gorge_fishburger", "gorge_fishball_skewers", "tea", "cavetubertea" },
		puppet = 
		{
			prefab = "wickerbottom",
			base_skin = "wickerbottom_yule",

			clothing =
			{
				body = "body_wickerbottom_yule",
				hand = "hand_winona_ice",
				legs = "legs_webber_ice",
				feet = "feet_wilson_yule",
			},

			emotes = 
			{
				"emote_swoon",
				"emoteXL_kiss",
				"emoteXL_waving1",
			},

			portrait = "playerportrait_bg_gravestones",
		},
	},
	{
		name = "Sir Eugene",
		icon = "contributor_sir_eugene.tex",
		badges = { "donator" },
		favoritefoods = { "coffee", "icedtea", "bubbletea", "sweetpotatosouffle", "chickenwings" },
		puppet = 
		{
			prefab = "wurt",
			base_skin = "wurt_nature",

			clothing =
			{
				body = "body_wurt_nature",
				hand = "hand_wurt_nature",
				legs = "legs_wurt_nature",
				feet = nil,
			},

			emotes = 
			{
				"emote_swoon",
				"emoteXL_kiss",
				"emoteXL_waving1",
			},

			portrait = "playerportrait_bg_mushroom",
		},
	},
	{
		name = "Vovanguarde",
		icon = "contributor_vovanguarde.tex",
		badges = { "loc_ua" },
		favoritefoods = { "coffee", "gorge_hamburger", "gorge_breaded_cutlet", "gorge_jelly_sandwich", "banana_pudding" },
		puppet = 
		{
			prefab = "wx78",
			base_skin = "wx78_ancient",

			clothing =
			{
				body = "body_wx78_ancient",
				hand = "hand_wx78_ancient",
				legs = nil,
				feet = "feet_wx78_ancient",
			},

			emotes = 
			{
				"emote_jumpcheer",
				"emote_slowclap",
				"emote_shrug",
			},

			portrait = "playerportrait_bg_messylab",
		},
	},
	{
		name = "别偷我的小摸包 Lotic",
		icon = "contributor_lotic.tex",
		badges = { "donator" },
		favoritefoods = { "gorge_grilled_cheese", "gorge_caramel_cube", "gorge_candy", "cucumbersalad", "pinacolada" },
		puppet = 
		{
			prefab = "wickerbottom",
			base_skin = "wickerbottom_ice",

			clothing =
			{
				body = "body_wickerbottom_ornate",
				hand = "hand_wickerbottom_spiderwitch",
				legs = "hand_wurt_lunar",
				feet = "feet_wickerbottom_ice1",
			},

			emotes =
			{
				"emote_swoon",
				"emoteXL_kiss",
				"emoteXL_waving1",
			},

			portrait = "playerportrait_bg_researchlab2crystal",
		},
	},
	{
		name = "糖豆罐里好多颜色",
		icon = "contributor_tangdouguanli.tex",
		badges = { "loc_zh" },
		favoritefoods = { "avocadotoast", "durianmeated", "lotusbowl", "gummybeargers", "nukacola" },
		puppet = 
		{
			prefab = "winona",
			base_skin = "winona_pirate",

			clothing =
			{
				body = "body_winona_pirate",
				hand = "hand_winona_pirate",
				legs = "legs_winona_pirate",
				feet = "feet_winona_factory",
			},

			emotes = 
			{
				"emote_shrug",
				"emoteXL_waving3",
				"emoteXL_kiss",
			},

			portrait = "playerportrait_bg_beeboxinsect",
		},
	},
}

return contributors