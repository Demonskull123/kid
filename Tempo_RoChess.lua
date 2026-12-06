;-- TEMPO | RoChess
-- Pure feature module — no external loaders
local function geniter(f, s, c)
	if type(f) ~= "function" then
		local mt = getmetatable(f)

		if type(mt) == "table" and mt.__iter then
			f, s, c = mt.__iter(f)
		elseif type(f) == "table" then
			f, s, c = next, f, nil
		end
	end

	return function()
		local r = table.pack(f(s, c))

		if r[1] == nil then
			return false
		end

		c = r[1]

		return true, table.unpack(r, 1, r.n)
	end
end


local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

if type(nil) == "function" then
	pcall(nil)
end

local t2 = {
	{
		key = "1+0",
		label = "1 min"
	},
	{
		key = "1+1",
		label = "1 | 1"
	},
	{
		key = "2+1",
		label = "2 | 1"
	},
	{
		key = "3+0",
		label = "3 min"
	},
	{
		key = "3+2",
		label = "3 | 2"
	},
	{
		key = "5+0",
		label = "5 min"
	},
	{
		key = "10+0",
		label = "10 min"
	},
	{
		key = "15+10",
		label = "15 | 10"
	},
	{
		key = "30+0",
		label = "30 min"
	}
}
local t3 = {
	{
		key = "pebble",
		name = "Pebble",
		elo = 250
	},
	{
		key = "milo",
		name = "Milo",
		elo = 400
	},
	{
		key = "poppy",
		name = "Poppy",
		elo = 500
	},
	{
		key = "clara",
		name = "Clara",
		elo = 600
	},
	{
		key = "benny",
		name = "Benny",
		elo = 700
	},
	{
		key = "jasper",
		name = "Jasper",
		elo = 800
	},
	{
		key = "ivy",
		name = "Ivy",
		elo = 900
	},
	{
		key = "nova",
		name = "Nova",
		elo = 1000
	},
	{
		key = "felix",
		name = "Felix",
		elo = 1100
	},
	{
		key = "atlas",
		name = "Atlas",
		elo = 1200
	},
	{
		key = "vega",
		name = "Vega",
		elo = 1400
	},
	{
		key = "marco",
		name = "Marco",
		elo = 1500
	},
	{
		key = "orion",
		name = "Orion",
		elo = 1600
	},
	{
		key = "sable",
		name = "Sable",
		elo = 1700
	},
	{
		key = "titan",
		name = "Titan",
		elo = 1800
	},
	{
		key = "hector",
		name = "Hector",
		elo = 1900
	},
	{
		key = "maximus",
		name = "Maximus",
		elo = 2000
	},
	{
		key = "zenith",
		name = "Zenith",
		elo = 2100
	},
	{
		key = "apex",
		name = "Apex",
		elo = 2200
	},
	{
		key = "vortex",
		name = "Vortex",
		elo = 2800
	}
}
local t4 = {
	"Good luck!",
	"Have fun!",
	"Nice move!",
	"Oops!",
	"Thanks!",
	"Good game!",
	"Well played!",
	"Rematch?"
}
local t5 = {
	{
		id = "play",
		label = "Play 5 games",
		goal = 5
	},
	{
		id = "win",
		label = "Win 2 games",
		goal = 2
	},
	{
		id = "capture",
		label = "Capture 50 pieces",
		goal = 50
	}
}
local t6 = {
	"100LIKES",
	"CHESSGROUP",
	"CORDCODE",
	"SOYSLOPGAMES",
	"10MILLIONVISITS",
	"5000LIKES"
}
local t7 = {
	"Common",
	"Rare",
	"Epic",
	"Legendary"
}
local t8 = {
	{
		id = "board",
		name = "Boards",
		crate = "Board Crate"
	},
	{
		id = "background",
		name = "Backgrounds",
		crate = "Background Crate"
	},
	{
		id = "pieces",
		name = "Piece Sets",
		crate = "Piece Crate"
	},
	{
		id = "accessory",
		name = "Accessories",
		crate = "Accessory Crate"
	},
	{
		id = "effect",
		name = "Effects",
		crate = "Effect Crate"
	}
}
local t9 = {
	["3 Minutes"] = "m3",
	["5 Minutes"] = "m5",
	Survival = "surv"
}

local function v21(p1)
	local t10 = {}

	for i, v in ipairs(p1) do
		t10[i] = v
	end

	return t10
end
local function v25(p2)
	return tostring(p2.name) .. " | " .. tostring(p2.elo)
end
local function v26(p3, p4)
	local t11 = {}

	for i, v in ipairs(p3) do
		t11[i] = v[p4]
	end

	return t11
end

local t12 = {
	AutoPlay = false,
	AutoPlayKeybind = "None",
	PlayPreset = "Strongest",
	EnginePreset = "RoChess",
	PlayGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	EngineMode = "RoChess",
	TargetRating = 1600,
	RoChessLevel = 20,
	PlayActions = {
		"Clock Aware Thinking",
		"Opening Book",
		"Think On Their Turn"
	},
	EngineLoad = "Smooth FPS",
	ThinkMode = "Adaptive",
	ThinkCap = {
		Min = 1,
		Max = 4
	},
	SearchDepth = 30,
	MoveDelay = {
		Min = 0.2,
		Max = 0.8
	},
	AutoDraws = false,
	AutoDrawsKeybind = "None",
	DrawPreset = "Save Lost Games",
	DrawRule = "Accept When Losing",
	DrawThreshold = 150,
	DrawDelay = {
		Min = 1,
		Max = 3
	},
	MatchHistoryView = "YOU",
	MatchHistoryOrder = "Newest First",
	MatchHistoryAmount = 25,
	MatchHistoryPreview = true,
	MatchHistoryPreviewKeybind = "None",
	MatchResultsView = "VICTORY",
	MatchResultsOrder = "Newest First",
	MatchResultsAmount = 25,
	MatchResultsPreview = true,
	MatchResultsPreviewKeybind = "None",
	BestEsp = false,
	BestEspKeybind = "None",
	BestEspColor = {
		255,
		0,
		0
	},
	BestEspGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	BestEspMarks = {
		"Arrow",
		"Ghost Piece",
		"Squares",
		"Winnable Pieces"
	},
	BestEspSize = 1,
	BestEspTransparency = 20,
	BestEspArrowTransparency = 20,
	BestEspArrowLayer = "Above Pieces",
	BestEspGhostTransparency = 55,
	ThreatEsp = false,
	ThreatEspKeybind = "None",
	ThreatEspColor = {
		255,
		0,
		0
	},
	ThreatEspGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	ThreatEspMarks = {
		"Arrow",
		"Ghost Piece",
		"Hanging Pieces",
		"Squares"
	},
	ThreatEspSize = 1,
	ThreatEspTransparency = 20,
	ThreatEspArrowTransparency = 20,
	ThreatEspArrowLayer = "Above Pieces",
	ThreatEspGhostTransparency = 55,
	AutoEsp = false,
	AutoEspKeybind = "None",
	AutoEspColor = {
		255,
		0,
		0
	},
	AutoEspGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	AutoEspMarks = {
		"Arrow",
		"Ghost Piece",
		"Squares"
	},
	AutoEspSize = 1,
	AutoEspTransparency = 20,
	AutoEspArrowTransparency = 20,
	AutoEspArrowLayer = "Above Pieces",
	AutoEspGhostTransparency = 55,
	MoveGrades = false,
	MoveGradesKeybind = "None",
	GradePreset = "Review Everything",
	MoveGradesGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	MoveGradesSides = {
		"Opponent",
		"You"
	},
	GoodColors = false,
	GoodColorsKeybind = "None",
	GoodColorsPreset = "Every Good Move",
	GoodColorsGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	GoodColorsSide = "Both",
	GoodColorsSquares = "Both",
	GoodColorsGrades = {
		"Best",
		"Book",
		"Brilliant",
		"Excellent",
		"Good",
		"Great"
	},
	GoodColorsTransparency = 20,
	MistakeColors = false,
	MistakeColorsKeybind = "None",
	MistakeColorsPreset = "Every Mistake",
	MistakeColorsGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	MistakeColorsSide = "Both",
	MistakeColorsSquares = "Both",
	MistakeColorsGrades = {
		"Blunder",
		"Inaccuracy",
		"Miss",
		"Mistake"
	},
	MistakeColorsTransparency = 20,
	MoveGradesBrilliantColor = {
		155,
		107,
		242
	},
	MoveGradesGreatColor = {
		79,
		127,
		232
	},
	MoveGradesBestColor = {
		116,
		174,
		240
	},
	MoveGradesExcellentColor = {
		79,
		191,
		230
	},
	MoveGradesGoodColor = {
		123,
		163,
		184
	},
	MoveGradesBookColor = {
		168,
		135,
		100
	},
	MoveGradesInaccuracyColor = {
		247,
		198,
		49
	},
	MoveGradesMistakeColor = {
		255,
		164,
		89
	},
	MoveGradesMissColor = {
		255,
		119,
		105
	},
	MoveGradesBlunderColor = {
		250,
		65,
		45
	},
	SquareControl = false,
	SquareControlKeybind = "None",
	ControlPreset = "Full Map",
	SquareControlYouColor = {
		0,
		170,
		255
	},
	SquareControlOppColor = {
		255,
		60,
		60
	},
	SquareControlBothColor = {
		170,
		100,
		210
	},
	SquareControlGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	SquareControlShow = {
		"Contested",
		"Opponent Squares",
		"Your Squares"
	},
	SquareControlTransparency = 30,
	EspText = true,
	EspTextKeybind = "None",
	EspTextPreset = "Readable",
	EspTextOn = {
		"Auto Play ESP",
		"Best Move ESP",
		"Grade Colors",
		"Play Assist",
		"Threat ESP"
	},
	EspTextSize = 1,
	EspTextTransparency = 35,
	EspTextOutline = 30,
	TextPositionPreset = "Centered",
	EspTextOffsetX = 0,
	EspTextOffsetY = 0,
	MoveAssist = false,
	MoveAssistKeybind = "None",
	AssistPreset = "Everywhere",
	AssistGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games",
		"Puzzle Rush",
		"Puzzles"
	},
	AssistArrowLayer = "Above Pieces",
	AssistThink = {
		Min = 600,
		Max = 800
	},
	PlayAssist = false,
	PlayAssistKeybind = "None",
	PlayAssistPreset = "Ghost And Arrow",
	PlayAssistColor = {
		0,
		220,
		90
	},
	PlayAssistGames = {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	},
	PlayAssistMarks = {
		"Arrow",
		"Ghost Piece",
		"Target Square"
	},
	PlayAssistSize = 1,
	PlayAssistTransparency = 20,
	PlayAssistArrowTransparency = 20,
	PlayAssistArrowLayer = "Above Pieces",
	PlayAssistGhostTransparency = 45,
	EvalBar = false,
	EvalBarKeybind = "None",
	EvalThink = {
		Min = 300,
		Max = 500
	},
	GameSettings = false,
	GameSettingsKeybind = "None",
	SettingChoices = {
		"Auto Queen",
		"No Animations"
	},
	PrefsOriginals = {},
	AutoQueue = false,
	AutoQueueKeybind = "None",
	QueuePreset = "Daily Tasks",
	TimeControl = "3 | 2",
	QueueDelay = {
		Min = 1,
		Max = 3
	},
	AutoBots = false,
	AutoBotsKeybind = "None",
	BotPreset = "Ladder",
	BotPick = "Next Unbeaten",
	FixedBot = "Vega | 1400",
	BotColor = "Random",
	BotDelay = {
		Min = 1,
		Max = 3
	},
	AutoTour = false,
	AutoTourKeybind = "None",
	TourPreset = "Every Tournament",
	TourActions = {
		"Return To Lobby",
		"Sign Up"
	},
	TourHold = 2,
	TourDelay = {
		Min = 1,
		Max = 3
	},
	AutoChallenges = false,
	AutoChallengesKeybind = "None",
	ChallengePreset = "Your Time Controls",
	ChallengeRule = "Accept Chosen Controls",
	ChallengeControls = v26(t2, "label"),
	AutoChat = false,
	AutoChatKeybind = "None",
	ChatPreset = "Full Courtesy",
	ChatActions = {
		"Greet At Start",
		"Thank At End"
	},
	GreetMessage = {
		"Good luck!",
		"Have fun!"
	},
	EndMessage = {
		"Good game!",
		"Well played!",
		"Thanks!"
	},
	ChatDelay = {
		Min = 1,
		Max = 3
	},
	AutoPuzzles = false,
	AutoPuzzlesKeybind = "None",
	PuzzlePreset = "Paced",
	PuzzlePace = {
		Min = 0.8,
		Max = 2
	},
	PuzzleNextDelay = {
		Min = 1,
		Max = 2
	},
	AutoRush = false,
	AutoRushKeybind = "None",
	RunPreset = "Paced",
	RushMode = "Survival",
	RushPace = {
		Min = 0.4,
		Max = 0.8
	},
	RushRestart = {
		Min = 3,
		Max = 6
	},
	AutoLessons = false,
	AutoLessonsKeybind = "None",
	LessonPreset = "Paced",
	LessonPace = {
		Min = 20,
		Max = 45
	},
	AutoReward = false,
	AutoRewardKeybind = "None",
	RewardPreset = "Claim Everything",
	ClaimRewards = {
		"Codes",
		"Daily Tasks",
		"Weekly Quest"
	},
	RedeemCodes = v21(t6),
	AutoBuy = false,
	AutoBuyKeybind = "None",
	BuyPreset = "Collector",
	CrateReel = "Skip Reel",
	BuySources = {
		"Crates",
		"Daily Shop"
	},
	BuyRarities = v21(t7),
	CrateTypes = v26(t8, "crate"),
	CrateTypesSeen = {},
	BuyOrder = "Rarest First",
	TokenReserve = 0,
	AutoEquip = false,
	AutoEquipKeybind = "None",
	EquipPreset = "Best Owned",
	EquipTypes = v26(t8, "name"),
	EquipTypesSeen = {},
	EquipRule = "Rarest Owned",
	NameSpoof = false,
	NameSpoofKeybind = "None",
	SpoofPreset = "Everywhere",
	SpoofName = "",
	SpoofIn = {
		"Avatar Picture",
		"Overhead Name",
		"Screen Text",
		"World Text"
	}
}
local t13 = {}

for k, v in pairs(t12) do
	if type(v) == "table" then
		local t14 = {}

		for k2, v2 in pairs(v) do
			t14[k2] = v2
		end

		t13[k] = t14
	else
		t13[k] = v
	end
end

local t15, v38, v39

do
	local t16 = {}

	for k in pairs(t12) do
		t16[#t16 + 1] = k
	end

	table.sort(t16)
	t15 = {
		MoveDelay = {
			0,
			10,
			1
		},
		DrawDelay = {
			0,
			10,
			1
		},
		QueueDelay = {
			0,
			10,
			1
		},
		TourDelay = {
			0,
			10,
			1
		},
		BotDelay = {
			0,
			10,
			1
		},
		ChatDelay = {
			0,
			15,
			1
		},
		PuzzlePace = {
			0,
			10,
			1
		},
		PuzzleNextDelay = {
			0,
			10,
			1
		},
		RushPace = {
			0,
			5,
			1
		},
		RushRestart = {
			0,
			30,
			0
		},
		LessonPace = {
			0,
			120,
			0
		},
		ThinkCap = {
			0.5,
			10,
			1
		},
		AssistThink = {
			100,
			3000,
			0
		},
		EvalThink = {
			100,
			2000,
			0
		}
	}
	v38 = function(p5, p6)
		local v42 = t15[p5]
		local v43 = t13[p5]
		local v44
		local v45

		if type(p6) == "number" then
			v44 = p6
			v45 = p6
		elseif type(p6) == "table" then
			v44 = tonumber(p6.Min)
			v45 = tonumber(p6.Max)
		end

		local v46 = 10 ^ v42[3]
		local v47 = math.clamp(math.floor((v44 or v43.Min) * v46 + 0.5) / v46, v42[1], v42[2])
		local v48 = math.clamp(math.floor((v45 or v43.Max) * v46 + 0.5) / v46, v42[1], v42[2])

		if v48 < v47 then
			local v49 = v47

			v47 = v48
			v48 = v49
		end

		return {
			Min = v47,
			Max = v48
		}
	end

	local s1 = ""

	v39 = function()
		if not writefile then
			return false
		end

		local t17 = {}

		for _, v in ipairs(t16) do
			if t12[v] ~= nil then
				t17[v] = t12[v]
			end
		end

		local ok, result = pcall(HttpService.JSONEncode, HttpService, t17)

		if not ok or result == s1 then
			return ok
		end

		s1 = result

		local function v56()
			writefile("RoChess_rochess.json", HttpService:JSONEncode({
				version = "4.1",
				timestamp = os.time(),
				settings = t17
			}))
		end

		return pcall(v56)
	end
end

local t1 = {
	_migrate = function(p7, p8)
		if type(p8) ~= "table" then
			return p8
		end

		for _, v in ipairs({
			"BestEspSize",
			"ThreatEspSize",
			"AutoEspSize",
			"PlayAssistSize"
		}) do
			local v59 = tonumber(p8[v])

			if v59 and v59 > 2 then
				p8[v] = math.clamp(math.floor(v59 / 10 + 0.5) / 10, 0.1, 1.9)
			end
		end

		if p8.RoChessLevel == nil and p8.EngineMode ~= nil then
			if p8.EngineMode ~= "RoChess" then
				p8.EngineMode = "RoChess"
				p8.EnginePreset = "RoChess"
			end
		end

		for _, v in ipairs({
			"GreetMessage",
			"EndMessage"
		}) do
			if type(p8[v]) == "string" then
				p8[v] = { p8[v] }
			end
		end

		local ClaimRewards = p8.ClaimRewards

		if type(ClaimRewards) == "table" and table.find(ClaimRewards, "Codes") and table.find(ClaimRewards, "Daily Tasks") and not table.find(ClaimRewards, "Weekly Quest") then
			ClaimRewards[#ClaimRewards + 1] = "Weekly Quest"
		end

		if p8.RewardPreset == "Daily Tasks Only" then
			p8.RewardPreset = "Tasks Only"
		end

		if (tonumber(p7) or 0) < 4.1 then
			for k, v in pairs(p8) do
				if type(k) == "string" and string.sub(k, -5) == "Games" then
					if type(v) == "table" and table.find(v, "Online Games") and not table.find(v, "Tournament Games") then
						v[#v + 1] = "Tournament Games"
					end
				end
			end
		end

		if p8.TourPreset == "Late Hold" then
			p8.TourPreset = "Every Tournament"
			p8.TourHold = 2
		end

		if (p8.TourPreset == "Every Tournament" or p8.TourPreset == "Stay And Watch") and p8.TourHold == 10 then
			p8.TourHold = 2
		end

		return p8
	end
}

local function v65()
	if not readfile then
		return false
	end

	local ok, result = pcall(function()
		return HttpService:JSONDecode(readfile("RoChess_rochess.json"))
	end)

	if ok then
		if type(result) == "table" and type(result.settings) == "table" then
			t1._migrate(result.version, result.settings)

			for k, setting in pairs(result.settings) do
				if t15[k] then
					t12[k] = v38(k, setting)
				elseif t12[k] ~= nil and type(setting) == type(t12[k]) then
					t12[k] = setting
				end
			end

			return true
		end
	end

	return false
end

t1.ICON = "rbxthumb://type=AvatarHeadShot&id=583572860&w=420&h=420"
t1.DISCORD = ""
t1.Hub = nil
t1.Notify = nil
t1.Win = nil
t1.CfgMgr = nil
t1.Running = true
t1.Generation = 0
t1.Conns = {}
t1._ctl = {}
t1._drops = {}
t1._rng = Random.new()
t1._gti = getthreadidentity or getidentity or type(syn) == "table" and syn.get_thread_identity or nil
t1._sti = setthreadidentity or setidentity or type(syn) == "table" and syn.set_thread_identity or nil

do
	pcall(function()
		t1._identity = t1._gti()
	end)
end

t1._restoreIdentity = function()
	if t1._identity ~= nil and type(t1._sti) == "function" then
		pcall(t1._sti, t1._identity)
	end
end
t1._saveQueued = false

do
	t1._saveSoon = function()
		if t1._saveQueued then
			return
		end

		t1._saveQueued = true
		task.delay(1, function()
			t1._saveQueued = false

			if t1.Running then
				pcall(v39)
			end
		end)
	end
end

t1._conn = function(p9, p10)
	if t1.Running then
		local connection = p9:Connect(p10)

		t1.Conns[#t1.Conns + 1] = connection

		return connection
	end

	return nil
end
t1._multiList = function(p11, p12)
	if type(p11) ~= "table" then
		return p12
	end

	local t18 = {}

	for k, v in pairs(p11) do
		if type(k) == "string" then
			if v then
				t18[#t18 + 1] = k
			end

			continue
		end

		if type(v) ~= "string" then
			return p12
		end

		t18[#t18 + 1] = v
	end

	table.sort(t18)

	return t18
end
t1._set = function(p13)
	local t19 = {}

	if type(p13) == "table" then
		for _, v in ipairs(p13) do
			t19[v] = true
		end
	end

	return t19
end
t1._listHas = function(p14, p15)
	if type(p14) ~= "table" then
		return false
	end

	for _, v in ipairs(p14) do
		if v == p15 then
			return true
		end
	end

	return p14[p15] == true
end
t1._notify = function(p16, p17, p18)
	if t1.Notify then
		pcall(function()
			t1.Notify.new({
				Title = p16,
				Content = p17,
				Duration = p18 or 3,
				Icon = t1.ICON
			})
		end)
	end
end
t1._title = function(p19)
	local v79 = tostring(p19 or ""):gsub("_", " "):lower()

	return (v79:gsub("(%a)([%w']*)", function(p20, p21)
		return p20:upper() .. p21
	end))
end
t1._comma = function(p22)
	return (tostring(math.floor(tonumber(p22) or 0)):reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""):gsub("^%-,", "-"))
end

do
	t1._roll = function(p23, p24)
		if type(p23) ~= "table" then
			return tonumber(p23) or 0
		end

		local v80 = tonumber(p23.Min) or 0
		local v81 = tonumber(p23.Max) or 0

		if v81 <= v80 then
			return v80
		end

		if p24 then
			return t1._rng:NextInteger(math.ceil(v80), math.floor(v81))
		end

		return t1._rng:NextNumber(v80, v81)
	end
end

t1._waitFor = function(p25, p26, p27)
	if p26() then
		return true
	end

	local v82 = coroutine.running()
	local u83 = false
	local t20 = {}

	local function v85(p28)
		if u83 then
			return
		end

		u83 = true

		for _, v in ipairs(t20) do
			pcall(function()
				v:Disconnect()
			end)
		end

		task.spawn(v82, p28)
	end

	for _, v in ipairs(p25) do
		if v then
			local ok, result = pcall(function()
				local function v92()
					if p26() then
						v85(true)
					end
				end

				return v:Connect(v92)
			end)

			if ok and result then
				t20[#t20 + 1] = result
			end
		end
	end

	task.delay(p27, function()
		v85(p26())
	end)

	return coroutine.yield()
end
t1._pause = function(p29, p30, p31)
	local v93 = math.max(0, tonumber(p30) or 0)

	if v93 <= 0 then
		return p31()
	end

	t1._timer(p29, v93)
	t1._wake("status")

	local Generation = t1.Generation

	task.wait(v93)

	return Generation == t1.Generation and p31()
end
t1._statusRegistry = {}
t1.registerStatus = function(p32)
	t1._statusRegistry[#t1._statusRegistry + 1] = p32
end
t1._barRegistry = {}
t1.registerBar = function(p33)
	t1._barRegistry[#t1._barRegistry + 1] = p33
end
t1._timers = {}

do
	t1._timerTag = function(p34)
		return "{timer:" .. p34 .. "}"
	end
end

t1._timer = function(p35, p36)
	local _timers = t1._timers
	local now = os.clock()

	_timers[p35] = now + math.max(0, tonumber(p36) or 0)

	if t1._ticking then
		return
	end

	t1._ticking = true

	local Generation = t1.Generation

	local function v98()
		if not t1.Running or Generation ~= t1.Generation then
			t1._ticking = false

			return
		end

		local now2 = os.clock()
		local v100 = false

		for _, timer in pairs(t1._timers) do
			if now2 < timer then
				v100 = true
			end
		end

		t1._wake("status")

		if v100 then
			task.delay(1, v98)
		else
			t1._ticking = false
		end
	end

	task.delay(1, v98)
end
t1._liveStatusText = function(p37)
	local v103 = tostring(p37 or "[WAITING]")
	local v104 = v103:gsub("{timer:([%w_]+)}", function(p38)
		return math.max(0, math.ceil((t1._timers[p38] or 0) - os.clock())) .. "s"
	end)

	return (v104:gsub("^%[IDLE%]", "[WAITING]"))
end
t1.syncStatuses = function()
	for _, v in ipairs(t1._statusRegistry) do
		if v.para then
			local ok, result = pcall(v.on)
			local v109 = ok and result
			local v110 = true
			local result2

			if v109 then
				v110, result2 = pcall(v.live)
			end

			local last = v109 and (v110 and t1._liveStatusText(result2) or "[ERROR] Status Unavailable")

			last = last or v.idle or "[IDLE]"

			if v._last ~= last then
				v._last = last
				pcall(function()
					v.para:SetContent(last)
				end)
			end
		end
	end

	for _, v in ipairs(t1._barRegistry) do
		local ok, result = pcall(v.on)
		local n1 = 0
		local max = v.max
		local idle = v.idle

		if ok and result then
			local ok2, result2, result3, result4 = pcall(v.live)

			if ok2 then
				max = result3 or v.max
				idle = result4 or v.idle
				n1 = result2
			end
		end

		local v124 = math.max(1, tonumber(max) or 100)
		local v125 = math.floor(math.clamp(tonumber(n1) or 0, 0, v124) + 0.5)
		local last = v125 .. "/" .. v124 .. "/" .. tostring(idle)

		if v._last ~= last then
			v._last = last
			pcall(function()
				v.bar:SetMax(v124)
				v.bar:SetValue(v125)
				v.bar:SetText(idle)
			end)
		end
	end
end
t1._wakeQueued = {}
t1._wakeHandlers = {}
t1._wakeHandlers.status = function()
	local now = os.clock()
	local v128 = (t1._statusAt or 0) + 0.15 - now

	if v128 <= 0 then
		t1._statusAt = now
		t1.syncStatuses()
	elseif not t1._statusQueued then
		t1._statusQueued = true
		task.delay(v128, function()
			t1._statusQueued = false

			if t1.Running then
				t1._statusAt = os.clock()
				t1.syncStatuses()
			end
		end)
	end
end
t1._wake = function(p39)
	if t1._wakeQueued[p39] then
		return
	end

	t1._wakeQueued[p39] = true
	task.defer(function()
		t1._wakeQueued[p39] = false
		t1._restoreIdentity()

		local v129 = t1._wakeHandlers[p39]

		if t1.Running and v129 then
			pcall(v129)
		end
	end)
end
t1._wakeAt = {}
t1._wakeIn = function(p40, p41)
	local Generation = t1.Generation
	local now = os.clock()
	local v132 = now + p41
	local v133 = t1._wakeAt[p40]

	if v133 and now < v133 and v133 <= v132 + 0.05 then
		return
	end

	t1._wakeAt[p40] = v132
	task.delay(p41, function()
		if t1._wakeAt[p40] == v132 then
			t1._wakeAt[p40] = nil
		end

		if t1.Running and Generation == t1.Generation then
			t1._wake(p40)
		end
	end)
end

local function v134(p42, p43, p44)
	local function v135()
		if not xpcall(p43, debug.traceback) and p44 then
			p44.running = false
			p44.text = "[ERROR] " .. t1._title(p42) .. " | Retrying"
			t1._wakeIn(p42, 5)
		end
	end
	local function v136()
		task.spawn(function()
			if p44 and p44.busy then
				p44.pending = true

				return
			end

			if p44 then
				p44.busy = true
			end

			repeat
				if p44 then
					p44.pending = false
				end

				v135()
			until not p44 or not p44.pending or not t1.Running

			if p44 then
				p44.busy = false
			end
		end)
	end

	return v136
end

do
	t1._turnOff = function(p45)
		t12[p45] = false
		t1._saveSoon()

		if t1._setControl then
			t1._setControl(p45, false)
		end

		t1._wake("status")
	end
end

t1.Lease = {
	RANK = {},
	LABEL = {},
	WANT_TTL = 5,
	HOLD_TTL = 12,
	MIN_HOLD = 3,
	list = {},
	clock = os.clock
}
t1.Lease.rank = function(p46)
	local v137 = t1.Lease.RANK[p46]

	return v137 or 5
end

do
	t1.Lease.new = function(p47)
		local t21 = {
			name = p47,
			owner = nil,
			last = nil,
			since = 0,
			renewed = 0,
			waiting = {},
			retrying = {},
			cleanup = {}
		}

		t1.Lease.list[#t1.Lease.list + 1] = t21

		local function v139(p48)
			if t21.retrying[p48] then
				return
			end

			t21.retrying[p48] = true
			task.delay(1, function()
				t21.retrying[p48] = nil

				if t21.waiting[p48] then
					t1._wake(p48)
				end
			end)
		end
		local function v140(p49)
			local v141 = t21.cleanup[p49]

			if v141 then
				pcall(v141)
			end

			if t21.onRelease then
				pcall(t21.onRelease, p49)
			end
		end

		t21.lease = function(p50)
			local v142 = t1.Lease.clock()
			local v143 = t1.Lease.rank(p50)

			if t21.owner == p50 then
				t21.renewed = v142

				return true
			end

			if t21.owner ~= nil and t1.Lease.HOLD_TTL < v142 - t21.renewed then
				t21.release(t21.owner)
			end

			if t21.owner ~= nil then
				if v143 ~= 1 or t1.Lease.rank(t21.owner) == 1 then
					t21.waiting[p50] = v142
					v139(p50)

					return false
				end

				local owner = t21.owner

				t21.owner = nil
				v140(owner)

				if t21.cancel then
					pcall(t21.cancel)
				end

				t21.waiting[owner] = v142
				v139(owner)
			end

			for k, v in pairs(t21.waiting) do
				local v147 = t1.Lease.rank(k)

				if k == p50 then
					continue
				end

				if not (v142 - v < t1.Lease.WANT_TTL) then
					continue
				end

				if v147 < v143 then
					t21.waiting[p50] = v142
					v139(p50)

					return false
				end

				if v147 ~= v143 or t21.last ~= p50 then
					continue
				end

				t21.waiting[p50] = v142
				v139(p50)

				return false
			end

			t21.waiting[p50] = nil
			t21.owner = p50
			t21.since = v142
			t21.renewed = v142

			return true
		end
		t21.release = function(p51)
			if t21.owner ~= p51 then
				return
			end

			t21.owner = nil
			t21.last = p51
			t21.waiting[p51] = nil
			v140(p51)

			local v148 = t1.Lease.clock()
			local t22 = {}

			for k, v in pairs(t21.waiting) do
				if v148 - v < t1.Lease.WANT_TTL then
					t22[#t22 + 1] = k
				else
					t21.waiting[k] = nil
				end
			end

			task.defer(function()
				for _, v in ipairs(t22) do
					t1._wake(v)
				end
			end)
		end
		t21.drop = function(p52)
			t21.waiting[p52] = nil
			t21.release(p52)
		end

		local s2 = "held"

		local function v155(p53)
			if t21.owner ~= p53 then
				return false
			end

			t21.renewed = t1.Lease.clock()

			return true
		end

		t21[s2] = v155
		t21.contested = function(p54)
			local v156 = t1.Lease.clock()
			local v157 = t1.Lease.rank(p54)

			for k, v in pairs(t21.waiting) do
				local v160 = t1.Lease.rank(k)

				if k ~= p54 and v156 - v < t1.Lease.WANT_TTL and (v160 < v157 or v160 == v157 and t1.Lease.MIN_HOLD <= v156 - t21.since) then
					return true
				end
			end

			return false
		end
		t21.busyText = function()
			return "[WAITING] Awaiting " .. t21.name .. " | " .. (t1.Lease.LABEL[t21.owner] or "Busy")
		end
		t21.run = function(p55, p56, ...)
			if not t21.lease(p55) then
				return false
			end

			local ok, result = pcall(p56, ...)

			t21.release(p55)

			return ok, result
		end

		return t21
	end
end

t1.Lease.all = function(p57, p58, p59, ...)
	for i, v in ipairs(p58) do
		if v.lease(p57) then
			continue
		end

		for i2 = i - 1, 1, -1 do
			p58[i2].release(p57)
		end

		return false
	end

	local ok, result = pcall(p59, ...)

	for i = #p58, 1, -1 do
		p58[i].release(p57)
	end

	return ok, result
end
t1.Lease.dropAll = function(p60)
	for _, v in ipairs(t1.Lease.list) do
		v.drop(p60)
	end
end
t1.Lease.RANK = {
	tour = 3,
	queue = 5,
	bots = 5,
	puzzles = 5,
	rush = 5,
	lessons = 5
}
t1.Lease.LABEL = {
	tour = "Auto Tournament",
	queue = "Auto Queue",
	bots = "Bot Games",
	puzzles = "Auto Puzzles",
	rush = "Puzzle Rush",
	lessons = "Lessons"
}
t1.Seat = t1.Lease.new("Seat")
t1.Study = t1.Lease.new("Study")
t1.call = function(p61, ...)
	if type(p61) ~= "function" then
		return false, "missing"
	end

	local v171 = table.pack(pcall(p61, ...))

	t1._restoreIdentity()

	return table.unpack(v171, 1, v171.n)
end
t1.G = {
	mods = {},
	_miss = {},
	_loadedSet = nil,
	_loadedAt = -1e9
}

do
	t1.G.loaded = function(p62)
		if type(getloadedmodules) ~= "function" then
			return true
		end

		if t1.G._loadedSet and not (os.clock() - t1.G._loadedAt > 3) then
			return t1.G._loadedSet[p62] == true
		end

		local ok, result = pcall(getloadedmodules)

		t1._restoreIdentity()

		if ok then
			if type(result) == "table" and #result ~= 0 then
				local loadedSet = {}

				for _, v in ipairs(result) do
					loadedSet[v] = true
				end

				local G = t1.G
				local G2 = t1.G
				local now = os.clock()

				G._loadedSet = loadedSet
				G2._loadedAt = now

				return t1.G._loadedSet[p62] == true
			end
		end

		return true
	end
end

t1.G.module = function(p63, p64)
	local v180 = p63 .. "." .. p64
	local v181 = t1.G.mods[v180]

	if v181 then
		return v181
	end

	local v182 = t1.G._miss[v180]

	if v182 and os.clock() - v182 < 5 then
		return nil
	end

	t1.G._miss[v180] = os.clock()

	local v183 = ReplicatedStorage:FindFirstChild(p63)
	local v184 = v183 and v183:FindFirstChild(p64)

	if not v184 or not v184:IsA("ModuleScript") or not t1.G.loaded(v184) then
		return nil
	end

	local v185, v186 = t1.call(require, v184)

	if not v185 or type(v186) ~= "table" then
		return nil
	end

	t1.G.mods[v180] = v186
	t1.G._miss[v180] = nil

	return v186
end
t1.G.mod = function(p65)
	if p65 == "Engine" then
		return t1.G.eng.lib() and t1.G.eng or nil
	end

	return t1.G.module("Chess", p65)
end
t1.G.app = function()
	local ChessClient = t1.G.module("ChessClient", "App")

	return type(ChessClient) == "table" and type(ChessClient.send) == "function" and ChessClient or nil
end

do
	t1.G.shop = function()
		return t1.G.module("ChessClient", "Shop")
	end
end

t1.G.remote = function(p66)
	local Chess = ReplicatedStorage:FindFirstChild("Chess")
	local attribute = Chess and Chess:GetAttribute("BuildId")

	if type(attribute) ~= "string" then
		return nil
	end

	local v190 = string.split(attribute, ":")
	local v191 = v190[1] and Chess:FindFirstChild(v190[1])
	local v192 = v190[({
		Action = 2,
		Event = 3,
		Request = 4
	})[p66] or 0]

	return v191 and v192 and v191:FindFirstChild(v192) or nil
end
t1.G.send = function(p67)
	if not (t1.Running or t1.G.closing) then
		return false
	end

	local v193 = t1.G.app()

	if v193 then
		return (t1.call(v193.send, p67))
	end

	return false
end
t1.G.request = function(p68)
	local v194 = t1.G.app()

	if v194 then
		if type(v194.request) == "function" then
			local v195 = coroutine.running()
			local u196 = false
			local v197 = false
			local u198

			task.spawn(function()
				local v199, v200 = t1.call(v194.request, p68)

				if u196 then
					return
				end

				u196 = true

				local v201 = v199 and type(v200) == "table" and v200 or false

				if v197 then
					task.spawn(v195, v201)
				else
					u198 = v201
				end
			end)

			local v202 = u198

			if v202 == nil then
				v197 = true
				task.delay(8, function()
					if u196 then
						return
					end

					u196 = true
					task.spawn(v195, false)
				end)
				v202 = coroutine.yield()
			end

			local v203 = v202 or nil

			return v203
		end
	end

	return nil
end
t1.G.reason = function(p69)
	if type(p69) == "table" then
		return t1._title(tostring(p69.reason or p69.message or "Refused"))
	end

	return "No Reply"
end
t1.G.dbg = function()
	local v204 = t1.G.app()
	local dbgOuter = v204 and rawget(v204, "debug")

	if type(dbgOuter) ~= "function" then
		return nil
	end

	if t1.G._dbgOuter == dbgOuter and t1.G._dbg then
		return t1.G._dbg, t1.G._tele
	end

	local getupvalues_ = type(debug) == "table" and debug.getupvalues or getupvalues

	if type(getupvalues_) ~= "function" then
		return nil
	end

	local ok, result = pcall(getupvalues_, dbgOuter)

	t1._restoreIdentity()

	if not ok or type(result) ~= "table" then
		return nil
	end

	local v209
	local v210

	for _, v in pairs(result) do
		if type(v) == "table" and type(rawget(v, "d")) == "number" and rawget(v, "m") ~= nil and rawget(v, "na") ~= nil then
			v210 = v
		elseif type(v) == "function" then
			if type(isexecutorclosure) ~= "function" or not isexecutorclosure(v) then
				v209 = v209 or v
			end
		end
	end

	if not v209 or not v210 then
		return nil
	end

	local G = t1.G
	local G2 = t1.G
	local G3 = t1.G

	t1.G._dbgOuter = dbgOuter
	G._dbg = v209
	G2._tele = v210
	G3._dbgBad = nil

	return v209, v210
end
t1.G.command = function(p70)
	local v216, v217 = t1.G.dbg()

	if not v216 then
		return false, "missing"
	end

	if t1.G._dbgBad then
		return false, "counted"
	end

	local d = v217.d
	local v219, v220 = t1.call(v216, p70)

	if v217.d ~= d then
		t1.G._dbgBad = true
	end

	return v219, v220
end
t1.G.eng = {}

do
	local eng = t1.G.eng

	local function v222(p71)
		return 22 + (p71 - 1) % 8 + (p71 - 1) // 8 * 10
	end
	local function v223(p72)
		local ok, result = pcall(p72.boardArray, p72)
		local ok2, result2 = pcall(p72.getFen, p72)

		return {
			eng = p72,
			board = ok and result or table.create(64, 0),
			turn = p72.side,
			full = p72.fullmove,
			fen = ok2 and result2 or nil
		}
	end
	local function v228(p73)
		local eng2 = p73.eng
		local ok, board = pcall(eng2.boardArray, eng2)
		local ok2, fen = pcall(eng2.getFen, eng2)

		if ok then
			p73.board = board
		end

		if ok2 then
			p73.fen = fen
		end

		local fullmove = eng2.fullmove

		p73.turn = eng2.side
		p73.full = fullmove
	end

	eng.lib = function()
		local chessEngine = t1.G.mods["Chess.Engine"] or eng._lib

		if chessEngine then
			return chessEngine
		end

		local chessClientApp = t1.G.mods["ChessClient.App"]
		local value = type(chessClientApp) == "table" and rawget(chessClientApp, "session") or nil
		local lib = type(value) == "table" and type(value.engine) == "table" and getmetatable(value.engine) or nil

		if type(lib) ~= "table" or type(rawget(lib, "new")) ~= "function" or type(rawget(lib, "getFen")) ~= "function" then
			return t1.G.module("Chess", "Engine")
		end

		eng._lib = lib

		return lib
	end
	eng.deserialize = function(p74)
		local v239 = eng.lib()

		if v239 then
			if type(p74) == "string" then
				local ok, result = pcall(v239.new, p74)

				if ok and type(result) == "table" then
					return v223(result)
				end

				return nil
			end
		end

		return nil
	end
	eng.toFEN = function(p75)
		local fen = type(p75) == "table" and p75.fen

		return fen or nil
	end
	eng.clone = function(p76)
		if type(p76) ~= "table" then
			return nil
		end

		local v243 = eng.deserialize(p76.fen)

		if v243 and p76.turn ~= v243.turn then
			local eng2 = v243.eng
			local turn = p76.turn

			v243.eng.side = p76.turn
			eng2.ep = 0
			v243.turn = turn
		end

		return v243
	end

	local function v246(p77, p78, p79, p80)
		local t23 = {}
		local n2 = 1
		local v249 = p80 or #p79

		for i = n2, v249 do
			local v251 = p79[i]
			local v252, v253 = p77.moveSquares64(v251)

			if v252 and v253 then
				t23[#t23 + 1] = {
					from = v252,
					to = v253,
					promo = p77.movePromo(v251) or 0,
					piece = p78.board[v252] or 0,
					int = v251
				}
			end
		end

		return t23
	end

	eng.legalMoves = function(p81)
		local v254 = eng.lib()

		if v254 then
			if type(p81) == "table" then
				local ok, result = pcall(p81.eng.legalMoves, p81.eng)

				if ok and type(result) == "table" then
					return v246(v254, p81, result)
				end

				return {}
			end
		end

		return {}
	end
	eng.pseudoMoves = function(p82)
		local v257 = eng.lib()

		if v257 then
			if type(p82) == "table" then
				local eng2 = p82.eng

				if eng2.side ~= p82.turn then
					local v259 = eng.clone(p82)

					if not v259 then
						return {}
					end

					eng2 = v259.eng
				end

				local t24 = {}
				local ok, result = pcall(eng2.genPseudo, eng2, t24, false)

				if ok then
					return v246(v257, p82, t24, tonumber(result) or #t24)
				end

				return {}
			end
		end

		return {}
	end

	local function v263(p83, p84)
		if p84.int then
			return p84.int
		end

		for _, v in ipairs(eng.legalMoves(p83)) do
			if v.from ~= p84.from or v.to ~= p84.to then
				continue
			end

			if (v.promo or 0) == (p84.promo or 0) then
				return v.int
			end
		end

		return nil
	end

	eng.makeMove = function(p85, p86)
		if type(p85) == "table" then
			if type(p86) == "table" then
				local v266 = v263(p85, p86)

				if not v266 then
					return false
				end

				if not pcall(p85.eng.makeMove, p85.eng, v266) then
					return false
				end

				v228(p85)

				return true
			end
		end

		return false
	end
	eng.undoMove = function(p87)
		if type(p87) ~= "table" then
			return false
		end

		local ok = pcall(p87.eng.undoMove, p87.eng)

		if ok then
			v228(p87)
		end

		return ok
	end
	eng.fromUci = function(p88, p89, p90)
		local v268 = eng.lib()

		if v268 then
			if not (type(p89) ~= "string" or #p89 < 4) then
				local v269 = string.lower(p89)
				local v270 = v268.algToIndex64(v269:sub(1, 2))
				local v271 = v268.algToIndex64(v269:sub(3, 4))
				local v272 = ({
					n = 2,
					b = 3,
					r = 4,
					q = 5
				})[v269:sub(5, 5)]

				v272 = v272 or 0

				if not v270 or not v271 then
					return nil
				end

				local v273
				local ipairs_ = ipairs
				local v275 = p90 or eng.legalMoves(p88)

				for _, v in ipairs_(v275) do
					if v.from ~= v270 or v.to ~= v271 then
						continue
					end

					if (v.promo or 0) == v272 then
						return v
					end

					if v272 == 0 and v.promo == 5 then
						v273 = v
					end
				end

				return v273
			end
		end

		return nil
	end
	eng.toUci = function(p91)
		local v278 = eng.lib()

		if not v278 or type(p91) ~= "table" then
			return nil
		end

		local ok, result = pcall(v278.index64ToAlg, p91.from)
		local ok2, result2 = pcall(v278.index64ToAlg, p91.to)

		if ok and ok2 then
			return result .. result2 .. (({
				[2] = "n",
				[3] = "b",
				[4] = "r",
				[5] = "q"
			})[p91.promo or 0] or "")
		end

		return nil
	end
	eng.san = function(p92, p93)
		if type(p92) ~= "table" or type(p93) ~= "table" then
			return nil
		end

		local v283 = v263(p92, p93)

		if not v283 then
			return nil
		end

		local ok, result = pcall(p92.eng.moveToSan, p92.eng, v283)

		return ok and result or nil
	end
	eng.inCheck = function(p94, p95)
		if type(p94) ~= "table" then
			return false
		end

		local turn = p95 or p94.turn
		local eng2 = p94.eng
		local v288 = type(eng2.kingSq) == "table" and eng2.kingSq[turn]

		if not v288 or v288 == 0 then
			return false
		end

		local ok, result = pcall(eng2.isAttacked, eng2, v288, -turn)

		return ok and result == true
	end
	eng.isAttacked = function(p96, p97, p98)
		if type(p96) == "table" then
			if type(p97) == "number" then
				local ok, result = pcall(p96.eng.isAttacked, p96.eng, v222(p97), p98)

				return ok and result == true
			end
		end

		return false
	end
	eng.sqName = function(p99)
		local ok, result = pcall(eng.lib().index64ToAlg, p99)

		return ok and result or "?"
	end
	t1.G._drawOffer = {}
	t1.G.session = function()
		local v295 = t1.G.app()
		local session = v295 and v295.session

		return type(session) == "table" and session or nil, v295
	end
	t1.G.seat = function(p100, p101)
		local v297 = type(p100) == "table" and p100 or {}
		local display = v297.display

		if p101 and type(v297.bot) == "table" then
			display = display or v297.bot.name
		end

		return {
			name = display and tostring(display) or nil,
			rating = tonumber(v297.rating),
			bot = p101
		}
	end
	t1.G.game = function()
		local v299 = t1.G.session()

		if v299 and (v299.kind == "online" or v299.kind == "bot") then
			return t1.G.gameOf(v299, true)
		end

		return t1.G._last
	end
	t1.G.gameOf = function(p102, p103)
		local ucis = type(p102.ucis) == "table" and p102.ucis or {}
		local over = p102.over and true or false
		local v302 = t1.G._drawOffer[p102.id or p102]
		local summons = type(p102.summons) == "table" and #p102.summons or 0
		local _gc = t1.G._gc

		if _gc and _gc.session == p102 and _gc.ply == #ucis and _gc.summons == summons and _gc._over == over and _gc.drawOffer == v302 then
			return _gc
		end

		local engine = p102.engine

		local function v306()
			return engine:getFen()
		end

		local ok, state = pcall(v306)

		if not ok or type(state) ~= "string" then
			local v309 = _gc and _gc.session == p102 and _gc or nil

			return v309
		end

		local you = tonumber(p102.myColor) or 0
		local bot = p102.kind == "bot" and (p102.bot or true) or nil
		local gc = {
			session = p102
		}

		gc.id = tostring(p102.id or p102)
		gc.kind = p102.kind
		gc.you = you
		gc.ply = #ucis
		gc.moves = ucis
		gc.summons = summons
		gc.sans = type(p102.sans) == "table" and p102.sans or {}
		gc.state = state
		gc.start = p102.startFen
		gc.drawOffer = v302
		gc._over = over
		gc.white = t1.G.seat(p102.white, you == -1 and bot or nil)
		gc.black = t1.G.seat(p102.black, you == 1 and bot or nil)

		if over then
			gc.over = {
				result = p102.result,
				reason = p102.reason
			}
		end

		local v313 = ucis[#ucis]
		local v314 = eng.lib()
		local G

		if type(v313) == "string" and v314 then
			local v316 = v314.algToIndex64(v313:sub(1, 2))
			local v317 = v314.algToIndex64(v313:sub(3, 4))

			if v316 and v317 then
				gc.last = {
					from = v316,
					to = v317
				}
			end

			if p103 then
				G = t1.G
				t1.G._gc = gc
				G._last = gc

				return gc
			end
		elseif p103 then
			G = t1.G
			t1.G._gc = gc
			G._last = gc
		end

		return gc
	end
end

t1.G.profile = function()
	local v318 = t1.G.app()

	return v318 and type(v318.profile) == "table" and v318.profile or nil
end

do
	t1.G.tasks = function()
		local v319 = t1.G.app()

		return v319 and type(v319.tasks) == "table" and v319.tasks or nil
	end
end

t1.G.tokens = function()
	local v320 = t1.G.tasks()

	return v320 and tonumber(v320.tokens) or 0
end

do
	t1.G.applyReply = function(p104)
		local v321 = t1.G.app()

		if not v321 or type(p104) ~= "table" then
			return
		end

		local pages = v321.pages

		if type(p104.tasks) == "table" and type(pages) == "table" and type(pages.tasks) == "table" then
			t1.call(pages.tasks.apply, p104.tasks, false)
		end

		if type(p104.cos) == "table" and type(v321.setCos) == "function" then
			t1.call(v321.setCos, p104.cos)
		end
	end
end

t1.G.HINT = Color3.fromRGB(94, 196, 92)

do
	t1.G.board = function()
		local v323 = t1.G.app()
		local board = v323 and v323.board

		if type(board) ~= "table" or typeof(board.frame) ~= "Instance" or type(board.sqPos) ~= "function" then
			return nil
		end

		local _bw = t1.G._bw

		if not _bw or _bw.view ~= board then
			_bw = {
				view = board,
				arrows = {},
				hintEsp = {
					worker = "hint",
					z = 5,
					flags = {
						layer = "AssistArrowLayer"
					}
				},
				cellPos = function(p105, p106)
					return board:sqPos(p106)
				end,
				showHint = function(p107, p108)
					local v326 = t1.Esp.group(p107.hintEsp, p107, "arrow")

					if not v326 or type(p108) ~= "table" then
						return false
					end

					v326:ClearAllChildren()
					t1.Esp.arrow(v326, p107, p108.from, p108.to, t1.G.HINT, 0.15, 1)
					p107.arrows.hint = {
						from = p108.from,
						to = p108.to
					}

					return true
				end,
				renderArrows = function(p109)
					if p109.arrows.hint == nil then
						t1.Esp.clear(p109.hintEsp)
					end
				end,
				setEval = function(p110, p111)
					if p111 == nil then
						return v323.setEval(nil, nil)
					end

					if not (math.abs(p111) >= 99000) then
						return v323.setEval(p111, nil)
					end

					local v327 = 100000 - math.abs(p111)
					local v328 = p111 > 0 and 1 or -1

					return v323.setEval(v328 * 10000, v328 * math.max(1, math.ceil(v327 / 2)))
				end
			}
			t1.G._bw = _bw
		end

		local flipped = board.flipped == true

		_bw.frame = board.frame
		_bw.flipped = flipped
		_bw.size = board.frame.AbsoluteSize.X

		return _bw
	end
end

t1.G.tcs = function()
	local Config = t1.G.mod("Config")
	local t25 = {}
	local TIME_CONTROLS = Config and type(Config.TIME_CONTROLS) == "table" and Config.TIME_CONTROLS or {}

	for _, v in ipairs(TIME_CONTROLS) do
		if type(v) == "table" and v.id and v.label then
			t25[#t25 + 1] = {
				key = tostring(v.id),
				label = tostring(v.label)
			}
		end
	end

	return #t25 > 0 and t25 or t2
end
t1.G.tcKey = function(p112)
	for _, v in ipairs(t1.G.tcs()) do
		if v.label == p112 then
			return v.key
		end
	end

	return "3+2"
end
t1.G.tcLabel = function(p113)
	for _, v in ipairs(t1.G.tcs()) do
		if v.key == p113 then
			return v.label
		end
	end

	return p113 and tostring(p113) or "Untimed"
end
t1.G.bots = function()
	local Config = t1.G.mod("Config")
	local t26 = {}
	local BOTS = Config and type(Config.BOTS) == "table" and Config.BOTS or {}

	for _, v in ipairs(BOTS) do
		if type(v) == "table" then
			if v.id and tonumber(v.rating) then
				t26[#t26 + 1] = {
					key = tostring(v.id),
					name = tostring(v.name or t1._title(v.id)),
					elo = tonumber(v.rating)
				}
			end
		end
	end

	if #t26 == 0 then
		return t3
	end

	table.sort(t26, function(p114, p115)
		return p114.elo < p115.elo
	end)

	return t26
end

do
	t1.G.reactions = function()
		local Config = t1.G.mod("Config")
		local t27 = {}
		local QUICK_CHAT = Config and type(Config.QUICK_CHAT) == "table" and Config.QUICK_CHAT or t4

		for _, v in ipairs(QUICK_CHAT) do
			if type(v) == "string" and v:match("%a") then
				t27[#t27 + 1] = v
			end
		end

		return #t27 > 0 and t27 or t4
	end
end

t1.G.chatIndex = function(p116)
	local Config = t1.G.mod("Config")
	local QUICK_CHAT

	if Config then
		QUICK_CHAT = type(Config.QUICK_CHAT) == "table" and Config.QUICK_CHAT

		if not QUICK_CHAT then
			QUICK_CHAT = t4

			return table.find(QUICK_CHAT, p116)
		end
	else
		QUICK_CHAT = t4
	end

	return table.find(QUICK_CHAT, p116)
end

do
	t1.G.taskDefs = function()
		local Config = t1.G.mod("Config")
		local t28 = {}
		local DAILY_TASKS = Config and type(Config.DAILY_TASKS) == "table" and Config.DAILY_TASKS or {}

		for _, v in ipairs(DAILY_TASKS) do
			if type(v) == "table" and v.id and tonumber(v.goal) then
				t28[#t28 + 1] = {
					id = v.id,
					label = tostring(v.label or v.id),
					goal = tonumber(v.goal),
					def = v
				}
			end
		end

		local v356 = #t28 > 0

		return v356 and t28 or t5
	end
end

do
	t1.G.rarities = function()
		local Cosmetics = t1.G.mod("Cosmetics")
		local t29 = {}
		local RARITIES = Cosmetics and type(Cosmetics.RARITIES) == "table" and Cosmetics.RARITIES or {}

		for _, v in ipairs(RARITIES) do
			if type(v) == "table" and v.name then
				t29[#t29 + 1] = tostring(v.name)
			end
		end

		return #t29 > 0 and t29 or t7
	end
end

t1.G.rarityRank = function(p117)
	local Cosmetics = t1.G.mod("Cosmetics")

	if Cosmetics then
		if type(Cosmetics.RARITIES) == "table" then
			for i, rarity in ipairs(Cosmetics.RARITIES) do
				if type(rarity) == "table" and rarity.id == p117 then
					return i
				end
			end

			local v365 = type(Cosmetics.RARITY) == "table" and Cosmetics.RARITY[p117]

			return type(v365) == "table" and tonumber(v365.order) or 0
		end
	end

	return 0
end
t1.G.rarityName = function(p118)
	local Cosmetics = t1.G.mod("Cosmetics")
	local v367 = Cosmetics and type(Cosmetics.RARITY) == "table" and Cosmetics.RARITY[p118]

	return type(v367) == "table" and tostring(v367.name) or t1._title(tostring(p118))
end
t1.G.categories = function()
	local Cosmetics = t1.G.mod("Cosmetics")
	local t30 = {}
	local TYPES = Cosmetics and type(Cosmetics.TYPES) == "table" and Cosmetics.TYPES or {}

	for _, v in ipairs(TYPES) do
		if type(v) == "table" and v.id then
			t30[#t30 + 1] = {
				id = v.id,
				name = tostring(v.name or v.id),
				crate = tostring(v.crate or v.id)
			}
		end
	end

	return #t30 > 0 and t30 or t8
end
t1.G.categoryNames = function()
	return v26(t1.G.categories(), "name")
end
t1.G.crates = function()
	local Cosmetics = t1.G.mod("Cosmetics")
	local t31 = {}
	local CRATES = Cosmetics and type(Cosmetics.CRATES) == "table" and Cosmetics.CRATES or {}

	for _, v in ipairs(CRATES) do
		if type(v) == "table" then
			if v.id and v.crate then
				t31[#t31 + 1] = {
					id = v.id,
					crate = tostring(v.crate),
					event = v.event
				}
			end
		end
	end

	if #t31 == 0 then
		for _, v in ipairs(t8) do
			t31[#t31 + 1] = {
				id = v.id,
				crate = v.crate
			}
		end
	end

	return t31
end

do
	t1.G.crateNames = function()
		return v26(t1.G.crates(), "crate")
	end
end

do
	t1.G.codes = function()
		local Chess = ReplicatedStorage:FindFirstChild("Chess")
		local attribute = Chess and Chess:GetAttribute("CodesNote")
		local t32 = {}

		if type(attribute) == "string" then
			for match in attribute:gmatch("[%w_]+") do
				if #match >= 4 and match:upper() == match then
					if match:find("%u") and not table.find(t32, match) then
						t32[#t32 + 1] = match
					end
				end
			end
		end

		for _, v in ipairs(t6) do
			if not table.find(t32, v) then
				t32[#t32 + 1] = v
			end
		end

		return t32
	end
end

t1.Hook = {
	list = {}
}
t1.Hook.wrap = function(p119, p120, p121)
	if type(p119) ~= "table" then
		return false
	end

	for _, v in ipairs(t1.Hook.list) do
		if v.tbl ~= p119 or v.name ~= p120 then
			continue
		end

		return true
	end

	local value = rawget(p119, p120)

	if type(value) ~= "function" then
		return false
	end

	local v389 = p121(value)

	if not pcall(function()
		p119[p120] = v389
	end) then
		return false
	end

	t1.Hook.list[#t1.Hook.list + 1] = {
		tbl = p119,
		name = p120,
		orig = value,
		wrapper = v389
	}

	return true
end

do
	t1.Hook.restore = function()
		for _, v in ipairs(t1.Hook.list) do
			if rawget(v.tbl, v.name) == v.wrapper then
				pcall(function()
					v.tbl[v.name] = v.orig
				end)
			end
		end

		t1.Hook.list = {}
	end
end

t1.Q = {
	state = nil,
	at = 0
}
t1.Chal = {
	inbox = {}
}

do
	local function onPush(p122)
		if not t1.Running or type(p122) ~= "table" then
			return
		end

		t1._restoreIdentity()

		local type_ = p122.type
		local v394 = t1.G.session()

		if type_ ~= "drawOffer" then
			if type_ == "drawDeclined" or type_ == "drawSent" or type_ == "gameEnd" or type_ == "move" and p122.drawCleared then
				if p122.id == nil then
					if v394 and v394.id then
						t1.G._drawOffer[v394.id] = nil
					end
				else
					t1.G._drawOffer[p122.id] = nil
				end
			end
		elseif v394 and v394.id == p122.id and v394.myColor then
			t1.G._drawOffer[p122.id] = -v394.myColor
		end

		if type_ == "gameEnd" or type_ == "gameStart" or type_ == "move" or type_ == "matchFound" or type_ == "summon" then
			if type_ == "matchFound" then
				local Q = t1.Q
				local Q2 = t1.Q
				local now = os.clock()

				Q.state = type_
				Q2.at = now
			end

			t1.onBoard((type_ == "move" or type_ == "summon") and "move" or "session")
		elseif type_ == "drawOffer" or type_ == "drawDeclined" then
			t1._wake("board")
		elseif type_ == "profile" then
			t1.Study.echoAt = os.clock()
			t1._wake("rewards")
			t1._wake("queue")
			t1._wake("bots")
			t1._wake("study")
		elseif type_ ~= "chat" then
			if type_ == "challenge" then
				if p122.id ~= nil then
					t1.Chal.inbox[p122.id] = p122
				end

				t1._wake("challenges")
			elseif type_ ~= "challengeCancelled" then
				if type_ == "queue" or type_ == "matchFound" or type_ == "joinFailed" or type_ == "rejoinFailed" then
					local Q = t1.Q
					local Q2 = t1.Q
					local now = os.clock()

					Q.state = type_
					Q2.at = now
					t1._wake("queue")
					t1._wake("bots")
				end
			elseif p122.id ~= nil then
				t1.Chal.inbox[p122.id] = nil
			end
		elseif v394 and v394.id == p122.id and tonumber(p122.from) == v394.myColor and t1.Chat then
			t1.Chat.echoAt = os.clock()
		end

		if t1.Tour and (type_ == "gameEnd" or type(type_) == "string" and string.sub(type_, 1, 4) == "tour") then
			if type_ == "tour" and type(p122.view) == "table" then
				t1.Tour.take(p122.view)
			elseif type_ ~= "tourCount" then
				t1.Tour.at = 0
			end

			t1._wake("tour")
		end

		if t1._sig then
			pcall(function()
				t1._sig:Fire(type_)
			end)
		end

		t1._wake("status")
	end

	t1.onPush = onPush
end

t1.onBoard = function(p123)
	if not t1.Running then
		return
	end

	t1._restoreIdentity()

	local v401 = t1.G.game()

	if t1.Hist then
		local session = t1.Hist.session

		if session then
			if session ~= (v401 and v401.session) then
				if session.over and not t1.Hist.ended then
					pcall(t1.Hist.ingest, t1.G.gameOf(session))
				end
			end
		end

		if v401 then
			pcall(t1.Hist.ingest, v401)
		end
	end

	t1._wake("board")
	t1._wake("study")

	if p123 ~= "move" then
		t1._wake("queue")
		t1._wake("bots")
	end

	if t1._sig then
		pcall(function()
			t1._sig:Fire(p123)
		end)
	end

	t1._wake("status")
end

do
	t1.onPuzzleRender = function()
		if not t1.Running then
			return
		end

		t1._wake("pzassist")
		t1._wake("puzzles")
		t1._wake("rush")
	end
end

t1.G.hook = function()
	local v403 = t1.G.app()

	if not v403 then
		return false
	end

	if t1.G._hooked == v403 then
		return true
	end

	local function v404(p124)
		local function v405(p125)
			local function v406(...)
				local v407 = table.pack(p125(...))

				task.defer(t1.onBoard, p124)

				return table.unpack(v407, 1, v407.n)
			end

			return v406
		end

		return v405
	end

	t1.Hook.wrap(v403, "afterMove", v404("move"))
	t1.Hook.wrap(v403, "setSession", v404("session"))
	t1.Hook.wrap(v403, "endLocalGame", v404("over"))
	t1.Hook.wrap(v403, "render", function(p126)
		local function v408(...)
			local v409 = table.pack(p126(...))
			local value = rawget(v403, "session")

			if type(value) == "table" then
				if type(value.pz) == "table" then
					task.defer(t1.onPuzzleRender)
				end
			end

			return table.unpack(v409, 1, v409.n)
		end

		return v408
	end)

	local Event = t1.G.remote("Event")

	if Event then
		if Event:IsA("RemoteEvent") and not t1.G._eventConn then
			t1.G._eventConn = Event.OnClientEvent:Connect(function(p127)
				task.defer(t1.onPush, p127)
			end)
		end

		t1.G._hooked = v403

		if t1.wakeAll then
			t1.wakeAll()
		end
	else
		t1.G._hooked = v403

		if t1.wakeAll then
			t1.wakeAll()
		end
	end

	return true
end
t1._sig = Instance.new("BindableEvent")

do
	local function v412()
		local t33 = {
			-11,
			-10,
			-9,
			-1,
			1,
			9,
			10,
			11
		}
		local t34 = {
			-11,
			-9,
			9,
			11
		}
		local t35 = {
			-10,
			-1,
			1,
			10
		}
		local t36 = {}
		local side = 1
		local castle = 0
		local ep = 0
		local t37 = {
			0,
			[-1] = 0
		}
		local h1 = 0
		local h2 = 0
		local mg = 0
		local eg = 0
		local phase = 0
		local halfmove = 0
		local t38 = {
			0,
			[-1] = 0
		}
		local n3 = 625341585

		local function v429()
			n3 = (n3 * 1103515245 + 12345) % 4294967296

			local v430 = n3

			n3 = (n3 * 1103515245 + 12345) % 4294967296

			local v431 = n3 % 65536 * 65536

			return bit32.bxor(v430, math.floor(n3 / 65536) + v431) % 4294967296
		end

		local t39 = {}
		local t40 = {}

		for i = 1, 12 do
			local t41 = {}
			local t42 = {}

			t39[i] = t41
			t40[i] = t42

			for i2 = 21, 98 do
				t41[i2] = v429()
				t42[i2] = v429()
			end
		end

		local v438 = v429()
		local v439 = v429()
		local t43 = {}
		local t44 = {}

		for i = 0, 15 do
			t43[i] = v429()
			t44[i] = v429()
		end

		local t45 = {}
		local t46 = {}

		for i = 1, 8 do
			t45[i] = v429()
			t46[i] = v429()
		end

		local t47, t48, t49, v449, v450, v451, v452

		do
			local function v453(p128)
				return p128 > 0 and p128 or 6 - p128
			end

			local t50 = {
				82,
				337,
				365,
				477,
				1025,
				0
			}
			local t51 = {
				94,
				281,
				297,
				512,
				936,
				0
			}
			local t52 = {
				0,
				1,
				1,
				2,
				4,
				0
			}

			t47 = {
				100,
				320,
				330,
				500,
				900,
				20000,
				[0] = 0
			}

			local t53 = {
				{
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					98,
					134,
					61,
					95,
					68,
					126,
					34,
					-11,
					-6,
					7,
					26,
					31,
					65,
					56,
					25,
					-20,
					-14,
					13,
					6,
					21,
					23,
					12,
					17,
					-23,
					-27,
					-2,
					-5,
					12,
					17,
					6,
					10,
					-25,
					-26,
					-4,
					-4,
					-10,
					3,
					3,
					33,
					-12,
					-35,
					-1,
					-20,
					-23,
					-15,
					24,
					38,
					-22,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0
				},
				{
					-167,
					-89,
					-34,
					-49,
					61,
					-97,
					-15,
					-107,
					-73,
					-41,
					72,
					36,
					23,
					62,
					7,
					-17,
					-47,
					60,
					37,
					65,
					84,
					129,
					73,
					44,
					-9,
					17,
					19,
					53,
					37,
					69,
					18,
					22,
					-13,
					4,
					16,
					13,
					28,
					19,
					21,
					-8,
					-23,
					-9,
					12,
					10,
					19,
					17,
					25,
					-16,
					-29,
					-53,
					-12,
					-3,
					-1,
					18,
					-14,
					-19,
					-105,
					-21,
					-58,
					-33,
					-17,
					-28,
					-19,
					-23
				},
				{
					-29,
					4,
					-82,
					-37,
					-25,
					-42,
					7,
					-8,
					-26,
					16,
					-18,
					-13,
					30,
					59,
					18,
					-47,
					-16,
					37,
					43,
					40,
					35,
					50,
					37,
					-2,
					-4,
					5,
					19,
					50,
					37,
					37,
					7,
					-2,
					-6,
					13,
					13,
					26,
					34,
					12,
					10,
					4,
					0,
					15,
					15,
					15,
					14,
					27,
					18,
					10,
					4,
					15,
					16,
					0,
					7,
					21,
					33,
					1,
					-33,
					-3,
					-14,
					-21,
					-13,
					-12,
					-39,
					-21
				},
				{
					32,
					42,
					32,
					51,
					63,
					9,
					31,
					43,
					27,
					32,
					58,
					62,
					80,
					67,
					26,
					44,
					-5,
					19,
					26,
					36,
					17,
					45,
					61,
					16,
					-24,
					-11,
					7,
					26,
					24,
					35,
					-8,
					-20,
					-36,
					-26,
					-12,
					-1,
					9,
					-7,
					6,
					-23,
					-45,
					-25,
					-16,
					-17,
					3,
					0,
					-5,
					-33,
					-44,
					-16,
					-20,
					-9,
					-1,
					11,
					-6,
					-71,
					-19,
					-13,
					1,
					17,
					16,
					7,
					-37,
					-26
				},
				{
					-28,
					0,
					29,
					12,
					59,
					44,
					43,
					45,
					-24,
					-39,
					-5,
					1,
					-16,
					57,
					28,
					54,
					-13,
					-17,
					7,
					8,
					29,
					56,
					47,
					57,
					-27,
					-27,
					-16,
					-16,
					-1,
					17,
					-2,
					1,
					-9,
					-26,
					-9,
					-10,
					-2,
					-4,
					3,
					-3,
					-14,
					2,
					-11,
					-2,
					-5,
					2,
					14,
					5,
					-35,
					-8,
					11,
					2,
					8,
					15,
					-3,
					1,
					-1,
					-18,
					-9,
					10,
					-15,
					-25,
					-31,
					-50
				},
				{
					-65,
					23,
					16,
					-15,
					-56,
					-34,
					2,
					13,
					29,
					-1,
					-20,
					-7,
					-8,
					-4,
					-38,
					-29,
					-9,
					24,
					2,
					-16,
					-20,
					6,
					22,
					-22,
					-17,
					-20,
					-12,
					-27,
					-30,
					-25,
					-14,
					-36,
					-49,
					-1,
					-27,
					-39,
					-46,
					-44,
					-33,
					-51,
					-14,
					-14,
					-22,
					-46,
					-44,
					-30,
					-15,
					-27,
					1,
					7,
					-8,
					-64,
					-43,
					-16,
					9,
					8,
					-15,
					36,
					12,
					-54,
					8,
					-28,
					24,
					14
				}
			}
			local t54 = {
				{
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					178,
					173,
					158,
					134,
					147,
					132,
					165,
					187,
					94,
					100,
					85,
					67,
					56,
					53,
					82,
					84,
					32,
					24,
					13,
					5,
					-2,
					4,
					17,
					17,
					13,
					9,
					-3,
					-7,
					-7,
					-8,
					3,
					-1,
					4,
					7,
					-6,
					1,
					0,
					-5,
					-1,
					-8,
					13,
					8,
					8,
					10,
					13,
					0,
					2,
					-7,
					0,
					0,
					0,
					0,
					0,
					0,
					0,
					0
				},
				{
					-58,
					-38,
					-13,
					-28,
					-31,
					-27,
					-63,
					-99,
					-25,
					-8,
					-25,
					-2,
					-9,
					-25,
					-24,
					-52,
					-24,
					-20,
					10,
					9,
					-1,
					-9,
					-19,
					-41,
					-17,
					3,
					22,
					22,
					22,
					11,
					8,
					-18,
					-18,
					-6,
					16,
					25,
					16,
					17,
					4,
					-18,
					-23,
					-3,
					-1,
					15,
					10,
					-3,
					-20,
					-22,
					-42,
					-20,
					-10,
					-5,
					-2,
					-20,
					-23,
					-44,
					-29,
					-51,
					-23,
					-15,
					-22,
					-18,
					-50,
					-64
				},
				{
					-14,
					-21,
					-11,
					-8,
					-7,
					-9,
					-17,
					-24,
					-8,
					-4,
					7,
					-12,
					-3,
					-13,
					-4,
					-14,
					2,
					-8,
					0,
					-1,
					-2,
					6,
					0,
					4,
					-3,
					9,
					12,
					9,
					14,
					10,
					3,
					2,
					-6,
					3,
					13,
					19,
					7,
					10,
					-3,
					-9,
					-12,
					-3,
					8,
					10,
					13,
					3,
					-7,
					-15,
					-14,
					-18,
					-7,
					-1,
					4,
					-9,
					-15,
					-27,
					-23,
					-9,
					-23,
					-5,
					-9,
					-16,
					-5,
					-17
				},
				{
					13,
					10,
					18,
					15,
					12,
					12,
					8,
					5,
					11,
					13,
					13,
					11,
					-3,
					3,
					8,
					3,
					7,
					7,
					7,
					5,
					4,
					-3,
					-5,
					-3,
					4,
					3,
					13,
					1,
					2,
					1,
					-1,
					2,
					3,
					5,
					8,
					4,
					-5,
					-6,
					-8,
					-11,
					-4,
					0,
					-5,
					-1,
					-7,
					-12,
					-8,
					-16,
					-6,
					-6,
					0,
					2,
					-9,
					-9,
					-11,
					-3,
					-9,
					2,
					3,
					-1,
					-5,
					-13,
					4,
					-20
				},
				{
					-9,
					22,
					22,
					27,
					27,
					19,
					10,
					20,
					-17,
					20,
					32,
					41,
					58,
					25,
					30,
					0,
					-20,
					6,
					9,
					49,
					47,
					35,
					19,
					9,
					3,
					22,
					24,
					45,
					57,
					40,
					57,
					36,
					-18,
					28,
					19,
					47,
					31,
					34,
					39,
					23,
					-16,
					-27,
					15,
					6,
					9,
					17,
					10,
					5,
					-22,
					-23,
					-30,
					-16,
					-16,
					-23,
					-36,
					-32,
					-33,
					-28,
					-22,
					-43,
					-5,
					-32,
					-20,
					-41
				},
				{
					-74,
					-35,
					-18,
					-18,
					-11,
					15,
					4,
					-17,
					-12,
					17,
					14,
					17,
					17,
					38,
					23,
					11,
					10,
					17,
					23,
					15,
					20,
					45,
					44,
					13,
					-8,
					22,
					24,
					27,
					26,
					33,
					26,
					3,
					-18,
					-4,
					21,
					24,
					27,
					23,
					9,
					-11,
					-19,
					-3,
					11,
					21,
					23,
					16,
					7,
					-9,
					-27,
					-11,
					4,
					13,
					14,
					4,
					-5,
					-17,
					-53,
					-34,
					-21,
					-11,
					-28,
					-14,
					-24,
					-43
				}
			}

			t48 = {}

			local t55 = {}

			for i = 21, 98 do
				local v461 = math.floor(i / 10) - 2
				local v462 = i % 10 - 1

				if v461 >= 0 and v461 <= 7 and v462 >= 0 and v462 <= 7 then
					t48[i] = v461 * 8 + v462 + 1
					t55[i] = (7 - v461) * 8 + v462 + 1
				end
			end

			t49 = {}

			for i = 21, 98 do
				if t48[i] then
					t49[#t49 + 1] = i
				end
			end

			v449 = function(p129, p130)
				if p129 > 0 then
					return t50[p129] + t53[p129][t48[p130]]
				end

				return -(t50[-p129] + t53[-p129][t55[p130]])
			end
			v450 = function(p131, p132)
				if p131 > 0 then
					return t51[p131] + t54[p131][t48[p132]]
				end

				return -(t51[-p131] + t54[-p131][t55[p132]])
			end

			local t56 = {
				mg = {},
				eg = {},
				z1 = {},
				z2 = {},
				ph = {},
				big = {}
			}

			for i = -6, 6 do
				if i ~= 0 then
					local v466 = i + 7
					local v467 = v453(i)
					local t57 = {}
					local t58 = {}
					local t59 = {}
					local t60 = {}

					for i2 = 21, 98 do
						if t48[i2] then
							local v473 = v449(i, i2)
							local v474 = v450(i, i2)

							t57[i2] = v473
							t58[i2] = v474

							local v475 = t40[v467][i2]

							t59[i2] = t39[v467][i2]
							t60[i2] = v475
						end
					end

					local eg2 = t56.eg
					local z1 = t56.z1
					local z2 = t56.z2

					t56.mg[v466] = t57
					eg2[v466] = t58
					z1[v466] = t59
					z2[v466] = t60
					t56.ph[v466] = t52[math.abs(i)]
					t56.big[v466] = math.abs(i) ~= 1 and math.abs(i) ~= 6 and (i > 0 and 1 or -1) or 0
				end
			end

			local mg2 = t56.mg
			local eg2 = t56.eg
			local z1 = t56.z1
			local z2 = t56.z2
			local ph = t56.ph
			local big = t56.big

			v451 = function(p133, p134)
				t36[p134] = p133

				local v485 = p133 + 7

				h1 = bit32.bxor(h1, z1[v485][p134])
				h2 = bit32.bxor(h2, z2[v485][p134])
				mg += mg2[v485][p134]
				eg += eg2[v485][p134]
				phase += ph[v485]

				if p133 == 6 then
					t37[1] = p134
				elseif p133 == -6 then
					t37[-1] = p134
				end

				local v486 = big[v485]

				if v486 ~= 0 then
					t38[v486] += 1
				end
			end
			v452 = function(p135)
				local v487 = t36[p135]

				t36[p135] = 0

				local v488 = v487 + 7

				h1 = bit32.bxor(h1, z1[v488][p135])
				h2 = bit32.bxor(h2, z2[v488][p135])
				mg -= mg2[v488][p135]
				eg -= eg2[v488][p135]
				phase -= ph[v488]

				local v489 = big[v488]

				if v489 ~= 0 then
					t38[v489] -= 1
				end

				return v487
			end
		end

		local function v490()
			for i = 0, 119 do
				t36[i] = 13
			end

			for i = 21, 98 do
				if t48[i] then
					t36[i] = 0
				end
			end

			side = 1
			castle = 0
			ep = 0
			h1 = 0
			h2 = 0
			mg = 0
			eg = 0
			phase = 0
			halfmove = 0
			t37[1] = 0
			t37[-1] = 0
			t38[1] = 0
			t38[-1] = 0
		end

		local t61 = {
			P = 1,
			N = 2,
			B = 3,
			R = 4,
			Q = 5,
			K = 6,
			p = -1,
			n = -2,
			b = -3,
			r = -4,
			q = -5,
			k = -6
		}

		local function v494(p136)
			v490()

			local match, v496, v497, v498, v499 = p136:match("^(%S+)%s+(%S+)%s*(%S*)%s*(%S*)%s*(%S*)")

			if not match then
				return false
			end

			local n4 = 21

			for i = 1, #match do
				local v502 = match:sub(i, i)

				if v502 == "/" then
					n4 = math.floor(n4 / 10) * 10 + 11

					continue
				end

				if tonumber(v502) then
					n4 += tonumber(v502)

					continue
				end

				local v503 = t61[v502]

				if not v503 then
					return false
				end

				v451(v503, n4)
				n4 += 1
			end

			side = v496 == "w" and 1 or -1

			local v504 = v497 or "-"

			castle = 0

			if v504:find("K", 1, true) then
				castle += 1
			end

			if v504:find("Q", 1, true) then
				castle += 2
			end

			if v504:find("k", 1, true) then
				castle += 4
			end

			if v504:find("q", 1, true) then
				castle += 8
			end

			ep = 0

			if v498 and v498 ~= "-" and v498 ~= "" then
				local v505 = v498:byte(1) - 96
				local v506 = tonumber(v498:sub(2, 2))

				if v505 and v506 then
					ep = (10 - v506) * 10 + v505
				end
			end

			halfmove = tonumber(v499) or 0

			if side == -1 then
				h1 = bit32.bxor(h1, v438)
				h2 = bit32.bxor(h2, v439)
			end

			h1 = bit32.bxor(h1, t43[castle])
			h2 = bit32.bxor(h2, t44[castle])

			if ep ~= 0 then
				h1 = bit32.bxor(h1, t45[ep % 10])
				h2 = bit32.bxor(h2, t46[ep % 10])
			end

			return true
		end
		local function v507(p137, p138)
			local v508 = t36
			local n5, n6, n7, n8, n9

			if p138 == 1 then
				if v508[p137 + 9] == 1 or v508[p137 + 11] == 1 then
					return true
				end

				n5 = 2
				n6 = 6
				n7 = 3
				n8 = 4
				n9 = 5
			else
				if v508[p137 - 9] == -1 or v508[p137 - 11] == -1 then
					return true
				end

				n5 = -2
				n6 = -6
				n7 = -3
				n8 = -4
				n9 = -5
			end

			if v508[p137 - 21] ~= n5 and v508[p137 - 19] ~= n5 and v508[p137 - 12] ~= n5 and v508[p137 - 8] ~= n5 and v508[p137 + 8] ~= n5 and v508[p137 + 12] ~= n5 and v508[p137 + 19] ~= n5 then
				if v508[p137 + 21] ~= n5 then
					if v508[p137 - 11] == n6 or v508[p137 - 10] == n6 or v508[p137 - 9] == n6 or v508[p137 - 1] == n6 or v508[p137 + 1] == n6 or v508[p137 + 9] == n6 or v508[p137 + 10] == n6 or v508[p137 + 11] == n6 then
						return true
					end

					local v514 = p137 - 11
					local v515 = v508[v514]

					while v515 == 0 do
						v514 -= 11
						v515 = v508[v514]
					end

					if v515 ~= n7 then
						if v515 ~= n9 then
							local v516 = p137 - 9
							local v517 = v508[v516]

							while v517 == 0 do
								v516 -= 9
								v517 = v508[v516]
							end

							if v517 == n7 or v517 == n9 then
								return true
							end

							local v518 = p137 + 9
							local v519 = v508[v518]

							while v519 == 0 do
								v518 += 9
								v519 = v508[v518]
							end

							if v519 == n7 or v519 == n9 then
								return true
							end

							local v520 = p137 + 11
							local v521 = v508[v520]

							while v521 == 0 do
								v520 += 11
								v521 = v508[v520]
							end

							if v521 == n7 or v521 == n9 then
								return true
							end

							local v522 = p137 - 10
							local v523 = v508[v522]

							while v523 == 0 do
								v522 -= 10
								v523 = v508[v522]
							end

							if v523 == n8 or v523 == n9 then
								return true
							end

							local v524 = p137 - 1
							local v525 = v508[v524]

							while v525 == 0 do
								v524 -= 1
								v525 = v508[v524]
							end

							if v525 == n8 or v525 == n9 then
								return true
							end

							local v526 = p137 + 1
							local v527 = v508[v526]

							while v527 == 0 do
								v526 += 1
								v527 = v508[v526]
							end

							if v527 == n8 or v527 == n9 then
								return true
							end

							local v528 = p137 + 10
							local v529 = v508[v528]

							while v529 == 0 do
								v528 += 10
								v529 = v508[v528]
							end

							if v529 == n8 or v529 == n9 then
								return true
							end

							return false
						end
					end

					return true
				end
			end

			return true
		end
		local function v530(p139)
			return v507(t37[p139], -p139)
		end
		local function v531(p140)
			return p140 % 128
		end
		local function v532(p141)
			return math.floor(p141 / 128) % 128
		end
		local function v533(p142)
			return math.floor(p142 / 16384) % 8
		end
		local function v534(p143)
			return math.floor(p143 / 131072) % 8
		end

		local t62 = {}
		local t63 = {}

		for i = 1, 64 do
			t62[i] = {}
			t63[i] = 0
		end

		local function v538(p144, p145)
			local v539 = t62[p144]
			local n10 = 0
			local v541 = side
			local v542 = v541 == 1 and -10 or 10
			local v543 = v541 == 1 and 21 or 91
			local v544 = v541 == 1 and 28 or 98
			local v545 = v541 == 1 and 81 or 31
			local v546 = v541 == 1 and 88 or 38
			local v547 = t36

			for i = 1, 64 do
				local v549 = t49[i]
				local v550 = v547[v549] * v541

				if v550 > 0 then
					if v550 == 1 then
						local v551 = v549 + v542

						if v547[v551] == 0 then
							if v543 <= v551 and v551 <= v544 then
								n10 += 1
								v539[n10] = v549 + v551 * 128 + 81920

								if not p145 then
									local v552 = n10 + 1

									v539[v552] = v549 + v551 * 128 + 32768

									local v553 = v552 + 1

									v539[v553] = v549 + v551 * 128 + 65536
									n10 = v553 + 1
									v539[n10] = v549 + v551 * 128 + 49152
								end
							elseif not p145 then
								n10 += 1
								v539[n10] = v549 + v551 * 128

								if v545 <= v549 and v549 <= v546 and v547[v551 + v542] == 0 then
									n10 += 1
									v539[n10] = v549 + (v551 + v542) * 128 + 393216
								end
							end
						end

						for i2 = v542 - 1, v542 + 1, 2 do
							local v555 = v549 + i2
							local v556 = v547[v555]

							if v556 ~= 13 then
								if v556 == 0 or not (v556 * v541 < 0) then
									if v555 == ep and ep ~= 0 then
										n10 += 1
										v539[n10] = v549 + v555 * 128 + 131072
									end
								elseif v543 <= v555 and v555 <= v544 then
									local v557 = n10 + 1

									v539[v557] = v549 + v555 * 128 + 81920

									local v558 = v557 + 1

									v539[v558] = v549 + v555 * 128 + 32768

									local v559 = v558 + 1

									v539[v559] = v549 + v555 * 128 + 65536
									n10 = v559 + 1
									v539[n10] = v549 + v555 * 128 + 49152
								else
									n10 += 1
									v539[n10] = v549 + v555 * 128
								end
							end
						end
					elseif v550 == 2 then
						local v560 = v549 - 21
						local v561 = v547[v560]

						if v561 ~= 0 then
							if v561 ~= 13 and v561 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v560 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v560 * 128
						end

						local v562 = v549 - 19
						local v563 = v547[v562]

						if v563 ~= 0 then
							if v563 ~= 13 and v563 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v562 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v562 * 128
						end

						local v564 = v549 - 12
						local v565 = v547[v564]

						if v565 ~= 0 then
							if v565 ~= 13 and v565 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v564 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v564 * 128
						end

						local v566 = v549 - 8
						local v567 = v547[v566]

						if v567 ~= 0 then
							if v567 ~= 13 and v567 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v566 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v566 * 128
						end

						local v568 = v549 + 8
						local v569 = v547[v568]

						if v569 ~= 0 then
							if v569 ~= 13 and v569 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v568 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v568 * 128
						end

						local v570 = v549 + 12
						local v571 = v547[v570]

						if v571 ~= 0 then
							if v571 ~= 13 and v571 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v570 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v570 * 128
						end

						local v572 = v549 + 19
						local v573 = v547[v572]

						if v573 ~= 0 then
							if v573 ~= 13 and v573 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v572 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v572 * 128
						end

						local v574 = v549 + 21
						local v575 = v547[v574]

						if v575 ~= 0 then
							if v575 ~= 13 and v575 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v574 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v574 * 128
						end
					elseif v550 == 6 then
						local v576 = v549 - 11
						local v577 = v547[v576]

						if v577 ~= 0 then
							if v577 ~= 13 and v577 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v576 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v576 * 128
						end

						local v578 = v549 - 10
						local v579 = v547[v578]

						if v579 ~= 0 then
							if v579 ~= 13 and v579 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v578 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v578 * 128
						end

						local v580 = v549 - 9
						local v581 = v547[v580]

						if v581 ~= 0 then
							if v581 ~= 13 and v581 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v580 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v580 * 128
						end

						local v582 = v549 - 1
						local v583 = v547[v582]

						if v583 ~= 0 then
							if v583 ~= 13 and v583 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v582 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v582 * 128
						end

						local v584 = v549 + 1
						local v585 = v547[v584]

						if v585 ~= 0 then
							if v585 ~= 13 and v585 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v584 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v584 * 128
						end

						local v586 = v549 + 9
						local v587 = v547[v586]

						if v587 ~= 0 then
							if v587 ~= 13 and v587 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v586 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v586 * 128
						end

						local v588 = v549 + 10
						local v589 = v547[v588]

						if v589 ~= 0 then
							if v589 ~= 13 and v589 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v588 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v588 * 128
						end

						local v590 = v549 + 11
						local v591 = v547[v590]

						if v591 ~= 0 then
							if v591 ~= 13 and v591 * v541 < 0 then
								n10 += 1
								v539[n10] = v549 + v590 * 128
							end
						elseif not p145 then
							n10 += 1
							v539[n10] = v549 + v590 * 128
						end

						if not p145 then
							if v541 == 1 then
								if not (bit32.band(castle, 1) == 0 or v547[96] ~= 0 or v547[97] ~= 0 or v507(95, -1)) then
									if not (v507(96, -1) or v507(97, -1)) then
										n10 += 1
										v539[n10] = 274655
									end
								end

								if not (bit32.band(castle, 2) == 0 or v547[94] ~= 0 or v547[93] ~= 0 or v547[92] ~= 0 or v507(95, -1) or v507(94, -1) or v507(93, -1)) then
									n10 += 1
									v539[n10] = 274143
								end
							else
								if not (bit32.band(castle, 4) == 0 or v547[26] ~= 0 or v547[27] ~= 0 or v507(25, 1) or v507(26, 1) or v507(27, 1)) then
									n10 += 1
									v539[n10] = 265625
								end

								if not (bit32.band(castle, 8) == 0 or v547[24] ~= 0 or v547[23] ~= 0 or v547[22] ~= 0 or v507(25, 1) or v507(24, 1) or v507(23, 1)) then
									n10 += 1
									v539[n10] = 265113
								end
							end
						end
					else
						local v592 = v550 == 3 and t34 or v550 == 4 and t35 or t33
						local v593 = v550 == 5 and 8 or 4

						for i2 = 1, v593 do
							local v595 = v592[i2]
							local v596 = v549 + v595
							local v597 = v547[v596]

							while v597 ~= 13 do
								if v597 ~= 0 then
									if v597 * v541 < 0 then
										n10 += 1
										v539[n10] = v549 + v596 * 128
									end

									break
								end

								if not p145 then
									n10 += 1
									v539[n10] = v549 + v596 * 128
								end

								v596 += v595
								v597 = v547[v596]
							end
						end
					end
				end
			end

			t63[p144] = n10

			return n10
		end

		local t64 = {}

		for i = 0, 119 do
			t64[i] = 15
		end

		t64[95] = 12
		t64[98] = 14
		t64[91] = 13
		t64[25] = 3
		t64[28] = 11
		t64[21] = 7

		local t65 = {}

		for _, v in ipairs(t33) do
			for i = 1, 7 do
				t65[v * i] = true
			end
		end

		local t66 = {}

		for i = 1, 256 do
			t66[i] = {}
		end

		local n11 = 0

		local function v607(p146)
			n11 += 1

			local v608 = t66[n11]
			local v609 = p146 % 128
			local v610 = math.floor(p146 / 128) % 128
			local v611 = math.floor(p146 / 16384) % 8
			local v612 = math.floor(p146 / 131072) % 8

			v608.castle = castle
			v608.ep = ep
			v608.h1 = h1
			v608.h2 = h2
			v608.halfmove = halfmove

			local v613 = eg
			local v614 = phase

			v608.mg = mg
			v608.eg = v613
			v608.phase = v614

			local v615 = t37[-1]
			local v616 = t38[1]
			local v617 = t38[-1]

			v608.kw = t37[1]
			v608.kb = v615
			v608.bw = v616
			v608.bb = v617

			local v618 = t36[v609]
			local v619 = t36[v610]

			v608.captured = v619

			if ep ~= 0 then
				h1 = bit32.bxor(h1, t45[ep % 10])
				h2 = bit32.bxor(h2, t46[ep % 10])
			end

			if v619 == 0 then
				halfmove += 1
			else
				v452(v610)
				halfmove = 0
			end

			v452(v609)

			if v612 == 1 then
				v608.epCaptured = v452(v610 + (side == 1 and 10 or -10))
				halfmove = 0
			else
				v608.epCaptured = nil
			end

			if v611 == 0 then
				v451(v618, v610)
			else
				v451(v611 * side, v610)
				halfmove = 0
			end

			if math.abs(v618) == 1 then
				halfmove = 0
			end

			if v612 == 2 then
				if v610 == 97 then
					v452(98)
					v451(4, 96)
				elseif v610 == 93 then
					v452(91)
					v451(4, 94)
				elseif v610 == 27 then
					v452(28)
					v451(-4, 26)
				elseif v610 == 23 then
					v452(21)
					v451(-4, 24)
				end
			end

			if castle ~= 0 then
				local v620 = bit32.band(castle, bit32.band(t64[v609], t64[v610]))

				if v620 ~= castle then
					h1 = bit32.bxor(h1, t43[castle], t43[v620])
					h2 = bit32.bxor(h2, t44[castle], t44[v620])
					castle = v620
				end
			end

			ep = 0

			if v612 == 3 then
				ep = (v609 + v610) / 2
			end

			if ep ~= 0 then
				h1 = bit32.bxor(h1, t45[ep % 10])
				h2 = bit32.bxor(h2, t46[ep % 10])
			end

			side = -side
			h1 = bit32.bxor(h1, v438)
			h2 = bit32.bxor(h2, v439)

			return v608
		end
		local function v621(p147)
			local v622 = t66[n11]

			n11 -= 1
			side = -side

			local v623 = p147 % 128
			local v624 = math.floor(p147 / 128) % 128
			local v625 = math.floor(p147 / 131072) % 8
			local v626 = t36[v624]

			if math.floor(p147 / 16384) % 8 ~= 0 then
				v626 = 1 * side
			end

			t36[v623] = v626
			t36[v624] = v622.captured

			if v625 == 1 and v622.epCaptured then
				t36[v624 + (side == 1 and 10 or -10)] = v622.epCaptured
			elseif v625 == 2 then
				if v624 == 97 then
					t36[96] = 0
					t36[98] = 4
				elseif v624 == 93 then
					t36[94] = 0
					t36[91] = 4
				elseif v624 == 27 then
					t36[26] = 0
					t36[28] = -4
				elseif v624 == 23 then
					t36[24] = 0
					t36[21] = -4
				end
			end

			castle = v622.castle
			ep = v622.ep
			h1 = v622.h1
			h2 = v622.h2
			halfmove = v622.halfmove

			local eg2 = v622.eg
			local phase2 = v622.phase

			mg = v622.mg
			eg = eg2
			phase = phase2

			local kb = v622.kb
			local bw = v622.bw
			local bb = v622.bb

			t37[1] = v622.kw
			t37[-1] = kb
			t38[1] = bw
			t38[-1] = bb
		end
		local function v632(p148, p149)
			if p148 == 0 then
				return 1
			end

			local v633 = v538(p149, false)
			local v634 = t62[p149]
			local n12 = 0

			for i = 1, v633 do
				local v637 = v634[i]

				v607(v637)

				if not v530(-side) then
					n12 += v632(p148 - 1, p149 + 1)
				end

				v621(v637)
			end

			return n12
		end

		local t67 = {}

		for i = 21, 98 do
			if t48[i] then
				local v640 = math.floor(i / 10) - 2

				t67[i] = string.char(97 + (i % 10 - 1)) .. tostring(8 - v640)
			end
		end

		local t68 = {
			[2] = "n",
			[3] = "b",
			[4] = "r",
			[5] = "q"
		}

		local function v642(p150)
			local v643 = t67[v531(p150)] .. t67[v532(p150)]
			local v644 = v533(p150)

			if v644 ~= 0 then
				v643 ..= t68[v644]
			end

			return v643
		end

		local v645

		do
			local t69 = {
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0
			}
			local t70 = {
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0
			}
			local t71 = {
				0,
				0,
				0,
				0,
				0,
				0,
				0,
				0
			}
			local t72 = {
				11,
				11,
				11,
				11,
				11,
				11,
				11,
				11
			}
			local t73 = {}
			local t74 = {}
			local t75 = {}
			local t76 = {}
			local t77 = {
				0,
				55,
				35,
				22,
				12,
				8,
				5
			}
			local t78 = {
				0,
				130,
				85,
				52,
				30,
				18,
				10
			}

			v645 = function()
				for i = 1, 8 do
					t69[i] = 0
					t70[i] = 0
					t71[i] = 0
					t72[i] = 11
				end

				local n13 = 0
				local n14 = 0
				local n15 = 0
				local n16 = 0
				local n17 = 0
				local n18 = 0
				local n19 = 0
				local n20 = 0
				local v665 = t36

				for i = 1, 64 do
					local v667 = t49[i]
					local v668 = v665[v667]

					if v668 ~= 0 then
						if v668 == 1 then
							local v669 = v667 % 10
							local v670 = math.floor(v667 / 10)

							n13 += 1
							t73[n13] = v670
							t75[n13] = v669
							t69[v669] += 1

							if t71[v669] < v670 then
								t71[v669] = v670
							end
						elseif v668 == -1 then
							local v671 = v667 % 10
							local v672 = math.floor(v667 / 10)

							n14 += 1
							t74[n14] = v672
							t76[n14] = v671
							t70[v671] += 1

							if v672 < t72[v671] then
								t72[v671] = v672
							end
						elseif v668 == 3 then
							n15 += 1
						elseif v668 == -3 then
							n16 += 1
						elseif v668 ~= 4 then
							if v668 == -4 then
								if n19 == 0 then
									n19 = v667
								else
									n20 = v667
								end
							end
						elseif n17 == 0 then
							n17 = v667
						else
							n18 = v667
						end
					end
				end

				local n21 = 0
				local n22 = 0

				for i = 1, n13 do
					local v676 = t75[i]
					local v677 = t73[i]

					if t69[v676] > 1 then
						n21 -= 6
						n22 -= 9
					end

					if (v676 == 1 or t69[v676 - 1] == 0) and (v676 == 8 or t69[v676 + 1] == 0) then
						n21 -= 14
						n22 -= 8
					end

					local v678 = t72[v676] >= v677

					if v678 and v676 > 1 and t72[v676 - 1] < v677 then
						v678 = false
					end

					if v678 and v676 < 8 and t72[v676 + 1] < v677 then
						v678 = false
					end

					if v678 then
						local v679 = v677 - 2

						if v679 >= 1 and v679 <= 6 then
							n21 += t77[v679 + 1]
							n22 += t78[v679 + 1]
						end
					end
				end

				for i = 1, n14 do
					local v681 = t76[i]
					local v682 = t74[i]

					if t70[v681] > 1 then
						n21 += 6
						n22 += 9
					end

					if (v681 == 1 or t70[v681 - 1] == 0) and (v681 == 8 or t70[v681 + 1] == 0) then
						n21 += 14
						n22 += 8
					end

					local v683 = t71[v681] <= v682

					if v683 and v681 > 1 and v682 < t71[v681 - 1] then
						v683 = false
					end

					if v683 and v681 < 8 and v682 < t71[v681 + 1] then
						v683 = false
					end

					if v683 then
						local v684 = 9 - v682

						if v684 >= 1 and v684 <= 6 then
							n21 -= t77[v684 + 1]
							n22 -= t78[v684 + 1]
						end
					end
				end

				if n15 >= 2 then
					n21 += 25
					n22 += 45
				end

				if n16 >= 2 then
					n21 -= 25
					n22 -= 45
				end

				if n17 ~= 0 then
					local v685 = n17 % 10

					if t69[v685] == 0 then
						n21 += t70[v685] == 0 and 22 or 12
						n22 += t70[v685] == 0 and 12 or 6
					end
				end

				if n18 ~= 0 then
					local v686 = n18 % 10

					if t69[v686] == 0 then
						n21 += t70[v686] == 0 and 22 or 12

						local v687 = t70[v686] == 0 and 12

						n22 += v687 or 6
					end
				end

				if n19 ~= 0 then
					local v688 = n19 % 10

					if t70[v688] == 0 then
						n21 -= t69[v688] == 0 and 22 or 12
						n22 -= t69[v688] == 0 and 12 or 6
					end
				end

				if n20 ~= 0 then
					local v689 = n20 % 10

					if t70[v689] == 0 then
						n21 -= t69[v689] == 0 and 22 or 12
						n22 -= t69[v689] == 0 and 12 or 6
					end
				end

				local v690 = t37[1]
				local v691 = v690 % 10

				if math.floor(v690 / 10) >= 8 then
					local n23 = 0

					for i = -11, -9 do
						if t36[v690 + i] == 1 then
							n23 += 10
						elseif t36[v690 + i - 10] == 1 then
							n23 += 4
						end
					end

					n21 += n23
				end

				if t69[v691] == 0 then
					n21 -= 16
				end

				local v694 = t37[-1]
				local v695 = v694 % 10

				if math.floor(v694 / 10) <= 3 then
					local n24 = 0

					for i = 9, 11 do
						if t36[v694 + i] == -1 then
							n24 += 10
						elseif t36[v694 + i + 10] == -1 then
							n24 += 4
						end
					end

					n21 -= n24
				end

				if t70[v695] == 0 then
					n21 += 16
				end

				local v698 = phase > 24 and 24 or phase
				local v699 = math.floor(((mg + n21) * v698 + (eg + n22) * (24 - v698)) / 24)

				return (side == 1 and v699 or -v699) + 12
			end
		end

		local function v700()
			local v701 = phase > 24 and 24 or phase
			local v702 = math.floor((mg * v701 + eg * (24 - v701)) / 24)

			return (side == 1 and v702 or -v702) + 12
		end

		local v703 = table.create(65536, -1)
		local v704 = table.create(65536, -1)
		local v705 = table.create(65536, 0)

		local function v706()
			local v707 = h1 % 65536 + 1

			if v703[v707] == h1 and v704[v707] == h2 then
				return v705[v707]
			end

			local v708 = v645()
			local v709 = h2

			v703[v707] = h1
			v704[v707] = v709
			v705[v707] = v708

			return v708
		end

		local v710 = table.create(262144, 0)
		local v711 = table.create(262144, 0)
		local v712 = table.create(262144, 0)
		local v713 = table.create(262144, 0)
		local v714 = table.create(262144, 0)
		local v715 = table.create(262144, 0)
		local v716 = table.create(262144, 0)
		local n25 = 1
		local n26 = 1

		local function v719()
			n25 += 1
			n26 = n25
		end

		local t79, t80, t81, n27, t82, t83, n28, v727

		do
			local function v728(p151, p152, p153, p154, p155)
				local v729 = h1 % 262144 + 1

				if v710[v729] ~= 0 and v716[v729] == n25 and p151 < v712[v729] then
					if p152 ~= 1 and v710[v729] == h1 and v711[v729] == h2 then
						return
					end
				end

				if p153 >= 29500 then
					p153 += p155
				elseif p153 <= -29500 then
					p153 -= p155
				end

				v710[v729] = h1
				v711[v729] = h2
				v712[v729] = p151
				v713[v729] = p152
				v714[v729] = p153
				v715[v729] = p154
				v716[v729] = n25
			end
			local function v730()
				local v731 = h1 % 262144 + 1

				if v710[v731] == h1 then
					if v711[v731] == h2 then
						if n26 <= (v716[v731] or 0) then
							return v731
						end
					end
				end

				return nil
			end

			t79 = {}
			t80 = {}
			t81 = {}
			n27 = 0

			local n29 = 0
			local u733
			local t84 = {}
			local t85 = {}

			t82 = {}
			t83 = {}
			n28 = 0

			local function v736(p156)
				local v737 = math.min(p156, halfmove)
				local v738 = p156 - 2

				while true do
					if p156 - v737 <= v738 then
						if t84[v738] ~= h1 or t85[v738] ~= h2 then
							v738 -= 2

							continue
						end

						break
					end

					if p156 <= halfmove then
						for i = 1, n28 do
							if t82[i] == h1 and t83[i] == h2 then
								return true
							end
						end
					end

					return false
				end

				return true
			end

			local t86 = {}

			for i = 1, 64 do
				t86[i] = {}
			end

			local t87 = {}
			local n30 = 0
			local t88 = {}

			local function v745(p157, p158)
				if p158 == 1 then
					local v746 = p157 + 9

					if t36[v746] == 1 and t87[v746] ~= n30 then
						return v746, 100
					end

					local v747 = p157 + 11

					if t36[v747] == 1 and t87[v747] ~= n30 then
						return v747, 100
					end
				else
					local v748 = p157 - 9

					if t36[v748] == -1 and t87[v748] ~= n30 then
						return v748, 100
					end

					local v749 = p157 - 11

					if t36[v749] == -1 and t87[v749] ~= n30 then
						return v749, 100
					end
				end

				local v750 = t36
				local v751 = p158 == 1 and 2 or -2
				local v752 = p157 - 21

				if v750[v752] == v751 and t87[v752] ~= n30 then
					return v752, 320
				end

				local v753 = p157 - 19

				if v750[v753] == v751 and t87[v753] ~= n30 then
					return v753, 320
				end

				local v754 = p157 - 12

				if v750[v754] == v751 and t87[v754] ~= n30 then
					return v754, 320
				end

				local v755 = p157 - 8

				if v750[v755] == v751 and t87[v755] ~= n30 then
					return v755, 320
				end

				local v756 = p157 + 8

				if v750[v756] == v751 then
					if t87[v756] ~= n30 then
						return v756, 320
					end
				end

				local v757 = p157 + 12

				if v750[v757] == v751 and t87[v757] ~= n30 then
					return v757, 320
				end

				local v758 = p157 + 19

				if v750[v758] == v751 and t87[v758] ~= n30 then
					return v758, 320
				end

				local v759 = p157 + 21

				if v750[v759] == v751 and t87[v759] ~= n30 then
					return v759, 320
				end

				local v760 = p158 == 1 and 3 or -3

				for i = 1, 4 do
					local v762 = t34[i]
					local v763 = p157 + v762
					local v764 = t36[v763]

					while v764 == 0 or v764 ~= 13 and t87[v763] == n30 do
						v763 += v762
						v764 = t36[v763]
					end

					if v764 == v760 then
						return v763, 330
					end
				end

				local v765 = p158 == 1 and 4 or -4

				for i = 1, 4 do
					local v767 = t35[i]
					local v768 = p157 + v767
					local v769 = t36[v768]

					while v769 == 0 or v769 ~= 13 and t87[v768] == n30 do
						v768 += v767
						v769 = t36[v768]
					end

					if v769 == v765 then
						return v768, 500
					end
				end

				local v770 = p158 == 1 and 5 or -5

				for i = 1, 8 do
					local v772 = t33[i]
					local v773 = p157 + v772
					local v774 = t36[v773]

					while v774 == 0 or v774 ~= 13 and t87[v773] == n30 do
						v773 += v772
						v774 = t36[v773]
					end

					if v774 == v770 then
						return v773, 900
					end
				end

				local v775 = p158 == 1 and 6 or -6
				local v776 = p157 - 11

				if v750[v776] == v775 and t87[v776] ~= n30 then
					return v776, 20000
				end

				local v777 = p157 - 10

				if v750[v777] == v775 and t87[v777] ~= n30 then
					return v777, 20000
				end

				local v778 = p157 - 9

				if v750[v778] == v775 then
					if t87[v778] ~= n30 then
						return v778, 20000
					end
				end

				local v779 = p157 - 1

				if v750[v779] == v775 and t87[v779] ~= n30 then
					return v779, 20000
				end

				local v780 = p157 + 1

				if v750[v780] == v775 and t87[v780] ~= n30 then
					return v780, 20000
				end

				local v781 = p157 + 9

				if v750[v781] == v775 and t87[v781] ~= n30 then
					return v781, 20000
				end

				local v782 = p157 + 10

				if v750[v782] == v775 and t87[v782] ~= n30 then
					return v782, 20000
				end

				local v783 = p157 + 11

				if v750[v783] ~= v775 or t87[v783] == n30 then
					return 0, 0
				end

				return v783, 20000
			end
			local function v784(p159, p160, p161)
				n30 += 1

				local n31

				if p161 then
					n31 = 100
					t87[p160 + (side == 1 and 10 or -10)] = n30
				else
					local v786 = t36[p160]

					n31 = v786 ~= 0 and t47[math.abs(v786)] or 0
				end

				local v787 = t47[math.abs(t36[p159])]

				t87[p159] = n30

				local v788 = -side

				t88[0] = n31

				local n32 = 1
				local v790 = v787 - t88[n32 - 1]

				while true do
					t88[n32] = v790

					local v791 = -t88[n32 - 1]
					local v792 = t88[n32]

					if (v791 > v792 and v791 or v792) < 0 then
						break
					else
						local v793, v794 = v745(p160, v788)

						if v793 ~= 0 and not (n32 >= 30) then
							t87[v793] = n30
							v788 = -v788
							n32 += 1
							v790 = v794 - t88[n32 - 1]

							continue
						end
					end

					break
				end

				local v795 = n32 - 1

				while v795 > 0 do
					local v796 = -t88[v795 - 1]
					local v797 = t88[v795]

					t88[v795 - 1] = -(v796 > v797 and v796 or v797)
					v795 -= 1
				end

				return t88[0]
			end
			local function v798(p162, p163, p164, p165)
				local v799 = t62[p162]
				local v800 = t86[p162]
				local v801 = t79[p165]
				local v802 = t80[p165]

				for i = 1, p163 do
					local v804 = v799[i]

					if v804 == p164 then
						v800[i] = 1073741824
					else
						local v805 = math.floor(v804 / 128) % 128
						local v806 = t36[v805]
						local v807 = math.floor(v804 / 16384) % 8

						if v806 ~= 0 or math.floor(v804 / 131072) % 8 == 1 then
							local v808 = v804 % 128
							local v809 = v806 == 0
							local v810 = v809 and 100 or t47[math.abs(v806)]
							local v811 = t47[math.abs(t36[v808])]

							if v811 <= v810 then
								v800[i] = 1048576 + v810 * 32 - math.floor(v811 / 8) + v807 * 64
							else
								local v812 = v784(v808, v805, v809)

								if v812 >= 0 then
									v800[i] = 1048576 + v810 * 32 - math.floor(v811 / 8) + v807 * 64
								else
									v800[i] = 1024 + v812
								end
							end
						elseif v807 == 5 then
							v800[i] = 1076576
						elseif v807 ~= 0 then
							v800[i] = 600
						elseif v804 == v801 then
							v800[i] = 524288
						elseif v804 == v802 then
							v800[i] = 524287
						else
							v800[i] = t81[v804 % 16384] or 0
						end
					end
				end
			end
			local function v813(p166, p167, p168)
				local v814 = t62[p166]
				local v815 = t86[p166]
				local v816 = p168
				local v817 = v815[p168]

				for i = p168 + 1, p167 do
					if v817 < v815[i] then
						v816 = i
						v817 = v815[i]
					end
				end

				if v816 ~= p168 then
					local v819 = v814[p168]

					v814[p168] = v814[v816]
					v814[v816] = v819

					local v820 = v815[p168]

					v815[p168] = v815[v816]
					v815[v816] = v820
				end

				return v814[p168]
			end
			local function v821()
				n27 += 1

				if n29 > 0 and n29 <= n27 then
					error("ENGINE_NODE_LIMIT", 0)
				end

				if u733 and n27 % 16 == 0 then
					u733(n27)
				end
			end
			local function v822(p169, p170, p171, p172)
				v821()

				if p172 >= 60 then
					return v706(p169, p170)
				end

				local v823 = v507(t37[side], -side)
				local n33

				if v823 then
					n33 = -32000
				else
					n33 = v706(p169, p170)

					if p170 <= n33 then
						return n33
					end

					if p169 < n33 then
						p169 = n33
					end
				end

				t84[p172] = h1
				t85[p172] = h2

				local v825 = v538(p171, not v823)

				v798(p171, v825, 0, p172)

				local n34 = 0
				local v827 = n33

				for i = 1, v825 do
					local v829 = v813(p171, v825, i)
					local v830 = false

					if not v823 then
						local v831 = t86[p171][i]

						if v831 < 100000 then
							break
						end

						if v831 < 1068576 then
							local v832 = t36[math.floor(v829 / 128) % 128]

							if n33 + (v832 ~= 0 and t47[math.abs(v832)] or 100) + 180 <= p169 then
								v830 = true
							end
						end
					end

					if not v830 then
						local v833 = v829 % 128
						local v834 = not v823 and t36[v833] ~= 6 * side and math.floor(v829 / 131072) % 8 ~= 1 and not t65[v833 - t37[side]]

						v607(v829)

						if not v834 and v507(t37[-side], side) then
							v621(v829)

							continue
						end

						n34 += 1

						local v835 = -v822(-p170, -p169, p171 + 1, p172 + 1)

						v621(v829)

						if not (v827 < v835) then
							continue
						end

						v827 = v835

						if not (p169 < v835) then
							continue
						end

						p169 = v835

						if p170 <= p169 then
							return v827
						end
					end
				end

				if v823 and n34 == 0 then
					return -30000 + p172
				end

				return v827
			end
			local function v836(p173, p174, p175, p176, p177, p178, p179)
				if p173 <= 0 then
					return v822(p174, p175, p177, p176)
				end

				v821()

				if p176 >= 60 then
					return v706(p174, p175)
				end

				if p176 > 0 then
					if halfmove >= 100 or v736(p176) then
						return 0
					end

					local v837 = 30000 - p176

					if v837 < p175 then
						p175 = v837

						if p175 <= p174 then
							return p174
						end
					end

					local v838 = -30000 + p176

					if p174 < v838 then
						p174 = v838

						if p175 <= p174 then
							return p175
						end
					end
				end

				t84[p176] = h1
				t85[p176] = h2

				local v839 = v507(t37[side], -side)

				if v839 then
					p173 += 1
				end

				local v840 = v730()
				local n35 = 0

				if v840 then
					n35 = v715[v840] or 0

					if not p179 and p173 <= v712[v840] then
						local v842 = v714[v840]

						if v842 >= 29500 then
							v842 -= p176
						elseif v842 <= -29500 then
							v842 += p176
						end

						local v843 = v713[v840]

						if v843 == 1 then
							return v842
						end

						if v843 == 2 and p175 <= v842 then
							return v842
						end

						if v843 == 3 and v842 <= p174 then
							return v842
						end
					end
				end

				local v844

				if not v839 and not p179 then
					v844 = v706(p174, p175)

					if p173 <= 4 and p175 <= v844 - 85 * p173 and math.abs(p175) < 29500 then
						return v844
					end

					if p178 and p173 >= 3 and p175 <= v844 and t38[side] > 0 then
						local v845 = ep

						if ep ~= 0 then
							h1 = bit32.bxor(h1, t45[ep % 10])
							h2 = bit32.bxor(h2, t46[ep % 10])
							ep = 0
						end

						side = -side
						h1 = bit32.bxor(h1, v438)
						h2 = bit32.bxor(h2, v439)

						local v846 = -v836(p173 - 1 - (p173 >= 7 and 3 or 2), -p175, -p175 + 1, p176 + 1, p177, false, false)

						side = -side
						h1 = bit32.bxor(h1, v438)
						h2 = bit32.bxor(h2, v439)

						if v845 ~= 0 then
							ep = v845
							h1 = bit32.bxor(h1, t45[ep % 10])
							h2 = bit32.bxor(h2, t46[ep % 10])
						end

						if p175 <= v846 and math.abs(v846) < 29500 then
							return v846
						end
					end
				end

				local v847 = v538(p177, false)

				v798(p177, v847, n35, p176)

				local n36 = 0
				local n37 = -32000
				local n38 = 0
				local v851 = p174
				local v852 = false

				if p173 <= 3 and not v839 and not p179 then
					v852 = (v844 or v706(p174, p175)) + 95 * p173 <= p174
				end

				local n39 = 0

				for i = 1, v847 do
					local v855 = v813(p177, v847, i)
					local v856 = t86[p177][i] < 100000
					local v857 = v855 % 128
					local v858 = not v839 and t36[v857] ~= 6 * side and math.floor(v855 / 131072) % 8 ~= 1 and not t65[v857 - t37[side]]

					v607(v855)

					if not v858 and v507(t37[-side], side) then
						v621(v855)

						continue
					end

					n36 += 1

					local v859

					if v852 and v856 and n39 > 0 then
						v859 = v507(t37[side], -side)

						if not v859 then
							v621(v855)

							continue
						end
					end

					n39 += 1

					local v860

					if n39 == 1 then
						v860 = -v836(p173 - 1, -p175, -p174, p176 + 1, p177 + 1, true, p179)
					else
						local n40 = 0

						if v856 and p173 >= 3 and n39 > 3 and not v839 and v859 == nil then
							v859 = v507(t37[side], -side)
						end

						if v856 and p173 >= 3 and n39 > 3 and not v839 and not v859 then
							n40 = 1

							if n39 > 12 then
								n40 = 2
							end

							if p173 >= 9 then
								n40 += 1
							end

							if p173 <= n40 then
								n40 = p173 - 1
							end
						end

						v860 = -v836(p173 - 1 - n40, -p174 - 1, -p174, p176 + 1, p177 + 1, true, false)

						if p174 < v860 and n40 > 0 then
							v860 = -v836(p173 - 1, -p174 - 1, -p174, p176 + 1, p177 + 1, true, false)
						end

						if p174 < v860 and v860 < p175 then
							v860 = -v836(p173 - 1, -p175, -p174, p176 + 1, p177 + 1, true, p179)
						end
					end

					v621(v855)

					if not (n37 < v860) then
						continue
					end

					n37 = v860
					n38 = v855

					if not (p174 < v860) then
						continue
					end

					p174 = v860

					if not (p175 <= p174) then
						continue
					end

					if v856 then
						if t79[p176] ~= v855 then
							t80[p176] = t79[p176]
							t79[p176] = v855
						end

						local v862 = v855 % 16384
						local v863 = (t81[v862] or 0) + p173 * p173

						if v863 > 500000 then
							v863 = math.floor(v863 / 2)
						end

						t81[v862] = v863
					end

					v728(p173, 2, n37, v855, p176)

					return n37
				end

				if n36 == 0 then
					return v839 and -30000 + p176 or 0
				end

				if v851 < n37 then
					v728(p173, 1, n37, n38, p176)
				else
					v728(p173, 3, n37, n38, p176)
				end

				return n37
			end

			local t89 = {}
			local t90 = {}
			local n41 = 0

			local function v867()
				local v868 = v538(1, false)

				n41 = 0

				for i = 1, v868 do
					local v870 = t62[1][i]

					v607(v870)

					if not v507(t37[-side], side) then
						n41 += 1
						t89[n41] = v870
						t90[n41] = -32000
					end

					v621(v870)
				end

				return n41
			end
			local function v871(p180, p181, p182)
				local n42 = -32000
				local n43 = 0

				for i = 1, n41 do
					local v875 = t89[i]

					v607(v875)

					local v876

					if i == 1 then
						v876 = -v836(p180 - 1, -p182, -p181, 1, 2, true, true)
					else
						v876 = -v836(p180 - 1, -p181 - 1, -p181, 1, 2, true, false)

						if p181 < v876 and v876 < p182 then
							v876 = -v836(p180 - 1, -p182, -p181, 1, 2, true, true)
						end
					end

					v621(v875)
					t90[i] = v876

					if n42 < v876 then
						n42 = v876
						n43 = i
					end

					if p181 < v876 then
						p181 = v876
					end

					if p182 <= p181 then
						break
					end
				end

				if n43 > 1 then
					local v877 = t89[n43]
					local v878 = t90[n43]

					table.remove(t89, n43)
					table.remove(t90, n43)
					table.insert(t89, 1, v877)
					table.insert(t90, 1, v878)
				end

				return n42
			end

			local t91 = {}

			local function v880()
				for i = 21, 98 do
					t91[i] = t36[i]
				end

				t91.side = side
				t91.castle = castle
				t91.ep = ep
				t91.h1 = h1
				t91.h2 = h2
				t91.mg = mg
				t91.eg = eg
				t91.phase = phase
				t91.halfmove = halfmove
				t91.kw = t37[1]
				t91.kb = t37[-1]
				t91.bw = t38[1]
				t91.bb = t38[-1]
			end
			local function v882()
				for i = 21, 98 do
					t36[i] = t91[i]
				end

				side = t91.side
				castle = t91.castle
				ep = t91.ep
				h1 = t91.h1
				h2 = t91.h2
				mg = t91.mg
				eg = t91.eg
				phase = t91.phase
				halfmove = t91.halfmove
				t37[1] = t91.kw
				t37[-1] = t91.kb
				t38[1] = t91.bw
				t38[-1] = t91.bb
				n11 = 0
			end

			v727 = function(p183, p184, p185, p186)
				n25 += 1
				n27 = 0
				n29 = p184 or 0
				u733 = p185
				n11 = 0
				v880()
				t84[0] = h1
				t85[0] = h2

				for k in pairs(t81) do
					t81[k] = math.floor(t81[k] / 8)
				end

				for i = 0, 63 do
					t79[i] = nil
					t80[i] = nil
				end

				local t92 = {}

				if v867() == 0 then
					u733 = nil

					return t92
				end

				local v887

				for i = 1, p183 do
					local n44 = -32000
					local n45 = 32000
					local v891 = v887 ~= nil and i >= 4 and math.abs(v887) < 29500

					if v891 then
						n44 = v887 - 45
						n45 = v887 + 45
					end

					local ok, result = pcall(v871, i, n44, n45)

					if ok and v891 and (result <= n44 or n45 <= result) then
						ok, result = pcall(v871, i, -32000, 32000)
					end

					if not ok then
						v882()

						if result == "ENGINE_NODE_LIMIT" then
							break
						end

						u733 = nil

						if #t92 > 0 then
							return t92
						end

						error(result, 0)
					end

					v887 = result

					local t93 = {
						move1 = t89[1],
						score1 = t90[1]
					}
					local score2 = -32000
					local score3 = -32000
					local n46 = 0
					local n47 = 0

					for i2 = 2, n41 do
						local v900 = t90[i2]

						if score2 < v900 then
							score3 = score2
							n47 = n46
							score2 = v900
							n46 = i2
						elseif score3 < v900 then
							score3 = v900
							n47 = i2
						end
					end

					if n46 > 0 then
						t93.move2 = t89[n46]
						t93.score2 = score2
					end

					if n47 > 0 then
						t93.move3 = t89[n47]
						t93.score3 = score3
					end

					t92[i] = t93

					if 30000 - i - 8 <= math.abs(result) or n29 > 0 and n29 <= n27 then
						break
					end

					if not p186 then
						continue
					end

					local ok2, result2 = pcall(p186, i, t93)

					if ok2 and result2 then
						break
					end
				end

				u733 = nil

				return t92
			end
		end

		local function v903(p187, p188, p189)
			n28 = p189 or 0

			for i = 1, n28 do
				t82[i] = p187[i]
				t83[i] = p188[i]
			end
		end
		local function v905(p190, p191)
			local v906 = h1 % 262144 + 1

			if p191 and v710[v906] ~= 0 then
				if n26 <= (v716[v906] or 0) then
					return
				end
			end

			v710[v906] = h1
			v711[v906] = h2
			v712[v906] = -1000
			v713[v906] = 3
			v714[v906] = 0
			v715[v906] = p190
			v716[v906] = n25
		end

		local t94 = {
			loadFEN = v494,
			perft = v632,
			genMoves = v538,
			moveLists = t62,
			makeMove = v607,
			unmakeMove = v621,
			inCheck = v530,
			attacked = v507,
			moveToUci = v642,
			moveFrom = v531,
			moveTo = v532,
			movePromo = v533,
			moveFlag = v534,
			board = t36,
			evaluate = v706,
			materialEval = v700,
			search = v727,
			clearTT = v719,
			primeTT = v905,
			setRootHistory = v903,
			nodesUsed = function()
				return n27
			end,
			hashKeys = function()
				return h1, h2
			end,
			state = function()
				return side, castle, ep, h1, h2, mg, eg, phase, halfmove
			end
		}
		local u908, v909, v910, v911, v912, v913, v914, v915, v916, v917
		local v918, v919, v920

		do
			local t95 = {
				"P",
				"N",
				"B",
				"R",
				"Q",
				"K",
				[-6] = "k",
				[-5] = "q",
				[-4] = "r",
				[-3] = "b",
				[-2] = "n",
				[-1] = "p"
			}
			local t96 = {
				P = 1,
				N = 2,
				B = 3,
				R = 4,
				Q = 5,
				K = 6,
				p = -1,
				n = -2,
				b = -3,
				r = -4,
				q = -5,
				k = -6
			}
			local t97 = {
				Q = 5,
				R = 4,
				B = 3,
				N = 2,
				q = 5,
				r = 4,
				b = 3,
				n = 2
			}
			local t98 = {
				[2] = "N",
				[3] = "B",
				[4] = "R",
				[5] = "Q"
			}
			local t99 = {}

			for i = 21, 98 do
				if t48[i] then
					t99[t67[i]] = i
				end
			end

			u908 = nil

			local function v927(p192)
				if p192 >= "a" and p192 <= "z" then
					return string.char(p192:byte() - 32)
				end

				if p192 >= "A" and p192 <= "Z" then
					return string.char(p192:byte() + 32)
				end

				return p192
			end
			local function v928(p193)
				v490()
				n11 = 0

				local board = p193.board
				local player = p193.player

				for i = 21, 98 do
					if t48[i] then
						local v932 = board:sub(i + 1, i + 1)

						if v932 ~= "." and v932 ~= " " and v932 ~= "\n" and v932 ~= "" then
							local v933, v934

							if player then
								v933 = i
								v934 = t96[v932]
							else
								v933 = 119 - i
								v934 = t96[v927(v932)]
							end

							if v934 then
								v451(v934, v933)
							end
						end
					end
				end

				side = player and 1 or -1

				local wc = p193.wc
				local bc = p193.bc

				castle = 0

				if player then
					if wc and wc[1] then
						castle += 2
					end

					if wc and wc[2] then
						castle += 1
					end

					if bc then
						if bc[1] then
							castle += 8
						end
					end

					if bc and bc[2] then
						castle += 4
					end
				else
					if wc and wc[1] then
						castle += 4
					end

					if wc and wc[2] then
						castle += 8
					end

					if bc and bc[1] then
						castle += 1
					end

					if bc and bc[2] then
						castle += 2
					end
				end

				if t37[1] == 0 or t37[-1] == 0 then
					castle = 0
				else
					if bit32.band(castle, 1) ~= 0 and (t37[1] ~= 95 or t36[98] ~= 4) then
						castle -= 1
					end

					if bit32.band(castle, 2) ~= 0 and (t37[1] ~= 95 or t36[91] ~= 4) then
						castle -= 2
					end

					if bit32.band(castle, 4) ~= 0 and (t37[-1] ~= 25 or t36[28] ~= -4) then
						castle -= 4
					end

					if bit32.band(castle, 8) ~= 0 and (t37[-1] ~= 25 or t36[21] ~= -4) then
						castle -= 8
					end
				end

				ep = 0

				local v937 = tonumber(p193.ep) or 0

				if v937 ~= 0 then
					ep = player and v937 or 119 - v937

					if not t48[ep] then
						ep = 0
					end
				end

				halfmove = tonumber(p193.halfmove) or 0

				if side == -1 then
					h1 = bit32.bxor(h1, v438)
					h2 = bit32.bxor(h2, v439)
				end

				h1 = bit32.bxor(h1, t43[castle])
				h2 = bit32.bxor(h2, t44[castle])

				if ep ~= 0 then
					h1 = bit32.bxor(h1, t45[ep % 10])
					h2 = bit32.bxor(h2, t46[ep % 10])
				end
			end

			local t100 = {}

			local function v939(p194)
				for i = 1, 120 do
					t100[i] = " "
				end

				for i = 0, 10 do
					t100[i * 10 + 10] = "\n"
				end

				for i = 21, 98 do
					if t48[i] then
						local v943 = t36[p194 and i or 119 - i]

						if v943 == 0 then
							t100[i + 1] = "."
						else
							local v944 = t95[v943]

							t100[i + 1] = p194 and v944 or v927(v944)
						end
					end
				end

				return table.concat(t100)
			end

			local genMoves
			local move

			v909 = function(p195, p196)
				local v947 = bit32.band(castle, 2) ~= 0
				local v948 = bit32.band(castle, 1) ~= 0
				local v949 = bit32.band(castle, 8) ~= 0
				local v950 = bit32.band(castle, 4) ~= 0
				local t101, t102

				if p195 then
					t101 = {
						v947,
						v948
					}
					t102 = {
						v949,
						v950
					}
				else
					t101 = {
						v950,
						v949
					}
					t102 = {
						v948,
						v947
					}
				end

				local n48 = 0

				if ep ~= 0 then
					n48 = p195 and ep or 119 - ep
				end

				local v954 = phase > 24 and 24 or phase

				return {
					board = v939(p195),
					player = p195,
					score = v645(),
					wc = t101,
					bc = t102,
					ep = n48,
					kp = 0,
					halfmove = halfmove,
					gamePhase = v954,
					lastMove = p196,
					genMoves = genMoves,
					move = move
				}
			end

			local function v955(p197, p198)
				if p197 then
					if p197 ~= 0 then
						local v956 = p197 % 128
						local v957 = math.floor(p197 / 128) % 128
						local v958 = math.floor(p197 / 16384) % 8
						local v959 = p198 and v956 or 119 - v956
						local v960 = p198 and v957 or 119 - v957

						if v958 == 0 then
							return {
								v959,
								v960
							}
						end

						return {
							v959,
							v960,
							"promotion",
							t98[v958] or "Q"
						}
					end
				end

				return nil
			end
			local function v961(p199, p200)
				if type(p199) ~= "table" then
					return nil
				end

				local v962 = p199[1]
				local v963 = p199[2]

				if type(v962) ~= "number" or type(v963) ~= "number" then
					return nil
				end

				local v964 = p200 and v962 or 119 - v962
				local v965 = p200 and v963

				v965 = v965 or 119 - v963

				local v966 = t97[tostring(p199[4] or "")] or 0
				local v967 = v538(1, false)
				local v968 = t62[1]
				local v969

				for i = 1, v967 do
					local v971 = v968[i]

					if v971 % 128 ~= v964 or math.floor(v971 / 128) % 128 ~= v965 then
						continue
					end

					local v972 = math.floor(v971 / 16384) % 8

					if v972 == v966 then
						return v971
					end

					if v972 == 5 and v966 == 0 then
						v969 = v971
					elseif v969 == nil then
						v969 = v971
					end
				end

				return v969
			end

			genMoves = function(p201)
				v928(p201)

				local v973 = v538(1, false)
				local v974 = t62[1]
				local t103 = {}
				local player = p201.player

				for i = 1, v973 do
					t103[i] = v955(v974[i], player)
				end

				return t103
			end
			move = function(p202, p203)
				v928(p202)

				local v978 = v961(p203, p202.player)

				if not v978 then
					return nil
				end

				v607(v978)

				return (v909(not p202.player, {
					p203[1],
					p203[2]
				}))
			end
			v910 = function(p204, p205, p206, p207, p208, p209, p210)
				if type(p204) ~= "string" then
					return nil
				end

				local t104 = {
					board = p204,
					player = p205 and true or false
				}
				local v981 = p207 and p207[1] and true or false
				local v982 = p207 and p207[2] and true

				v982 = v982 or false

				local wc = {
					v981,
					v982
				}

				t104.wc = wc
				t104.bc = {
					p208 and p208[1] and true or false,
					p208 and p208[2] and true or false
				}
				t104.ep = tonumber(p209) or 0
				t104.kp = tonumber(p210) or 0
				t104.genMoves = genMoves
				t104.move = move
				v928(t104)
				t104.score = v645()
				t104.gamePhase = phase > 24 and 24 or phase
				t104.halfmove = 0

				return t104
			end
			v911 = function(p211)
				if type(p211) == "string" then
					return (p211:reverse():gsub("%a", v927))
				end

				return nil
			end
			v912 = function(p212, p213)
				local v983 = t99[tostring(p212)]

				if v983 then
					return p213 and v983 or 119 - v983
				end

				return nil
			end
			v913 = function(p214, p215)
				return t67[p215 and p214 or 119 - p214]
			end
			v914 = function(p216)
				if type(p216) == "number" and t48[p216] then
					return {
						9 - p216 % 10,
						10 - math.floor(p216 / 10)
					}
				end

				return nil
			end
			v915 = function(p217, p218, p219)
				if type(p217) ~= "table" or type(p218) ~= "string" then
					return nil
				end

				local v984 = p217[1]
				local v985 = p217[2]
				local v986 = p218:sub(v984 + 1, v984 + 1)

				if v986 == "." or v986 == " " or v986 == "" then
					v986 = "P"
				end

				local v987 = v913(v984, p219)
				local v988 = v913(v985, p219)

				if v987 and v988 then
					return v986:upper() .. "-" .. v987 .. "-" .. v988
				end

				return nil
			end
			v916 = function(p220, p221)
				if type(p220) ~= "table" or type(p221) ~= "table" then
					return 0
				end

				v928(p220)

				local player = p220.player
				local v990 = player and p221[1] or 119 - p221[1]
				local v991 = player and p221[2] or 119 - p221[2]

				if t48[v990] then
					if t48[v991] then
						local v992 = t36[v991]

						if v992 ~= 0 and math.abs(v992) == 6 then
							return 30000
						end

						local v993 = t36[v990]

						if v993 == 0 then
							return 0
						end

						local v994 = v992 ~= 0 and t47[math.abs(v992)] or 0
						local v995 = phase > 24 and 24 or phase
						local v996 = (v449(v993, v990) * v995 + v450(v993, v990) * (24 - v995)) / 24
						local v997 = (v449(v993, v991) * v995 + v450(v993, v991) * (24 - v995)) / 24 - v996

						if v993 < 0 then
							v997 = -v997
						end

						return math.floor(v994 + v997)
					end
				end

				return 0
			end
			v917 = function(p222, p223, p224, p225)
				if type(p222) == "table" then
					if type(p222.board) == "string" then
						local n49 = 0
						local _history = type(p225) == "table" and p225._history or nil
						local v1000 = type(p225) == "table" and tonumber(p225._halfmove) or nil

						if type(_history) == "table" and v1000 and v1000 > 0 then
							local _historyRoot = p225._historyRoot
							local v1002 = #_history
							local v1003 = v1002 + (type(_historyRoot) == "table" and 1 or 0)

							for i = math.max(1, v1003 - v1000 + 1), v1003 do
								local v1005 = _history[i] or _historyRoot

								if type(v1005) == "table" and type(v1005.board) == "string" then
									v928(v1005)
									n49 += 1
									t82[n49] = h1
									t83[n49] = h2
								end
							end
						end

						v928(p222)
						n28 = n49

						if n49 > 0 then
							halfmove = v1000
						end

						local v1006 = tonumber(p224) or 6
						local v1007 = p225 and tonumber(p225.lategameBonusDepth) or nil

						if v1007 and v1007 > 0 then
							local v1008 = 1 - (phase > 24 and 24 or phase) / 24

							v1006 += math.ceil(v1008 * v1008 * v1007)
						end

						if v1006 < 1 then
							v1006 = 1
						end

						if v1006 > 40 then
							v1006 = 40
						end

						local v1009 = v727
						local v1010 = v1006
						local v1011 = tonumber(p223) or 0
						local v1012 = v1009(v1010, v1011, u908, type(p225) == "table" and p225.onDepth or nil)
						local player = p222.player
						local t105 = {}

						for i = 1, #v1012 do
							local v1016 = v1012[i]
							local t106 = {
								score1 = v1016.score1,
								move1 = v955(v1016.move1, player)
							}

							if v1016.move2 then
								t106.move2 = v955(v1016.move2, player)
								t106.score2 = v1016.score2
							end

							if v1016.move3 then
								t106.move3 = v955(v1016.move3, player)
								t106.score3 = v1016.score3
							end

							t105[i] = t106
						end

						return t105
					end
				end

				return {}
			end
			v918 = function(p226)
				if type(p226) ~= "table" then
					return nil
				end

				local v1018 = p226[#p226]

				if type(v1018) == "table" and type(v1018.move1) == "table" then
					return v1018.move1, v1018.score1
				end

				return nil
			end
			v919 = function(p227)
				if type(p227) ~= "string" then
					return 0
				end

				v928({
					board = p227,
					player = true,
					wc = {
						false,
						false
					},
					bc = {
						false,
						false
					},
					ep = 0
				})

				return v645()
			end
			v920 = function(p228, p229, p230)
				if type(p228) ~= "table" or type(p229) ~= "table" then
					return false
				end

				v928(p228)

				local v1019 = v961(p229, p228.player)

				if not v1019 then
					return false
				end

				v905(v1019, p230)

				return true
			end
		end

		return {
			initial = [[         
         
 rnbqkbnr
 pppppppp
 ........
 ........
 ........
 ........
 PPPPPPPP
 RNBQKBNR
         
          ]],
			MATE_VALUE = 30000,
			setFrameKeepingFunction = function(p231)
				local v1020 = type(p231) == "function" and p231

				u908 = v1020 or nil

				return true
			end,
			createPosition = v910,
			createRotatedBoard = v911,
			notationToLocationNumber = v912,
			locationNumberToNotation = v913,
			getPosition = v914,
			createMovePrintable = v915,
			evaluateMove = v916,
			search = v917,
			chooseMove = v918,
			scoreBoard = v919,
			clearCache = v719,
			primeRoot = function(p232, p233)
				return v920(p232, p233, false)
			end,
			primeHint = function(p234, p235)
				return v920(p234, p235, true)
			end,
			loadFEN = v494,
			positionFromFEN = function(p236)
				if v494(p236) then
					return v909(side == 1, nil)
				end

				return nil
			end
		}
	end

	local v1021 = v412()

	t1.Chess = {}
	t1.Chess.position = function(p237)
		local Engine = t1.G.mod("Engine")

		if not Engine or type(p237) ~= "table" or p237.state == nil then
			return nil
		end

		local v1023 = Engine.deserialize(p237.state)

		return type(v1023) == "table" and v1023 or nil
	end
	t1.Chess.live = function(p238)
		if type(p238) == "table" and p238.you ~= nil then
			if p238.you ~= 0 then
				if p238.over == nil then
					if t1.G.session() == p238.session then
						return p238
					end

					return nil
				end
			end
		end

		return nil
	end
	t1.Chess.idle = function()
		local v1024 = t1.G.app()
		local Match = t1.Match and t1.Match.busy()

		Match = Match or nil

		if not v1024 or not (v1024.searching or v1024.joining) then
			if Match ~= "queue" and Match ~= "joining" and Match ~= "awaiting" then
				return "[WAITING] Awaiting Match"
			end
		end

		t1._wakeIn("status", 2)

		return "[WAITING] Awaiting Opponent"
	end
	t1.Chess.oppSeat = function(p239)
		local black = p239.you == 1 and p239.black

		return black or p239.white
	end
	t1.Chess.vsBot = function(p240)
		return type(p240) == "table" and p240.kind == "bot"
	end
	t1.Chess.kind = function(p241)
		if t1.Chess.vsBot(p241) then
			return "Bot Games"
		end

		local session = type(p241) == "table" and p241.session or nil

		if type(session) == "table" and session.tour then
			return "Tournament Games"
		end

		local Tour = t1.Tour and t1.Tour.current() or nil

		if type(Tour) == "table" and Tour.phase == "event" and Tour.entrant and not Tour.out then
			return "Tournament Games"
		end

		return "Online Games"
	end
	t1.Chess.clock = function(p242, p243)
		local session = type(p242) == "table" and p242.session

		if type(session) ~= "table" or not session.clocks then
			return 3600
		end

		local v1030 = t1.G.app()
		local ok, result = pcall(function()
			return v1030.serverNow()
		end)

		if not ok or type(result) ~= "number" then
			result = workspace:GetServerTimeNow()
		end

		local ok2, result2 = pcall(function()
			return session:clockFor(p243, result)
		end)
		local v1035 = ok2 and type(result2) == "number" and math.max(0, result2 / 1000) or 3600

		return v1035
	end
	t1.Chess.key = function(p244)
		local v1036 = tonumber(p244.summons) or 0

		return tostring(p244.id) .. ":" .. tostring(p244.ply) .. (v1036 > 0 and "+" .. v1036 or "")
	end
	t1.Chess.moveNo = function(p245)
		return math.floor((tonumber(p245.ply) or 0) / 2) + 1
	end
	t1.Chess.opponent = function(p246)
		local v1037 = t1.Chess.oppSeat(p246)
		local v1038 = type(v1037) == "table"

		if v1038 then
			v1038 = tostring(v1037.name or "Opponent")
		end

		return v1038 or "Opponent"
	end
	t1.Brain = {
		busy = false,
		rank = 0,
		owner = nil,
		waiters = {},
		idle = nil,
		idleAt = -1e9,
		learned = {},
		freed = Instance.new("BindableEvent")
	}
	t1.Brain.RANK = {
		move = 3,
		show = 2,
		ponder = 1
	}
	t1.Brain.LOSS = {
		["Smooth FPS"] = 0.1,
		Balanced = 0.3,
		["Max Power"] = 1
	}
	t1.Brain.CEIL = {
		["Max Power"] = 0.025
	}
	t1.Brain.FULL = 0.006
	t1.Brain.CUT = "ROCHESS_SEARCH_DEADLINE"
	t1.Brain.sampleIdle = function()
		local Brain = t1.Brain

		if os.clock() - Brain.idleAt < 10 then
			return
		end

		local n50 = 0

		task.wait()

		for i = 1, 4 do
			n50 += task.wait()
		end

		local v1042 = math.clamp(n50 / 4, 0.0027777777777777779, 0.05)

		Brain.idle = Brain.idle and Brain.idle * 0.5 + v1042 * 0.5 or v1042
		Brain.idleAt = os.clock()
	end
	t1.Brain.budget = function(p247)
		local Brain = t1.Brain
		local idle = Brain.idle or 0.016666666666666666

		if p247 == "ponder" then
			return math.clamp(idle * 0.04, 0.00015, 0.001), false
		end

		local v1045 = Brain.LOSS[t12.EngineLoad]

		if not v1045 then
			return Brain.FULL, false
		end

		local v1046 = Brain.learned[t12.EngineLoad]
		local slice

		if v1046 and math.abs(v1046.idle - idle) <= idle * 0.25 then
			slice = v1046.slice
		else
			slice = math.clamp(idle * v1045, 0.0002, Brain.CEIL[t12.EngineLoad] or Brain.FULL)
		end

		if t12.EngineLoad == "Max Power" then
			slice = math.max(slice, Brain.FULL)
		end

		return slice, true
	end
	t1.Brain.learn = function(p248, p249)
		local Brain = t1.Brain
		local v1049 = Brain.LOSS[t12.EngineLoad]

		if v1049 then
			if Brain.idle then
				local v1050 = Brain.idle * (1 + v1049)
				local v1051 = p249 > v1050 and p248 - (p249 - v1050) or p248 + (v1050 - p249) * 0.5

				Brain.learned[t12.EngineLoad] = {
					idle = Brain.idle,
					slice = math.clamp(v1051, 0.0002, Brain.CEIL[t12.EngineLoad] or Brain.FULL)
				}

				return
			end
		end
	end
	t1.Brain.mark = function(p250)
		local now = os.clock()

		if p250.last and now - p250.last < 0.25 then
			p250.sum += now - p250.last
			p250.frames += 1
		end

		p250.last = now
		p250.start = now
	end
	v1021.setFrameKeepingFunction(function()
		local run = t1.Brain.run

		if not run or coroutine.running() ~= run.thread then
			return nil
		end

		local now = os.clock()

		if run.deadline <= now or run.gen ~= t1.Generation then
			error(t1.Brain.CUT, 0)
		end

		if run.budget <= now - run.start then
			task.wait()
			t1.Brain.mark(run)

			if run.check() then
				error(t1.Brain.CUT, 0)
			end
		end

		return nil
	end)
	t1.Brain.top = function()
		local n51 = 0

		for k, waiter in pairs(t1.Brain.waiters) do
			if coroutine.status(k) == "dead" then
				t1.Brain.waiters[k] = nil
			elseif n51 < waiter then
				n51 = waiter
			end
		end

		return n51
	end
	t1.Brain.resumePonder = function()
		local Brain = t1.Brain

		if not Brain.busy and Brain.top() == 0 and t1.Ponder and t1.Ponder.waitFree then
			t1.Ponder.waitFree = false
			t1._wake("ponder")
		end
	end
	t1.Brain.acquire = function(p251, p252)
		local Brain = t1.Brain
		local v1060 = os.clock() + 30
		local v1061 = coroutine.running()

		if p252 <= Brain.RANK.ponder then
			if Brain.busy and (not Brain.owner or coroutine.status(Brain.owner) ~= "dead") then
				return false
			end

			if Brain.top() > 0 then
				return false
			end
		else
			Brain.waiters[v1061] = p252
		end

		while Brain.busy or p252 < Brain.top() do
			if not Brain.busy or not Brain.owner or coroutine.status(Brain.owner) ~= "dead" then
				if p252 <= Brain.RANK.ponder then
					return false
				end

				if os.clock() <= v1060 and t1.Running then
					t1._waitFor({ Brain.freed.Event }, function()
						return not Brain.busy and Brain.top() <= p252
					end, 5)
				end

				if not (v1060 < os.clock()) and t1.Running and (not p251 or p251()) then
					continue
				end

				Brain.waiters[v1061] = nil
				pcall(function()
					Brain.freed:Fire()
				end)
				Brain.resumePonder()

				return false
			end

			Brain.busy = false
			Brain.rank = 0
			Brain.owner = nil
			Brain.run = nil
			pcall(function()
				Brain.freed:Fire()
			end)
		end

		Brain.waiters[v1061] = nil
		Brain.busy = true
		Brain.rank = p252
		Brain.owner = v1061
		t1._wake("status")

		return true
	end
	t1.Brain.release = function()
		local Brain = t1.Brain

		Brain.busy = false
		Brain.rank = 0
		Brain.owner = nil
		Brain.run = nil
		t1._wake("status")
		pcall(function()
			Brain.freed:Fire()
		end)
		Brain.resumePonder()
	end
	t1.Brain.hold = function(p253, p254, ...)
		if t1.Brain.acquire(p253, t1.Brain.RANK.move) then
			local v1063 = table.pack(t1.call(p254, ...))

			t1.Brain.release()

			return table.unpack(v1063, 1, v1063.n)
		end

		return false
	end
	t1.Brain.adaptive = function(p255, p256, p257)
		local move1
		local u1065
		local n52 = 0
		local t0 = p255.t0

		local function v1068(p258, p259)
			local now = os.clock()
			local v1070 = now - t0

			t0 = now
			n52 = p259.move1 == move1 and n52 + 1 or 0

			local n53 = 1

			if p258 > 1 and n52 == 0 then
				n53 *= 1.7
			end

			if u1065 and p259.score1 < u1065 - 30 then
				n53 *= 1.5
			end

			if n52 >= 3 then
				n53 *= 0.7
			end

			if p258 >= 6 and p259.score2 and p259.score1 - p259.score2 >= 150 then
				n53 *= 0.5
			end

			local score1 = p259.score1

			move1 = p259.move1
			u1065 = score1

			if p258 < 5 then
				return false
			end

			local v1073 = now - p255.t0

			return v1073 >= math.min(p257, p256 * n53) or v1073 + v1070 * 2 > p257
		end

		return v1068
	end
	t1.Brain.MIN_DEPTH = 6

	local function hit(p260, p261, p262, p263, p264)
		if type(p260) ~= "table" or p260.fen ~= p261 then
			return false
		end

		if p263 ~= "move" then
			return p260.move == true or p260.secs >= p262
		end

		local v1075 = p260.move == true

		if not v1075 then
			v1075 = p260.depth >= math.max(p264 or math.huge, t1.Brain.MIN_DEPTH)
		end

		return v1075
	end

	t1.Brain.hit = hit
	t1.Brain.best = function(p265, p266, p267, p268, p269, p270)
		local Brain = t1.Brain

		if type(p265) ~= "string" then
			return nil, "none"
		end

		local show = Brain.RANK[p267]

		show = show or Brain.RANK.show

		local v1078 = show == Brain.RANK.ponder
		local v1079 = v1078 or p269 ~= nil

		local function v1080()
			local cache = Brain.cache

			if p267 == "move" then
				Brain.moveDepth = cache.depth
			end

			return cache.uci, cache.score, cache.depth, cache.alt, cache.altScore
		end

		if not v1079 and Brain.hit(Brain.cache, p265, p266, p267, Brain.moveDepth) then
			return v1080()
		end

		local v1082 = v1021.positionFromFEN(p265)

		if type(v1082) ~= "table" then
			return nil, "none"
		end

		if not Brain.acquire(p268, show) then
			return nil, "busy"
		end

		if not v1079 and Brain.hit(Brain.cache, p265, p266, p267, Brain.moveDepth) then
			Brain.release()

			return v1080()
		end

		local run

		run = {
			thread = coroutine.running(),
			gen = t1.Generation,
			rank = show,
			budget = Brain.FULL,
			start = 0,
			last = nil,
			sum = 0,
			frames = 0,
			cut = false,
			deadline = math.huge,
			check = function()
				run.cut = run.cut or not t1.Running or Brain.top() > run.rank or p268 ~= nil and not p268()

				return run.cut
			end
		}

		local u1084 = false
		local ok, result = pcall(function()
			Brain.sampleIdle()

			local v1087, v1088 = Brain.budget(p267)

			run.budget = v1087
			u1084 = v1088
			task.wait()
			t1.Brain.mark(run)
			run.t0 = os.clock()
			run.deadline = run.t0 + p266
			Brain.run = run

			local SearchDepth = v1078 and 40 or p269 or t12.SearchDepth
			local v1090 = not v1078 and p270 and p270 < p266 and Brain.adaptive(run, p270, p266) or nil

			Brain.depthNow = 0
			Brain.depthLimit = SearchDepth

			return v1021.search(v1082, 0, SearchDepth, {
				onDepth = function(p271, p272)
					Brain.depthNow = p271
					t1._wake("status")

					return v1090 ~= nil and v1090(p271, p272) or false
				end
			})
		end)

		Brain.run = nil
		Brain.depthNow = nil
		t1._wake("status")

		if u1084 then
			if run.frames >= 8 then
				Brain.learn(run.budget, run.sum / run.frames)
			end
		end

		Brain.release()

		if run.cut then
			return nil, "cut"
		end

		if not ok or type(result) ~= "table" or #result == 0 then
			return nil, "none"
		end

		local v1091, v1092 = v1021.chooseMove(result)

		if type(v1091) ~= "table" then
			return nil, "none"
		end

		local v1093 = v1021.locationNumberToNotation(v1091[1], v1082.player)
		local v1094 = v1021.locationNumberToNotation(v1091[2], v1082.player)

		if not v1093 or not v1094 then
			return nil, "none"
		end

		local v1095 = v1093 .. v1094 .. (type(v1091[4]) == "string" and v1091[4]:lower() or "")
		local v1096 = tonumber(v1092) or 0

		if not v1078 then
			Brain.lastDepth = #result
		end

		local v1097 = result[#result]
		local v1098
		local v1099
		local move2 = type(v1097) == "table" and v1097.move2

		if type(move2) == "table" then
			local v1101 = v1021.locationNumberToNotation(move2[1], v1082.player)
			local v1102 = v1021.locationNumberToNotation(move2[2], v1082.player)

			if v1101 and v1102 then
				v1098 = v1101 .. v1102 .. (type(move2[4]) == "string" and move2[4]:lower() or "")
				v1099 = tonumber(v1097.score2)
			end
		end

		if v1079 then
			return v1095, v1096, #result, v1098, v1099
		end

		if p267 == "move" then
			Brain.moveDepth = #result
		end

		local cache = Brain.cache

		if type(cache) ~= "table" or cache.fen ~= p265 or not (cache.depth > #result) then
			Brain.cache = {
				fen = p265,
				secs = p266,
				uci = v1095,
				score = v1096,
				depth = #result,
				move = p267 == "move",
				alt = v1098,
				altScore = v1099
			}

			return v1095, v1096, #result, v1098, v1099
		end

		return cache.uci, cache.score, cache.depth, cache.alt, cache.altScore
	end
	t1.Brain.progress = function()
		local Brain = t1.Brain
		local v1105 = tonumber(Brain.depthLimit) or tonumber(t12.SearchDepth) or 30

		if Brain.busy and Brain.depthNow then
			return Brain.depthNow, v1105, "Depth Reached | " .. (Brain.WHO[Brain.rank] or "Engine")
		end

		if Brain.lastDepth then
			return Brain.lastDepth, v1105, "Depth Reached | Last Search"
		end

		return 0, v1105, "Depth Reached | Awaiting Search"
	end
	t1.Brain.WHO = {
		"Their Turn",
		"Assists And ESP",
		"Auto Play"
	}
	t1.Brain.status = function()
		local Brain = t1.Brain
		local s3 = "Max Strength"
		local v1108 = (tonumber(t12.SearchDepth) or 30) >= 30 and "Full Depth" or "Depth " .. t12.SearchDepth

		if t12.EngineMode == "Match Rating" then
			local v1109 = t1.Play.who()

			s3 = "Rating " .. math.floor((tonumber(t12.TargetRating) or 0) + 0.5)

			if not v1109 or v1109.beyond then
				if v1109 and v1109.cap then
					v1108 = "Depth " .. v1109.cap
				end
			else
				v1108 = "Like " .. tostring(v1109.name or v1109.key)
			end
		elseif t12.EngineMode == "RoChess" then
			s3 = "ROCHESS " .. t1.Fish.level()
			v1108 = t1.Fish.failing and "Local Engine, ROCHESS " .. t1.Fish.failing or "Server Engine"
		end

		if Brain.busy then
			return "[THINKING] " .. (Brain.WHO[Brain.rank] or "Engine") .. " | " .. s3 .. ", " .. v1108
		end

		if t1.Chess.live(t1.G.game()) or t1.Play.text then
			return "[READY] " .. s3 .. " | " .. v1108 .. (Brain.lastDepth and ", Last Depth " .. Brain.lastDepth or "") .. ", " .. tostring(t12.EngineLoad) .. ", " .. (t12.ThinkMode == "Adaptive" and "Adaptive" or "Think Time")
		end

		return t1.Chess.idle() .. " | " .. s3 .. ", " .. v1108
	end
	t1.Brain.white = function(p273, p274)
		local v1110 = tonumber(p273) or 0
		local MATE_VALUE = v1021.MATE_VALUE or 30000

		if MATE_VALUE - 500 <= math.abs(v1110) then
			v1110 = (v1110 > 0 and 1 or -1) * (100000 - (MATE_VALUE - math.abs(v1110)))
		end

		return p274 and v1110 or -v1110
	end
	t1.Brain.fen = function(p275)
		local Engine = t1.G.mod("Engine")

		if not Engine then
			return nil
		end

		local v1113, v1114 = t1.call(Engine.toFEN, p275)

		return v1113 and type(v1114) == "string" and v1114 or nil
	end
	t1.Brain.gameMove = function(p276, p277, p278)
		local Engine = t1.G.mod("Engine")

		if not Engine or type(p277) ~= "string" then
			return nil
		end

		local v1116, v1117 = t1.call(Engine.fromUci, p276, p277, p278)

		return v1116 and type(v1117) == "table" and v1117 or nil
	end
	t1.Brain.san = function(p279, p280, p281)
		local v1118, v1119 = t1.call(t1.G.mod("Engine").san, p279, p280, p281)

		return v1118 and type(v1119) == "string" and v1119 or "?"
	end
	t1.Play = {
		text = nil
	}

	local function v1120(p282)
		return (tostring(p282):gsub("[+#!?]", ""))
	end

	t1.Play.bookMoves = function(p283, p284)
		local Openings = t1.G.mod("Openings")
		local Engine = t1.G.mod("Engine")

		if not Openings or not Engine or type(Openings.nameOf) ~= "function" or not t1.call(Openings.isLoaded) then
			return {}
		end

		local t107 = {}

		for _, v in ipairs(p284) do
			if Engine.makeMove(p283, v) then
				local v1126, v1127 = t1.call(Openings.nameOf, p283.eng)

				Engine.undoMove(p283)

				if v1126 and type(v1127) == "string" then
					t107[#t107 + 1] = v
				end
			end
		end

		return t107
	end
	t1.Play.book = function(p285, p286, p287)
		if not ((tonumber(p285.ply) or 0) >= 16) then
			if not ((tonumber(p285.summons) or 0) > 0) then
				local v1128 = t1.G.eng.lib()

				if p285.start ~= nil and v1128 and p285.start ~= v1128.START_FEN then
					return nil
				end

				local v1129 = t1.Play.bookMoves(p286, p287)

				if #v1129 == 0 then
					return nil
				end

				return v1129[t1._rng:NextInteger(1, #v1129)]
			end
		end

		return nil
	end
	t1.Play.wanted = function(p288)
		if t1.Chess.live(p288) then
			return t12.AutoPlay and t1._listHas(t12.PlayGames, t1.Chess.kind(p288)) or false
		end

		return false
	end
	t1.Play.cap = function(p289)
		local Play = t1.Play

		if p289 == nil or Play.capKey ~= p289 then
			local v1131 = t1._roll(t12.ThinkCap)

			Play.capKey = p289
			Play.capRoll = v1131
		end

		return Play.capRoll
	end
	t1.Play.inc = function()
		local v1132 = t1.G.game()

		return type(v1132) == "table" and t1.Play.incId == v1132.id and t1.Play.incVal or 0
	end
	t1.Play.learnInc = function(p290, p291, p292)
		local Play = t1.Play

		if Play.incKey == p291 then
			return
		end

		Play.incKey = p291

		local lastMove = Play.lastMove

		if lastMove and lastMove.id == p290.id then
			if lastMove.ply == (tonumber(p290.ply) or 0) - 2 then
				local incVal = math.clamp(math.floor(p292 - lastMove.left + 0.5), 0, 30)

				if Play.incId ~= p290.id then
					Play.incId = p290.id
					Play.incVal = 0
					Play.incSeen = nil
				end

				if incVal == Play.incSeen then
					Play.incVal = incVal
				end

				Play.incSeen = incVal

				return
			end
		end
	end
	t1.Play.lag = function(p293)
		local v1136 = ((tonumber(t12.MoveDelay.Min) or 0) + (tonumber(t12.MoveDelay.Max) or 0)) / 2

		if p293 < 10 then
			v1136 = 0
		elseif p293 < 30 then
			v1136 = v1136 * p293 / 30
		end

		return v1136 + 0.15
	end
	t1.Play.complexity = function(p294, p295)
		local Play = t1.Play

		if p294 ~= nil then
			if Play.cxKey == p294 then
				return Play.cx
			end
		end

		local n54 = 0.5
		local Engine = t1.G.mod("Engine")

		if Engine and type(p295) == "table" then
			local v1140, v1141 = t1.call(Engine.legalMoves, p295)

			if v1140 and type(v1141) == "table" then
				local board = type(p295.board) == "table" and p295.board or {}
				local n55 = 0
				local n56 = 0

				for _, v in ipairs(v1141) do
					if (tonumber(board[v.to]) or 0) ~= 0 then
						n55 += 1
					end
				end

				for i = 1, 64 do
					local v1148 = math.abs(tonumber(board[i]) or 0)

					if v1148 >= 2 and v1148 <= 5 then
						n56 += 1
					end
				end

				n54 = 0.15 + math.clamp((#v1141 - 8) / 32, 0, 0.35) + math.min(n55, 6) * 0.05 + math.min(n56, 14) / 14 * 0.2

				local v1149, v1150 = t1.call(Engine.inCheck, p295, p295.turn)

				if v1149 and v1150 == true and #v1141 <= 4 then
					n54 *= 0.5
				end
			end
		end

		local cx = math.clamp(n54, 0, 1)

		Play.cxKey = p294
		Play.cx = cx

		return cx
	end
	t1.Play.budget = function(p296, p297, p298, p299)
		local v1152 = t12.ThinkMode == "Adaptive"
		local v1153 = math.max(v1152 and (tonumber(t12.ThinkCap.Max) or 4) or t1.Play.cap(p297), p299 or 0)
		local v1154

		if t1._listHas(t12.PlayActions, "Clock Aware Thinking") then
			if p299 then
				v1154 = math.clamp(p296 / 12 + t1.Play.inc(), 0.1, math.max(0.1, v1153))
			else
				v1154 = math.clamp((p296 - 30 * t1.Play.lag(p296)) / 30 + 0.75 * t1.Play.inc(), 0.1, math.max(0.1, v1153))
			end
		else
			v1154 = math.min(v1153, math.max(0.15, p296 / 5))
		end

		if not v1152 then
			return v1154, nil
		end

		local v1155 = math.min(tonumber(t12.ThinkCap.Min) or 1, v1154)

		return v1154, v1155 + (v1154 - v1155) * t1.Play.complexity(p297, p298)
	end

	local Play = t1.Play
	local Play2 = t1.Play
	local Play3 = t1.Play

	t1.Play.RATING_TOP = 2200
	Play.RATING_BASE = 6
	Play2.RATING_STEP = 400
	Play3.RATING_MAX = 10000
	t1.Play.persona = function(p300, p301)
		local v1159 = tonumber(p300) or 1600
		local v1160
		local v1161
		local v1162 = type(p301) == "table" and p301 or {}

		for _, v in ipairs(v1162) do
			local v1165 = type(v) == "table" and tonumber(v.elo)

			if v1165 then
				local v1166 = math.abs(v1165 - v1159)
				local v1167 = v1160 and math.abs(v1161 - v1159)

				if not v1160 or v1166 < v1167 or v1166 == v1167 and v1165 < v1161 then
					v1160 = v
					v1161 = v1165
				end
			end
		end

		local Play4 = t1.Play
		local name = v1160 and v1160.name or tostring(math.floor(v1159 + 0.5))

		if Play4.RATING_TOP < v1159 then
			local cap = v1159 < Play4.RATING_MAX and math.min(t12.SearchDepth, Play4.RATING_BASE + math.floor((v1159 - Play4.RATING_TOP) / Play4.RATING_STEP + 0.5)) or nil
			local t108 = {
				key = v1160 and v1160.key or "RoChess",
				name = name,
				beyond = true
			}

			t108.cap = cap

			return t108
		end

		local Config = t1.G.mod("Config")
		local v1173 = false
		local v1174

		if Config and type(Config.botStrength) == "function" then
			v1173, v1174 = t1.call(Config.botStrength, v1159)
		end

		if not v1173 or type(v1174) ~= "table" then
			return nil
		end

		local v1175 = tonumber(v1174.depth) or 3
		local t109 = {
			key = v1160 and v1160.key or "rating",
			name = name,
			beyond = false
		}
		local cap = v1175 < 20 and math.min(t12.SearchDepth, v1175)

		t109.cap = cap or nil
		t109.time = math.max(0.1, tonumber(v1174.time) or 1)
		t109.noise = tonumber(v1174.noise) or 0
		t109.blunder = tonumber(v1174.blunder) or 0

		return t109
	end
	t1.Play.who = function()
		return t1.Play.persona(t12.TargetRating, t1.G.bots())
	end
	t1.Play.flavour = function(p302, p303, p304, p305, p306)
		if p302 then
			if not p302.beyond and p305 and tonumber(p304) and tonumber(p306) then
				if math.abs(p304) >= 29800 then
					return p303
				end

				local v1178 = p304 - p306

				if p302.blunder > 0 then
					if t1._rng:NextNumber() < p302.blunder and v1178 >= 80 and v1178 <= 600 then
						return p305
					end
				end

				if p302.noise > 0 then
					local v1179 = math.max(1e-09, t1._rng:NextNumber())
					local v1180 = t1._rng:NextNumber()

					if v1178 < math.abs(math.sqrt(-2 * math.log(v1179)) * math.cos(math.tau * v1180)) * p302.noise * 1.41 then
						return p305
					end
				end

				return p303
			end
		end

		return p303
	end
	t1.Play.fire = function(p307)
		local v1181 = t1.G.eng.toUci(p307)

		if not v1181 then
			return false
		end

		local v1182, v1183 = t1.G.session()

		if v1182 and v1183 and type(v1182.ucis) == "table" and v1182.viewPly ~= #v1182.ucis and type(v1183.navigate) == "function" then
			t1.call(v1183.navigate, #v1182.ucis)
		end

		local v1184, v1185 = t1.G.command({
			type = "move",
			uci = v1181
		})

		if v1184 and v1185 ~= false then
			return true
		end

		local v1186 = t1.G.app()
		local board = v1186 and v1186.board

		if type(board) == "table" and type(board.commit) == "function" then
			return (t1.call(board.commit, board, p307.from, p307.to, p307.promo or 0, false))
		end

		return false
	end
	t1.Fish = {
		URL = "about:blank/solve/rochess",
		retryAt = 0,
		prioAt = 0,
		lead = nil,
		failing = nil
	}
	t1.Fish.level = function()
		return math.clamp(math.floor((tonumber(t12.RoChessLevel) or 20) + 0.5), 1, 20)
	end
	t1.Fish.backoff = function(p308, p309)
		if p308 then
			if type(p309) == "table" and type(p309.StatusCode) == "number" then
				local StatusCode = p309.StatusCode
				local v1189

				if type(p309.Headers) == "table" then
					for k, header in pairs(p309.Headers) do
						if type(k) == "string" and string.lower(k) == "retry-after" then
							v1189 = tonumber(header)
						end
					end
				end

				if StatusCode == 429 then
					return math.clamp(v1189 or 5, 1, 10)
				end

				if StatusCode == 503 then
					return math.clamp(v1189 or 30, 1, 30)
				end

				return 10
			end
		end

		return 2
	end
	t1.Fish.token = function()
		local v1192 = type(nil) == "table" and type(nil.token) == "function" and nil.token() or nil

		return type(v1192) == "string" and string.find(v1192, ".", 1, true) and v1192 or nil
	end
	t1.Fish.req = function()
		local request_ = type(nil) == "table" and type(nil.request) == "function" and nil.request or  type(syn) == "table" and syn.request or type(http) == "table" and http.request or request or http_request

		return type(request_) == "function" and request_ or nil
	end
	t1.Fish.ids = function()
		if t1.Fish.hwid == nil then
			local ok, result = pcall(function()
				local gethwid_ = type(gethwid) == "function" and gethwid or type(getexecutorhwid) == "function" and getexecutorhwid or type(getdeviceid) == "function" and getdeviceid

				return gethwid_ and gethwid_() or nil
			end)
			local ok2, result2 = pcall(function()
				return game:GetService("RbxAnalyticsService"):GetClientId()
			end)

			t1.Fish.hwid = ok and type(result) == "string" and #result >= 4 and result or false
			t1.Fish.cid = ok2 and type(result2) == "string" and #result2 >= 4 and result2 or false
		end

		local hwid = t1.Fish.hwid or nil
		local cid = t1.Fish.cid or nil

		return hwid, cid
	end

	local Fish = t1.Fish
	local Fish2 = t1.Fish
	local Fish3 = t1.Fish

	t1.Fish.CACHE = 16
	Fish.cache = {}
	Fish2.order = {}
	Fish3.flight = {}
	t1.Fish.MAX = 3
	t1.Fish.wait = function(p310, p311)
		return math.min(tonumber(p310) or 0.3, t1.Fish.MAX) + (p311 and math.clamp(p311 / 30, 0.6, 2) or 1.5)
	end
	t1.Fish.pieceAt = function(p312, p313)
		local v1204 = string.byte(p313, 1) - 96
		local v1205 = tonumber(string.sub(p313, 2, 2))
		local v1206 = v1205

		if v1206 then
			v1206 = string.split(string.match(p312, "^%S+") or "", "/")[9 - v1205]
		end

		if not v1206 or v1204 < 1 or v1204 > 8 then
			return nil
		end

		local n57 = 0

		for match in string.gmatch(v1206, ".") do
			local v1209 = tonumber(match)

			if not v1209 then
				n57 += 1

				if n57 == v1204 then
					return match
				end

				continue
			end

			n57 += v1209

			if v1204 <= n57 then
				return nil
			end
		end

		return nil
	end
	t1.Fish.squares = function(p314)
		local v1210, v1211 = string.match(p314 or "", "^(%S+) ([wb])")

		if not v1210 then
			return nil
		end

		local t110 = {}

		for match in string.gmatch(v1210, "[^/]") do
			local v1214 = tonumber(match)

			if v1214 then
				for i = 1, v1214 do
					t110[#t110 + 1] = false
				end
			else
				t110[#t110 + 1] = match
			end
		end

		return #t110 == 64 and t110 or nil, v1211
	end
	t1.Fish.sqName = function(p315)
		return string.char(97 + (p315 - 1) % 8) .. tostring(8 - (p315 - 1) // 8)
	end
	t1.Fish.diff = function(p316, p317)
		local v1216, v1217 = t1.Fish.squares(p316)
		local v1218, v1219 = t1.Fish.squares(p317)

		if not v1216 or not v1218 or v1217 == v1219 then
			return nil
		end

		local v1220 = v1217 == "w"

		local function v1221(p318)
			return p318 and p318 == string.upper(p318) == v1220
		end

		local t111 = {}
		local t112 = {}
		local n58 = 0

		for i = 1, 64 do
			if v1216[i] ~= v1218[i] then
				if not v1221(v1216[i]) or v1218[i] then
					if v1221(v1218[i]) then
						t112[#t112 + 1] = i
					else
						n58 += 1
					end
				else
					t111[#t111 + 1] = i
				end
			end
		end

		if #t111 == 1 and #t112 == 1 and n58 <= 1 then
			local v1226 = v1216[t111[1]]
			local v1227 = v1218[t112[1]]
			local v1228 = t1.Fish.sqName(t111[1]) .. t1.Fish.sqName(t112[1])

			if string.lower(v1226) ~= "p" or string.lower(v1227) == "p" then
				local v1229 = v1226 == v1227 and v1228 or nil

				return v1229
			end

			return v1228 .. string.lower(v1227)
		end

		if #t111 == 2 and #t112 == 2 and n58 == 0 then
			for _, v in ipairs(t111) do
				if string.lower(v1216[v]) ~= "k" then
					continue
				end

				for _, v2 in ipairs(t112) do
					if v1218[v2] ~= v1216[v] then
						continue
					end

					return t1.Fish.sqName(v) .. t1.Fish.sqName(v2)
				end
			end
		end

		return nil
	end
	t1.Fish.log = {
		fens = {},
		moves = {}
	}
	t1.Fish.track = function(p319, p320)
		local log = t1.Fish.log

		if type(p320) ~= "string" then
			return
		end

		local v1235 = log.fens[#log.fens]

		local function v1236(p321)
			return string.match(p321 or "", "^(%S+ %S+)")
		end

		if log.id == p319 and v1235 and v1236(v1235) == v1236(p320) then
			return
		end

		local v1237 = log.id == p319 and v1235 and #log.moves < 400 and t1.Fish.diff(v1235, p320) or nil

		if v1237 then
			log.moves[#log.moves + 1] = v1237
			log.fens[#log.fens + 1] = p320
		else
			t1.Fish.log = {
				id = p319,
				fens = { p320 },
				moves = {}
			}
		end
	end
	t1.Fish.history = function(p322)
		local log = t1.Fish.log
		local v1239 = #log.moves

		local function v1240(p323)
			return string.match(p323 or "", "^(%S+ %S+)")
		end

		if v1239 == 0 or v1240(log.fens[v1239 + 1]) ~= v1240(p322) then
			return nil
		end

		local v1241 = v1239

		while v1241 >= 1 and v1239 - v1241 < 100 do
			local v1242 = log.fens[v1241]
			local v1243 = log.moves[v1241]
			local v1244 = t1.Fish.pieceAt(v1242, string.sub(v1243, 1, 2))

			if v1244 ~= nil and v1244 ~= "p" and v1244 ~= "P" then
				if t1.Fish.pieceAt(v1242, string.sub(v1243, 3, 4)) == nil then
					v1241 -= 1

					continue
				end
			end

			break
		end

		if v1241 ~= v1239 then
			return log.fens[v1241 + 1], table.concat(log.moves, " ", v1241 + 1, v1239)
		end

		return nil
	end
	t1.Fish.remember = function(p324, p325)
		if t1.Fish.cache[p324] == nil then
			t1.Fish.order[#t1.Fish.order + 1] = p324
		end

		t1.Fish.cache[p324] = p325

		while t1.Fish.CACHE < #t1.Fish.order do
			t1.Fish.cache[table.remove(t1.Fish.order, 1)] = nil
		end
	end
	t1.Fish.ask = function(p326, p327, p328, p329, p330, p331, p332)
		local v1245 = t1.Fish.req()
		local v1246 = t1.Fish.token()

		if v1245 then
			if v1246 then
				if type(p326) ~= "string" then
					return nil
				end

				local v1247 = p330 or t1.Fish.level()
				local lead = v1247 .. "|" .. p326
				local ms = math.floor(math.clamp(tonumber(p327) or 0.3, 0.05, t1.Fish.MAX) * 1000)

				if not p331 and ms > 950 and t12.AutoPlay and t1.Play.wanted(t1.G.game()) then
					ms = 950
				end

				local v1250 = t1.Fish.cache[lead]

				if v1250 then
					if ms <= (v1250.ms or 0) then
						return v1250
					end
				end

				local v1251 = t1.Fish.flight[lead]

				if not v1251 or v1251.ms < ms then
					if os.clock() < (p331 and t1.Fish.prioAt or t1.Fish.retryAt) then
						return v1250
					end

					local lead2 = t1.Fish.lead

					if not p331 and lead2 and lead2 ~= lead then
						if t1.Fish.flight[lead2] then
							return v1250
						end
					end

					v1251 = {
						ms = ms
					}
					t1.Fish.flight[lead] = v1251

					if p331 then
						t1.Fish.lead = lead
					end

					local v1253, v1254 = t1.Fish.ids()
					local v1255, v1256 = t1.Fish.history(p326)
					local json = HttpService:JSONEncode({
						userId = LocalPlayer.UserId,
						token = v1246,
						universeId = game.GameId,
						hwid = v1253,
						cid = v1254,
						turn = {
							fen = p326,
							level = v1247,
							ms = ms,
							root = v1255,
							moves = v1256,
							clock = p332 and p332.rem,
							inc = p332 and p332.inc,
							lag = p332 and p332.lag
						}
					})

					task.spawn(function()
						local now = os.clock()
						local ok, result = pcall(v1245, {
							Url = t1.Fish.URL,
							Method = "POST",
							Headers = {
								["Content-Type"] = "application/json"
							},
							Body = json
						})
						local v1261 = false
						local reply

						if ok and type(result) == "table" and result.StatusCode == 200 and type(result.Body) == "string" then
							v1261, reply = pcall(HttpService.JSONDecode, HttpService, result.Body)
						end

						if v1261 and type(reply) == "table" and type(reply.uci) == "string" then
							reply.ms = ms

							local v1263 = tonumber(reply.t)

							if v1263 then
								t1.Fish.rtt = math.clamp((t1.Fish.rtt or 0.4) * 0.7 + (os.clock() - now - v1263 / 1000) * 0.3, 0.05, 3)
							end

							t1.Fish.failing = nil
							v1251.reply = reply

							local v1264 = t1.Fish.cache[lead]

							if not v1264 then
								t1.Fish.remember(lead, reply)
							elseif not (ms < (v1264.ms or 0)) then
								t1.Fish.remember(lead, reply)
							end
						elseif not ok or type(result) ~= "table" or result.StatusCode ~= 400 then
							local retryAt = os.clock() + t1.Fish.backoff(ok, result)

							t1.Fish.retryAt = retryAt

							if p331 then
								t1.Fish.prioAt = retryAt
							end

							t1.Fish.failing = ok and type(result) == "table" and result.StatusCode == 429 and "Busy" or "Offline"
						end

						v1251.done = true

						if t1.Fish.flight[lead] == v1251 then
							t1.Fish.flight[lead] = nil
						end

						if not (t1.Fish.lead ~= lead or t1.Fish.flight[lead]) then
							t1.Fish.lead = nil
						end
					end)
				end

				if p331 and ms < v1251.ms then
					p328 += (v1251.ms - ms) / 1000
				end

				local v1266 = os.clock() + p328

				while not v1251.done and os.clock() < v1266 and t1.Running and p329() do
					task.wait(0.05)
				end

				local reply = v1251.reply or t1.Fish.cache[lead] or v1250

				return reply
			end
		end

		t1.Fish.failing = "Needs Loader"

		return nil
	end
	t1.Fish.best = function(p333, p334, p335)
		if t12.EngineMode ~= "RoChess" then
			return nil
		end

		local ask = t1.Fish.ask
		local v1269 = p333
		local v1270 = p334
		local v1271 = t1.Fish.wait(p334)
		local v1272 = p335
		local v1273

		if v1272 then
			v1273 = ask(v1269, v1270, v1271, v1272, 20)

			if type(v1273) ~= "table" or type(v1273.uci) ~= "string" then
				return nil
			end
		else
			v1273 = ask(v1269, v1270, v1271, function()
				return true
			end, 20)

			if type(v1273) ~= "table" or type(v1273.uci) ~= "string" then
				return nil
			end
		end

		local MATE_VALUE = v1021.MATE_VALUE or 30000
		local v1275 = tonumber(v1273.mate)
		local v1276 = v1275 and (v1275 > 0 and MATE_VALUE - (2 * v1275 - 1) or -(MATE_VALUE - 2 * math.abs(v1275))) or tonumber(v1273.cp)

		v1276 = v1276 or 0

		return v1273.uci, v1276, tonumber(v1273.depth)
	end
end

t1.Fish.play = function(p336, p337, p338, p339)
	local v1277 = math.min(p337, t1.Fish.MAX)
	local now = os.clock()
	local v1279 = p338

	if v1279 then
		v1279 = {
			rem = math.floor(p338 * 100) / 100,
			inc = t1.Play.inc(),
			lag = math.floor(math.min(5, (t1.Fish.rtt or 0.4) + t1.Play.lag(p338)) * 100) / 100
		}
	end

	v1279 = v1279 or nil

	local v1280 = t1.Fish.ask(p336, v1277, t1.Fish.wait(v1277, p338), p339, nil, true, v1279)

	if v1280 or t1.Fish.failing ~= "Busy" or p338 and p338 < 10 or not p339() then
		return v1280
	end

	local v1281 = math.max(0, t1.Fish.prioAt - os.clock())
	local v1282 = p337 - (os.clock() - now) - v1281

	if v1282 < 0.8 then
		return nil
	end

	if v1281 > 0 then
		t1._waitFor({ t1._sig.Event }, function()
			return not t1.Running or not p339()
		end, v1281)
	end

	if not t1.Running or not p339() or os.clock() < t1.Fish.prioAt then
		return nil
	end

	local v1283 = math.clamp(v1282 - 0.5, 0.3, 0.95)

	if v1279 then
		v1279.rem = math.max(0, v1279.rem - (os.clock() - now))
	end

	return t1.Fish.ask(p336, v1283, t1.Fish.wait(v1283, p338) + 1, p339, nil, true, v1279)
end
t1.Play.run = function()
	local Play = t1.Play
	local v1285 = t1.G.game()

	if not t1.Play.wanted(v1285) then
		Play.text = nil
		Play.bar = nil

		return
	end

	local v1286 = t1.Chess.position(v1285)

	if not v1286 then
		Play.text = "[WAITING] Awaiting Board"
		t1._wakeIn("play", 2)

		return
	end

	if t12.EngineMode == "RoChess" then
		t1.Fish.track(v1285.id, t1.Brain.fen(v1286))
	end

	if v1286.turn ~= v1285.you then
		Play.text = "[WAITING] Awaiting Turn | " .. t1.Chess.opponent(v1285) .. " To Move"
		Play.bar = nil

		return
	end

	local v1287 = t1.Chess.key(v1285)

	if Play.sent == v1287 then
		if os.clock() < (Play.holdUntil or 0) then
			return
		end
	end

	if Play.turnKey ~= v1287 then
		local now = os.clock()

		Play.turnKey = v1287
		Play.turnAt = now
	end

	if Play.gameId ~= v1285.id then
		local Brain = t1.Brain

		Play.gameId = v1285.id
		Brain.moveDepth = nil
	end

	local v1290, v1291 = t1.call(t1.G.mod("Engine").legalMoves, v1286)

	if not v1290 or type(v1291) ~= "table" or #v1291 == 0 then
		return
	end

	local v1292 = t1.Chess.clock(v1285, v1285.you, v1286.turn)

	t1.Play.learnInc(v1285, v1287, v1292)

	local v1293 = t12.EngineMode == "Match Rating"
	local v1294
	local s4

	if #v1291 == 1 then
		v1294 = v1291[1]
		s4 = "Only Move"
	end

	if not v1294 and (v1293 or t12.EngineMode ~= "RoChess" and t1._listHas(t12.PlayActions, "Opening Book")) then
		v1294 = t1.Play.book(v1285, v1286, v1291)
		s4 = v1294 and "Book" or nil
	end

	if not v1294 then
		local v1296, v1297 = t1.Play.budget(v1292, t1.Chess.key(v1285), v1286)
		local v1298 = v1293 and t1.Play.who() or nil

		if v1298 and not v1298.beyond then
			v1296 = math.max(0.1, math.min(v1298.time, v1296))
		end

		v1297 = v1297 and math.min(v1297, v1296)
		Play.text = "[THINKING] Move " .. t1.Chess.moveNo(v1285) .. " | " .. (v1297 and string.format("%.1f-%.1f s Adaptive", v1297, v1296) or string.format("%.1f", v1296) .. " s Search")
		Play.bar = {
			at = os.clock(),
			span = v1296,
			label = "Thinking"
		}
		t1._timer("think", v1296)
		t1._wake("status")

		local function v1299()
			local v1300 = t1.G.game()

			return t1.Play.wanted(v1300) and t1.Chess.key(v1300) == v1287
		end

		if t12.EngineMode == "RoChess" and v1292 >= 3 then
			local now = os.clock()

			Play.text = "[THINKING] Move " .. t1.Chess.moveNo(v1285) .. " | ROCHESS Level " .. t1.Fish.level()
			t1._wake("status")

			local v1302 = t1.Fish.play(t1.Brain.fen(v1286), t1.Play.budget(v1292, v1287, v1286, t1.Fish.MAX), v1292, v1299)

			v1294 = v1302 and t1.Brain.gameMove(v1286, v1302.uci, v1291) or nil

			if v1294 then
				s4 = "ROCHESS " .. t1.Fish.level() .. (tonumber(v1302.depth) and ", Depth " .. v1302.depth or "")
			else
				v1296 = math.max(0.1, v1296 - (os.clock() - now))
				v1297 = v1297 and math.min(v1297, v1296)
			end
		end

		local v1303 = t1.G.game()

		if not v1294 and t1.Running and t1.Play.wanted(v1303) and t1.Chess.key(v1303) == v1287 then
			local v1304, v1305, v1306, v1307, v1308 = t1.Brain.best(t1.Brain.fen(v1286), v1296, "move", v1299, v1298 and v1298.cap or nil, v1297)
			local v1309 = t1.Play.flavour(v1298, v1304, v1305, v1307, v1308)

			v1294 = t1.Brain.gameMove(v1286, v1309, v1291)

			if v1294 then
				s4 = v1298 and "Like " .. tostring(v1298.name) .. ", Depth " .. tostring(v1306) or "Depth " .. tostring(v1306)

				if v1309 ~= v1304 then
					s4 ..= ", Second Choice"
				end

				if t12.EngineMode == "RoChess" then
					s4 = "Local " .. s4 .. ", ROCHESS " .. (v1292 < 3 and "Low Clock" or t1.Fish.failing or "No Answer")
				end
			end
		end

		local v1310 = t1.G.game()

		if not t1.Running or not t1.Play.wanted(v1310) or t1.Chess.key(v1310) ~= v1287 then
			return
		end

		if not v1294 then
			v1294 = v1291[1]
			s4 = "Engine Failed"
		end
	end

	local v1311 = t1._roll(t12.MoveDelay)

	if t1._listHas(t12.PlayActions, "Clock Aware Thinking") and v1292 < 30 then
		v1311 = v1292 < 10 and 0 or v1311 * v1292 / 30
	end

	local v1312 = v1311 - (os.clock() - Play.turnAt)
	local v1313 = t1.Brain.san(v1286, v1294, v1291)

	t1.Play.planned = {
		key = v1287,
		move = v1294,
		piece = t1.Esp.piece(v1286, v1294),
		san = v1313,
		source = s4
	}
	t1._wake("autoesp")
	t1._wake("playassist")

	if v1312 > 0.05 then
		Play.text = "[THINKING] Move " .. t1.Chess.moveNo(v1285) .. " | " .. v1313 .. " In " .. t1._timerTag("play")
		Play.bar = {
			at = os.clock(),
			span = v1312,
			label = "Move Delay"
		}

		if not t1._pause("play", v1312, function()
			local v1314 = t1.G.game()

			return t1.Play.wanted(v1314) and t1.Chess.key(v1314) == v1287
		end) then
			return
		end
	end

	local v1315 = t1.G.game()

	if not t1.Running or not t1.Play.wanted(v1315) or t1.Chess.key(v1315) ~= v1287 then
		return
	end

	t1.Play.lastMove = {
		id = v1285.id,
		ply = tonumber(v1285.ply) or 0,
		left = t1.Chess.clock(v1285, v1285.you, v1286.turn)
	}

	local now = os.clock()

	Play.sent = v1287
	Play.holdUntil = math.huge
	t1.Hist.auto = {
		id = v1285.id,
		uci = t1.Hist.sqName(v1294.from) .. t1.Hist.sqName(v1294.to),
		source = s4
	}

	if not t1.Play.fire(v1294) then
		Play.sent = v1287
		Play.holdUntil = now + 3
		Play.text = "[BLOCKED] Move " .. t1.Chess.moveNo(v1285) .. " | Board Not Ready"
		Play.bar = nil
		t1._wakeIn("play", 3)

		return
	end

	local id = v1285.id
	local v1318 = tonumber(v1285.ply) or 0

	if t1._waitFor({ t1._sig.Event }, function()
		local v1319 = t1.G.game()
		local v1320 = type(v1319) == "table"

		if v1320 then
			v1320 = v1319.id ~= id

			if not v1320 then
				v1320 = (tonumber(v1319.ply) or 0) > v1318
			end

			v1320 = v1320 or v1319.over ~= nil
		end

		return v1320
	end, 3) then
		Play.text = "[PLAYED] Move " .. t1.Chess.moveNo(v1285) .. " | " .. v1313 .. " (" .. tostring(s4) .. ")"
		Play.bar = {
			done = true,
			label = "Played " .. v1313
		}
	else
		local v1321 = t1._rng:NextNumber(1, 3)

		Play.holdUntil = now + 3 + v1321
		Play.text = "[RETRYING] Move " .. t1.Chess.moveNo(v1285) .. " | No Echo"
		Play.bar = nil
		t1._wakeIn("play", 3 + v1321 - (os.clock() - now))
	end
end
t1.Play.progress = function()
	local bar = t1.Play.bar

	if not bar then
		return 0, 100, "Turn Progress | Awaiting Turn"
	end

	if bar.done then
		return 100, 100, "Turn Progress | " .. bar.label
	end

	local v1323 = math.min(os.clock() - bar.at, bar.span)

	return bar.span > 0 and math.min(99, v1323 / bar.span * 100) or 99, 100, string.format("Turn Progress | %s %.1f / %.1f s", bar.label, v1323, bar.span)
end
t1.Play.status = function()
	if t1.Play.text then
		return t1.Play.text
	end

	local v1324 = t1.Chess.live(t1.G.game())

	if v1324 and not t1._listHas(t12.PlayGames, t1.Chess.kind(v1324)) then
		return "[WAITING] Awaiting Match | " .. t1.Chess.kind(v1324) .. " Not Selected"
	end

	return t1.Chess.idle()
end
t1.Ponder = {
	key = nil,
	waitFree = false
}
t1.Ponder.wanted = function(p340)
	return t12.AutoPlay and t12.EngineMode == "Max Strength" and t1._listHas(t12.PlayActions, "Think On Their Turn") and t1.Chess.live(p340) ~= nil and not t1.Chess.vsBot(p340) and t1._listHas(t12.PlayGames, t1.Chess.kind(p340))
end
t1.Ponder.run = function()
	local Ponder = t1.Ponder
	local v1326 = t1.G.game()

	if not t1.Ponder.wanted(v1326) then
		return
	end

	local v1327 = t1.Chess.position(v1326)
	local v1328 = t1.Chess.key(v1326)

	if not v1327 or v1327.turn == v1326.you or Ponder.key == v1328 then
		return
	end

	local function v1329()
		local v1330 = t1.G.game()

		return t1.Ponder.wanted(v1330) and t1.Chess.key(v1330) == v1328
	end
	local function v1331(p341)
		if p341 == "busy" or p341 == "cut" and v1329() then
			Ponder.waitFree = true
			t1.Brain.resumePonder()

			return
		end

		Ponder.key = v1328
	end

	local v1332, v1333 = t1.Brain.best(t1.Brain.fen(v1327), 0.3, "ponder", v1329)

	if not v1332 then
		return v1331(v1333)
	end

	local Engine = t1.G.mod("Engine")
	local v1335, v1336 = t1.call(Engine.legalMoves, v1327)
	local v1337 = v1335 and t1.Brain.gameMove(v1327, v1332, v1336)
	local v1338, v1339 = t1.call(Engine.clone, v1327)

	if v1337 and v1338 and type(v1339) == "table" then
		if t1.call(Engine.makeMove, v1339, v1337) then
			local v1340, v1341 = t1.Brain.best(t1.Brain.fen(v1339), 60, "ponder", v1329)

			if v1340 then
				Ponder.key = v1328

				return
			end

			return v1331(v1341)
		end
	end

	Ponder.key = v1328
end
t1.Draw = {
	text = nil
}

do
	t1.Draw.losing = function(p342, p343)
		return p342 ~= nil and p343 <= -t12.DrawThreshold
	end
end

t1.Draw.run = function()
	local Draw = t1.Draw
	local v1343 = t1.Chess.live(t1.G.game())

	if not t12.AutoDraws or not v1343 then
		Draw.text = nil

		return
	end

	if v1343.drawOffer == nil or v1343.drawOffer ~= -v1343.you then
		Draw.text = Draw.last or "[WAITING] Awaiting Offer"

		return
	end

	local v1344 = t1.Chess.key(v1343)

	if Draw.answered == v1344 then
		return
	end

	Draw.answered = v1344

	local now = os.clock()
	local v1346, s5

	if t12.DrawRule == "Always Accept" then
		v1346 = true
		s5 = "Always Accept"
	elseif t12.DrawRule == "Always Decline" then
		v1346 = false
		s5 = "Always Decline"
	else
		local v1348 = t1.Chess.position(v1343)
		local v1349, v1350 = t1.Brain.best(v1348 and t1.Brain.fen(v1348), 0.8, nil, function()
			local v1351 = t1.Chess.live(t1.G.game())

			return t12.AutoDraws and v1351 ~= nil and t1.Chess.key(v1351) == v1344 and v1351.drawOffer == -v1343.you
		end)

		if not v1349 then
			if v1350 == "cut" or v1350 == "busy" then
				Draw.answered = nil

				if v1350 == "cut" then
					t1._wake("draws")
				else
					t1._wakeIn("draws", 2)
				end

				return
			end

			v1350 = nil
		end

		local v1352 = v1350 and t1.Brain.white(v1350, v1348.turn == 1) * v1343.you or 0

		v1346 = t1.Draw.losing(v1350, v1352)
		s5 = v1350 and string.format("Eval %+.1f", v1352 / 100) or "No Eval"
	end

	local v1353 = t1._roll(t12.DrawDelay) - (os.clock() - now)

	if v1353 > 0.05 then
		Draw.text = "[THINKING] Draw Offer | " .. (v1346 and "Accept" or "Decline") .. " In " .. t1._timerTag("draws") .. ", " .. s5

		if not t1._pause("draws", v1353, function()
			return t1.Running
		end) then
			return
		end
	end

	local v1354 = t1.Chess.live(t1.G.game())

	if not t12.AutoDraws or not v1354 or v1354.id ~= v1343.id or v1354.drawOffer ~= -v1343.you then
		Draw.answered = nil
		t1._wake("draws")

		return
	end

	local v1355 = t1.G.app()

	if not v1355 or not t1.call(v1355.respondDraw, v1346) then
		Draw.answered = nil
		Draw.text = "[RETRYING] Draw Answer | Game Not Ready"
		t1._wakeIn("draws", 2)

		return
	end

	if not v1346 then
		t1.G._drawOffer[v1343.session.id or v1343.session] = nil
		pcall(function()
			t1._sig:Fire("drawAnswered")
		end)
	end

	local id = v1343.id

	if t1._waitFor({ t1._sig.Event }, function()
		local v1357 = t1.G.game()

		return type(v1357) ~= "table" or v1357.id ~= id or v1357.over ~= nil or v1357.drawOffer ~= -v1343.you
	end, 3) then
		Draw.last = (v1346 and "[ACCEPTED] Draw | " or "[DECLINED] Draw | ") .. s5
	else
		Draw.answered = nil
		Draw.last = "[RETRYING] Draw Answer | No Echo"
		t1._wakeIn("draws", t1._rng:NextNumber(1, 3))
	end

	Draw.text = Draw.last
end
t1.Draw.status = function()
	return t1.Draw.text or t1.Chess.idle()
end
t1.Hint = {}
t1.Hint.draw = function(p344, p345, p346, p347)
	local v1358, v1359 = t1.call(p346.showHint, p346, p347)

	if not v1358 or v1359 == false then
		return false
	end

	p344.arrow = type(p346.arrows) == "table" and p346.arrows.hint or nil

	if p345.shown then
		p345.shown = nil
		p345.arrow = nil
		p345.lost = true
		p345.text = "[WAITING] Awaiting Board | " .. p344.label .. " Arrow"
		t1._wake("status")
	end

	return true
end
t1.Hint.clear = function(p348, p349, p350)
	if p348.arrow and type(p349) == "table" and type(p349.arrows) == "table" and rawequal(p349.arrows.hint, p348.arrow) then
		p349.arrows.hint = nil
		t1.call(p349.renderArrows, p349)

		if p350 and p350.lost then
			p350.lost = nil
			t1._wake(p350.worker)
		end
	end

	p348.shown = nil
	p348.arrow = nil
end
t1.Assist = {
	text = nil,
	label = "Game",
	worker = "assist"
}
t1.Assist.clear = function()
	t1.Hint.clear(t1.Assist, t1.G.board(), t1.PzAssist)
end
t1.Assist.run = function()
	local Assist = t1.Assist
	local v1361 = t1.Chess.live(t1.G.game())

	if t12.MoveAssist then
		if v1361 and t1._listHas(t12.AssistGames, t1.Chess.kind(v1361)) and not t1.Play.wanted(v1361) then
			local v1362 = t1.Chess.position(v1361)

			if not v1362 or v1362.turn ~= v1361.you then
				t1.Assist.clear()
				Assist.text = "[WAITING] Awaiting Turn"

				return
			end

			local v1363 = t1.Chess.key(v1361)

			if Assist.shown == v1363 then
				return
			end

			Assist.text = "[THINKING] Move " .. t1.Chess.moveNo(v1361) .. " | Searching"
			t1._wake("status")

			local v1364, v1365 = t1.call(t1.G.mod("Engine").legalMoves, v1362)

			if not v1364 then
				return
			end

			local function v1366()
				local v1367 = t1.Chess.live(t1.G.game())
				local v1368 = t12.MoveAssist and v1367 ~= nil and t1.Chess.key(v1367) == v1363

				return v1368 and not t1.Play.wanted(v1367)
			end

			local v1369 = t1._roll(t12.AssistThink) / 1000
			local v1370, v1371 = t1.Fish.best(t1.Brain.fen(v1362), v1369, v1366)
			local v1372 = v1370 ~= nil

			if not v1372 then
				v1370, v1371 = t1.Brain.best(t1.Brain.fen(v1362), v1369, nil, v1366)
			end

			if v1371 == "cut" or not v1366() then
				t1._wake("assist")

				return
			end

			if v1371 == "busy" then
				Assist.text = "[WAITING] Awaiting Engine"
				t1._wakeIn("assist", 2)

				return
			end

			local v1373 = t1.Brain.gameMove(v1362, v1370, v1365)
			local v1374 = t1.G.board()

			if v1373 and v1374 and t1.Hint.draw(Assist, t1.PzAssist, v1374, v1373) then
				Assist.shown = v1363
				Assist.text = "[SHOWN] Move " .. t1.Chess.moveNo(v1361) .. " | " .. t1.Brain.san(v1362, v1373, v1365) .. (v1372 and ", ROCHESS" or "")
			else
				Assist.text = "[MISSED] Move " .. t1.Chess.moveNo(v1361) .. " | No Engine Move"
			end

			t1._wake("status")

			return
		end
	end

	t1.Assist.clear()
	Assist.text = t12.MoveAssist and v1361 and t1.Play.wanted(v1361) and "[WAITING] Awaiting Turn | Auto Play Is Moving" or nil
end
t1.Assist.status = function()
	local text = t1.PzAssist.text
	local text2 = t1.Assist.text

	if text and not text:find("^%[WAITING%]") and (not text2 or text2:find("^%[WAITING%]")) then
		return text
	end

	return t1.Assist.text or t1.Chess.idle()
end
t1.Eval = {
	text = nil
}
t1.Eval.hide = function()
	local v1377 = t1.G.board()

	if t1.Eval.shown and v1377 then
		t1.call(v1377.setEval, v1377, nil)
	end

	t1.Eval.shown = nil
end
t1.Eval.run = function()
	local Eval = t1.Eval
	local v1379 = t1.Chess.live(t1.G.game())

	if not t12.EvalBar or not v1379 then
		t1.Eval.hide()
		Eval.text = nil

		return
	end

	local v1380 = t1.Chess.key(v1379)

	if Eval.shown == v1380 then
		return
	end

	local v1381 = t1.Chess.position(v1379)

	if not v1381 then
		return
	end

	local function v1382()
		local v1383 = t1.Chess.live(t1.G.game())

		return t12.EvalBar and v1383 ~= nil and t1.Chess.key(v1383) == v1380
	end

	local v1384, v1385 = t1.Brain.best(t1.Brain.fen(v1381), t1._roll(t12.EvalThink) / 1000, nil, v1382)

	if v1385 == "cut" or not v1382() then
		t1._wake("eval")

		return
	end

	if v1385 == "busy" then
		Eval.text = "[WAITING] Awaiting Engine"
		t1._wakeIn("eval", 2)

		return
	end

	local v1386 = t1.G.board()
	local v1387 = v1384 and t1.Brain.white(v1385, v1381.turn == 1)

	if v1387 and v1386 and t1.call(v1386.setEval, v1386, v1387) then
		Eval.shown = v1380

		if math.abs(v1387) >= 99000 then
			Eval.text = "[SHOWN] Eval | Mate For " .. (v1387 > 0 and "White" or "Black")
		else
			Eval.text = string.format("[SHOWN] Eval | %+.1f", v1387 / 100)
		end
	else
		t1.Eval.hide()
		Eval.text = "[MISSED] Eval | No Engine Score"
	end

	t1._wake("status")
end
t1.Eval.status = function()
	return t1.Eval.text or t1.Chess.idle()
end
t1.Hist = {
	you = {},
	opp = {},
	mine = {},
	res = {
		hidden = {},
		games = {}
	},
	count = 0,
	MAX = 100,
	SIDES = {
		"YOU",
		"OPPONENT"
	},
	RESULTS = {
		"VICTORY",
		"LOSS"
	}
}
t1.Hist.sqName = function(p351)
	local v1388 = tonumber(p351) or 1

	return string.char(97 + (v1388 - 1) % 8) .. tostring((v1388 - 1) // 8 + 1)
end
t1.Hist.add = function(p352, p353)
	table.insert(p352, 1, p353)

	while t1.Hist.MAX < #p352 do
		table.remove(p352)
	end
end
t1.Hist.result = function(p354)
	local over = type(p354.over) == "table" and p354.over

	over = over or nil

	if not over then
		return nil
	end

	local v1390 = tostring(over.result or "")
	local s6 = "Over"

	if v1390 == "1/2-1/2" then
		s6 = "Draw"
	elseif v1390 == "*" then
		s6 = "Aborted"
	elseif v1390 == "1-0" or v1390 == "0-1" then
		s6 = v1390 == "1-0" == (p354.you == 1) and "Win" or "Loss"
	end

	local v1392 = t1._title(over.reason or "")

	return s6, v1392 ~= "" and v1392 or "Game Over"
end

do
	t1.Hist.ingest = function(p355)
		local _
		local state = 1
		local v1397, Hist, Engine, v1400, v1401, startTurn, startFull, moves, v1405, v1406, v1407, v1408, n59, v1410, v1411, v1412, v1413, v1414, v1415, v1416, startFull2, v1418, v1419, v1420, tostring_, v1422, v1423, v1424, v1425, auto, s7, v1428, v1429, v1430, startFull3, v1432, v1433, tostring_2, v1435, auto2, forIndex, forLimit, forStep, v1440, v1441, v1442, v1443, session, insert, games, n60, t113, result, name, tc, startFull4, v1453, v1454, tostring_3, v1456

		while true do
			if state <= 2 then
				if state == 1 then
					v1397 = p355

					if type(v1397) ~= "table" or v1397.you == nil or v1397.you == 0 or v1397.past or type(v1397.moves) ~= "table" then
						state = 115
					else
						state = 2
					end
				elseif state == 2 then
					Hist = t1.Hist

					if Hist.gameId == v1397.id then
						state = 24
					else
						state = 3
					end
				end
			elseif state <= 4 then
				if state == 3 then
					Engine = t1.G.mod("Engine")
					v1400 = nil

					if not Engine or v1397.start == nil then
						state = 23
					else
						state = 4
					end
				elseif state == 4 then
					local v1457

					v1457, v1401 = t1.call(Engine.deserialize, v1397.start)

					if v1457 and type(v1401) == "table" then
						state = 5
					else
						state = 6
					end
				end
			elseif state <= 6 then
				if state == 5 then
					v1400 = v1401
					state = 6
				elseif state == 6 then
					Hist.gameId = v1397.id
					Hist.count = 0
					Hist.mine = {}
					Hist.mineCount = 0
					Hist.ended = false
					Hist.lastResult = nil
					Hist.session = v1397.session
					startTurn = v1400

					if startTurn then
						state = 7
					else
						state = 8
					end
				end
			elseif state <= 8 then
				if state == 7 then
					startTurn = v1400.turn == -1
					state = 8
				elseif state == 8 then
					if startTurn then
						state = 9
					else
						state = 10
					end
				end
			elseif state <= 10 then
				if state == 9 then
					startTurn = -1
					state = 10
				elseif state == 10 then
					if startTurn then
						state = 12
					else
						state = 11
					end
				end
			elseif state <= 12 then
				if state == 11 then
					startTurn = 1
					state = 12
				elseif state == 12 then
					Hist.startTurn = startTurn
					startFull = v1400

					if startFull then
						state = 13
					else
						state = 14
					end
				end
			elseif state <= 14 then
				if state == 13 then
					startFull = tonumber(v1400.full)
					state = 14
				elseif state == 14 then
					if startFull then
						state = 16
					else
						state = 15
					end
				end
			elseif state <= 16 then
				if state == 15 then
					startFull = 1
					state = 16
				elseif state == 16 then
					Hist.startFull = startFull
					Hist.vs = t1.Chess.opponent(v1397)
					moves = v1397.moves
					v1405 = type(v1397.sans) == "table"

					if v1405 then
						state = 17
					else
						state = 18
					end
				end
			elseif state <= 18 then
				if state == 17 then
					v1405 = v1397.sans
					state = 18
				elseif state == 18 then
					if v1405 then
						state = 20
					else
						state = 19
					end
				end
			elseif state <= 20 then
				if state == 19 then
					v1405 = {}
					state = 20
				elseif state == 20 then
					if Hist.count > #moves then
						state = 21
					else
						state = 22
					end
				end
			elseif state <= 22 then
				if state == 21 then
					Hist.count = #moves
					state = 22
				elseif state == 22 then
					v1406 = false
					v1407 = Hist.count + 1
					v1408 = #moves
					n59 = 1
					v1410 = v1408 + 0
					v1411 = v1407 - n59
					state = 71
				end
			elseif state <= 24 then
				if state == 23 then
					Hist.gameId = v1397.id
					Hist.count = 0
					Hist.mine = {}
					Hist.mineCount = 0
					Hist.ended = false
					Hist.lastResult = nil
					Hist.session = v1397.session
					Hist.startTurn = 1
					Hist.startFull = 1
					Hist.vs = t1.Chess.opponent(v1397)
					state = 24
				elseif state == 24 then
					moves = v1397.moves
					v1405 = type(v1397.sans) == "table"

					if v1405 then
						state = 25
					else
						state = 26
					end
				end
			elseif state <= 26 then
				if state == 25 then
					v1405 = v1397.sans
					state = 26
				elseif state == 26 then
					if v1405 then
						state = 28
					else
						state = 27
					end
				end
			elseif state <= 28 then
				if state == 27 then
					v1405 = {}
					state = 28
				elseif state == 28 then
					if Hist.count > #moves then
						state = 29
					else
						state = 30
					end
				end
			elseif state <= 30 then
				if state == 29 then
					Hist.count = #moves
					state = 30
				elseif state == 30 then
					v1406 = false
					v1412 = Hist.count + 1
					v1413 = #moves
					state = 31
				end
			elseif state <= 32 then
				if state == 31 then
					if v1412 <= v1413 then
						state = 32
					else
						state = 73
					end
				elseif state == 32 then
					v1414 = v1412
					state = 35
				end
			elseif state <= 34 then
				if state == 33 then
					if v1412 >= v1413 then
						state = 34
					else
						state = 73
					end
				elseif state == 34 then
					v1414 = v1412
					state = 35
				end
			elseif state <= 36 then
				if state == 35 then
					v1415 = tostring(moves[v1414])
					v1416 = v1414 % 2 == 1

					if v1416 then
						state = 36
					else
						state = 37
					end
				elseif state == 36 then
					v1416 = Hist.startTurn
					state = 37
				end
			elseif state <= 38 then
				if state == 37 then
					if v1416 then
						state = 39
					else
						state = 38
					end
				elseif state == 38 then
					v1416 = -Hist.startTurn
					state = 39
				end
			elseif state <= 40 then
				if state == 39 then
					startFull2 = Hist.startFull
					v1418 = v1414 - 1
					v1419 = Hist.startTurn == -1

					if v1419 then
						state = 40
					else
						state = 41
					end
				elseif state == 40 then
					v1419 = 1
					state = 41
				end
			elseif state <= 42 then
				if state == 41 then
					if v1419 then
						state = 43
					else
						state = 42
					end
				elseif state == 42 then
					v1419 = 0
					state = 43
				end
			elseif state <= 44 then
				if state == 43 then
					v1420 = startFull2 + (v1418 + v1419) // 2
					tostring_ = tostring
					v1422 = v1405[v1414]

					if v1422 then
						state = 45
					else
						state = 44
					end
				elseif state == 44 then
					v1422 = v1415
					state = 45
				end
			elseif state <= 46 then
				if state == 45 then
					v1423 = tostring_(v1422)
					v1424 = v1415:sub(1, 2) .. "-" .. v1415:sub(3, 4)
					state = 46
				elseif state == 46 then
					v1425 = os.date("%H:%M:%S")

					if v1416 == v1397.you then
						state = 47
					else
						state = 49
					end
				end
			elseif state <= 48 then
				if state == 47 then
					auto = Hist.auto
					s7 = "Manual"

					if auto and auto.id == v1397.id and auto.uci == v1415:sub(1, 4) then
						state = 48
					else
						state = 68
					end
				elseif state == 48 then
					s7 = "Auto Play (" .. tostring(auto.source) .. ")"
					Hist.auto = nil
					state = 68
				end
			elseif state <= 50 then
				if state == 49 then
					t1.Hist.add(Hist.opp, table.concat({
						v1425,
						"Move " .. v1420,
						v1423,
						v1424,
						Hist.vs
					}, " | "))
					v1406 = true
					v1411 += n59

					if n59 <= 0 then
						state = 52
					else
						state = 50
					end
				elseif state == 50 then
					if v1411 <= v1410 then
						state = 51
					else
						state = 73
					end
				end
			elseif state <= 52 then
				if state == 51 then
					v1428 = v1411
					state = 54
				elseif state == 52 then
					if v1411 >= v1410 then
						state = 53
					else
						state = 73
					end
				end
			elseif state <= 54 then
				if state == 53 then
					v1428 = v1411
					state = 54
				elseif state == 54 then
					v1429 = tostring(moves[v1428])
					v1430 = v1428 % 2 == 1

					if v1430 then
						state = 55
					else
						state = 56
					end
				end
			elseif state <= 56 then
				if state == 55 then
					v1430 = Hist.startTurn
					state = 56
				elseif state == 56 then
					if v1430 then
						state = 58
					else
						state = 57
					end
				end
			elseif state <= 58 then
				if state == 57 then
					v1430 = -Hist.startTurn
					state = 58
				elseif state == 58 then
					startFull3 = Hist.startFull
					v1432 = v1428 - 1
					v1433 = Hist.startTurn == -1

					if v1433 then
						state = 59
					else
						state = 60
					end
				end
			elseif state <= 60 then
				if state == 59 then
					v1433 = 1
					state = 60
				elseif state == 60 then
					if v1433 then
						state = 62
					else
						state = 61
					end
				end
			elseif state <= 62 then
				if state == 61 then
					v1433 = 0
					state = 62
				elseif state == 62 then
					v1420 = startFull3 + (v1432 + v1433) // 2
					tostring_2 = tostring
					v1435 = v1405[v1428]

					if v1435 then
						state = 64
					else
						state = 63
					end
				end
			elseif state <= 64 then
				if state == 63 then
					v1435 = v1429
					state = 64
				elseif state == 64 then
					v1423 = tostring_2(v1435)
					v1424 = v1429:sub(1, 2) .. "-" .. v1429:sub(3, 4)
					v1425 = os.date("%H:%M:%S")

					if v1430 == v1397.you then
						state = 65
					else
						state = 49
					end
				end
			elseif state <= 66 then
				if state == 65 then
					auto2 = Hist.auto
					s7 = "Manual"

					if auto2 and auto2.id == v1397.id and auto2.uci == v1429:sub(1, 4) then
						state = 66
					else
						state = 67
					end
				elseif state == 66 then
					s7 = "Auto Play (" .. tostring(auto2.source) .. ")"
					Hist.auto = nil
					state = 67
				end
			elseif state <= 68 then
				if state == 67 then
					state = 68
				elseif state == 68 then
					Hist.mineCount += 1
					table.insert(Hist.mine, 1, {
						no = v1420,
						san = v1423,
						source = s7
					})

					if #Hist.mine > 6 then
						state = 69
					else
						state = 70
					end
				end
			elseif state <= 70 then
				if state == 69 then
					table.remove(Hist.mine)
					state = 70
				elseif state == 70 then
					t1.Hist.add(Hist.you, table.concat({
						v1425,
						"Move " .. v1420,
						v1423,
						v1424,
						s7,
						"vs " .. Hist.vs
					}, " | "))
					v1406 = true
					state = 71
				end
			elseif state <= 72 then
				if state == 71 then
					forIndex, forLimit, forStep = v1407, v1408, 1

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v1440 = forIndex
						state = 104
					else
						state = 73
					end
				elseif state == 72 then
					forIndex += forStep

					if forStep > 0 and forIndex <= forLimit or forStep <= 0 and forIndex >= forLimit then
						v1440 = forIndex
						state = 104
					else
						state = 73
					end
				end
			elseif state <= 74 then
				if state == 73 then
					Hist.count = #moves

					if v1397.over == nil or Hist.ended then
						state = 100
					else
						state = 74
					end
				elseif state == 74 then
					Hist.ended = true
					v1441, v1442 = t1.Hist.result(v1397)

					if v1441 then
						state = 75
					else
						state = 100
					end
				end
			elseif state <= 76 then
				if state == 75 then
					local concat = table.concat
					local t114 = {
						os.date("%H:%M:%S"),
						"Game End",
						v1441,
						v1442,
						"vs " .. Hist.vs
					}
					local v1462 = concat(t114, " | ")

					t1.Hist.add(Hist.you, v1462)
					t1.Hist.add(Hist.opp, v1462)
					Hist.lastResult = v1441
					v1406 = true
					v1443 = t1.Chess.oppSeat(v1397)

					if v1443 then
						state = 77
					else
						state = 76
					end
				elseif state == 76 then
					v1443 = {}
					state = 77
				end
			elseif state <= 78 then
				if state == 77 then
					session = v1397.session

					if session then
						state = 78
					else
						state = 79
					end
				elseif state == 78 then
					session = v1397.session.tc
					state = 79
				end
			elseif state <= 80 then
				if state == 79 then
					insert = table.insert
					games = t1.Hist.res.games
					n60 = 1
					t113 = {
						id = v1397.id,
						at = os.time()
					}
					result = v1441 == "Win"

					if result then
						state = 80
					else
						state = 81
					end
				elseif state == 80 then
					result = "win"
					state = 81
				end
			elseif state <= 82 then
				if state == 81 then
					if result then
						state = 84
					else
						state = 82
					end
				elseif state == 82 then
					result = v1441 == "Loss"

					if result then
						state = 83
					else
						state = 84
					end
				end
			elseif state <= 84 then
				if state == 83 then
					result = "loss"
					state = 84
				elseif state == 84 then
					if result then
						state = 86
					else
						state = 85
					end
				end
			elseif state <= 86 then
				if state == 85 then
					result = "draw"
					state = 86
				elseif state == 86 then
					t113.result = result
					t113.opp = v1443.name
					t113.oppRating = v1443.rating
					name = t1.Chess.vsBot(v1397)

					if name then
						state = 87
					else
						state = 89
					end
				end
			elseif state <= 88 then
				if state == 87 then
					name = v1443.name

					if name then
						state = 89
					else
						state = 88
					end
				elseif state == 88 then
					name = "Bot"
					state = 89
				end
			elseif state <= 90 then
				if state == 89 then
					if name then
						state = 91
					else
						state = 90
					end
				elseif state == 90 then
					name = nil
					state = 91
				end
			elseif state <= 92 then
				if state == 91 then
					t113.oppBot = name
					t113.reason = v1442
					t113.moves = #moves
					tc = type(session) == "table"

					if tc then
						state = 92
					else
						state = 93
					end
				elseif state == 92 then
					tc = session.id
					state = 93
				end
			elseif state <= 94 then
				if state == 93 then
					if tc then
						state = 95
					else
						state = 94
					end
				elseif state == 94 then
					tc = session
					state = 95
				end
			elseif state <= 96 then
				if state == 95 then
					t113.tc = tc
					insert(games, n60, t113)
					state = 96
				elseif state == 96 then
					if t1.Hist.MAX < #t1.Hist.res.games then
						state = 97
					else
						state = 98
					end
				end
			elseif state <= 98 then
				if state == 97 then
					table.remove(t1.Hist.res.games)
					state = 96
				elseif state == 98 then
					if t1.Hist.res.list then
						state = 99
					else
						state = 100
					end
				end
			elseif state <= 100 then
				if state == 99 then
					task.defer(t1.Hist.renderResults)
					state = 100
				elseif state == 100 then
					if v1406 then
						state = 101
					else
						state = 103
					end
				end
			elseif state <= 102 then
				if state == 101 then
					t1.Hist.refreshSoon()
					state = 102
				elseif state == 102 then
					return
				end
			elseif state <= 104 then
				if state == 103 then
					return
				elseif state == 104 then
					v1415 = tostring(moves[v1440])
					v1416 = v1440 % 2 == 1

					if v1416 then
						state = 105
					else
						state = 106
					end
				end
			elseif state <= 106 then
				if state == 105 then
					v1416 = Hist.startTurn
					state = 106
				elseif state == 106 then
					if v1416 then
						state = 108
					else
						state = 107
					end
				end
			elseif state <= 108 then
				if state == 107 then
					v1416 = -Hist.startTurn
					state = 108
				elseif state == 108 then
					startFull4 = Hist.startFull
					v1453 = v1440 - 1
					v1454 = Hist.startTurn == -1

					if v1454 then
						state = 109
					else
						state = 110
					end
				end
			elseif state <= 110 then
				if state == 109 then
					v1454 = 1
					state = 110
				elseif state == 110 then
					if v1454 then
						state = 112
					else
						state = 111
					end
				end
			elseif state <= 112 then
				if state == 111 then
					v1454 = 0
					state = 112
				elseif state == 112 then
					v1420 = startFull4 + (v1453 + v1454) // 2
					tostring_3 = tostring
					v1456 = v1405[v1440]

					if v1456 then
						state = 114
					else
						state = 113
					end
				end
			elseif state <= 114 then
				if state == 113 then
					v1456 = v1415
					state = 114
				elseif state == 114 then
					v1423 = tostring_3(v1456)
					v1424 = v1415:sub(1, 2) .. "-" .. v1415:sub(3, 4)
					state = 46
				end
			elseif state == 115 then
				return
			end
		end
	end
end

t1.Hist.playStatus = function()
	local Hist = t1.Hist

	if not Hist.gameId or not t1.Chess.live(t1.G.game()) then
		return t1.Chess.idle()
	end

	local t115 = { "[RECORDING] " .. Hist.mineCount .. " Moves | " .. tostring(Hist.vs) .. (Hist.ended and Hist.lastResult and " | " .. Hist.lastResult or "") }

	for _, v in ipairs(Hist.mine) do
		t115[#t115 + 1] = tostring(v.no) .. "). " .. v.san .. " | " .. v.source
	end

	return table.concat(t115, "\n")
end
t1.Hist.viewRows = function()
	return t12.MatchHistoryView == "OPPONENT" and t1.Hist.opp or t1.Hist.you
end
t1.Hist.status = function()
	local n61 = 0

	for _, v in ipairs(t1.Hist.viewRows()) do
		if not v:find(" | Game End | ", 1, true) then
			n61 += 1
		end
	end

	local v1470 = t1.Chess.live(t1.G.game()) ~= nil

	if not (n61 ~= 0 or v1470) then
		return t1.Chess.idle()
	end

	return (v1470 and "[RECORDING] " or "[RECORDED] ") .. n61 .. " Moves | " .. (t12.MatchHistoryView == "OPPONENT" and "Opponent" or "You")
end
t1.Hist.render = function()
	local Hist = t1.Hist

	if not Hist.list then
		return
	end

	Hist.renderAt = os.clock()

	local v1472 = t1.Hist.viewRows()
	local t116 = {}

	if t12.MatchHistoryPreview then
		local v1474 = math.min(t12.MatchHistoryAmount, #v1472)

		if t12.MatchHistoryOrder == "Oldest First" then
			for i = v1474, 1, -1 do
				t116[#t116 + 1] = v1472[i]
			end
		else
			for i = 1, v1474 do
				t116[#t116 + 1] = v1472[i]
			end
		end
	end

	local sig = table.concat(t116, "\n")

	if sig ~= Hist.sig then
		Hist.sig = sig
		pcall(function()
			Hist.list:SetItems(t116)
		end)

		return
	end
end

do
	t1.Hist.recent = function()
		return t1.Hist.res.games
	end
end

t1.Hist.resultKey = function(p356)
	return tostring(p356.id or "") .. ":" .. tostring(p356.at or "") .. ":" .. tostring(p356.opp or p356.oppBot or "")
end
t1.Hist.resultRow = function(p357)
	local opp = p357.opp or p357.oppBot
	local v1479 = tostring(opp or "Opponent") .. (p357.oppRating and " (" .. tostring(p357.oppRating) .. ")" or "")
	local t117 = {
		os.date("%H:%M:%S", tonumber(p357.at) or os.time()),
		p357.result == "win" and "Victory" or "Loss",
		tostring(p357.reason or "Game Over"),
		"vs " .. v1479
	}
	local v1484 = tonumber(p357.moves) or 0

	if v1484 > 0 then
		local v1485 = math.ceil(v1484 / 2)

		t117[#t117 + 1] = v1485 .. (v1485 == 1 and " Move" or " Moves")
	end

	t117[#t117 + 1] = (p357.tc and t1.G.tcLabel(tostring(p357.tc)) .. " " or "") .. (p357.oppBot ~= nil and "Bot Game" or "Online Game")

	return table.concat(t117, " | ")
end
t1.Hist.resultRows = function()
	local v1486 = t12.MatchResultsView == "LOSS" and "loss" or "win"
	local hidden = t1.Hist.res.hidden
	local t118 = {}
	local t119 = {}

	for _, v in ipairs(t1.Hist.recent()) do
		if type(v) == "table" and v.result == v1486 then
			local v1492 = t1.Hist.resultKey(v)

			if not hidden[v1492] then
				t118[#t118 + 1] = t1.Hist.resultRow(v)
				t119[#t119 + 1] = v1492
			end
		end
	end

	return t118, t119
end

do
	local function resultSource()
		local v1494 = t1.Hist.recent()
		local v1495 = type(v1494[1]) == "table" and t1.Hist.resultKey(v1494[1]) or ""

		return tostring(v1494) .. "#" .. #v1494 .. "#" .. v1495
	end

	t1.Hist.resultSource = resultSource
end

t1.Hist.resultStatus = function()
	local res = t1.Hist.res

	if res.list and res.src ~= t1.Hist.resultSource() then
		task.defer(t1.Hist.renderResults)
	end

	local n62 = 0
	local n63 = 0

	for _, v in ipairs(t1.Hist.recent()) do
		if type(v) == "table" and v.result == "win" then
			n62 += 1
		elseif type(v) == "table" and v.result == "loss" then
			n63 += 1
		end
	end

	if n62 + n63 == 0 then
		return "[WAITING] Awaiting Match | No Finished Games This Session"
	end

	return "[RECORDED] " .. n62 .. (n62 == 1 and " Victory, " or " Victories, ") .. n63 .. (n63 == 1 and " Loss" or " Losses") .. " | " .. (t12.MatchResultsView == "LOSS" and "Loss" or "Victory")
end
t1.Hist.clearResults = function()
	local _, v1502 = t1.Hist.resultRows()

	for _, v in ipairs(v1502) do
		t1.Hist.res.hidden[v] = true
	end

	t1.Hist.res.sig = nil
end

do
	local function renderResults()
		local res = t1.Hist.res

		if not res.list then
			return
		end

		res.src = t1.Hist.resultSource()

		local v1507 = t1.Hist.resultRows()
		local t120 = {}

		if t12.MatchResultsPreview then
			local v1509 = math.min(t12.MatchResultsAmount, #v1507)

			if t12.MatchResultsOrder == "Oldest First" then
				for i = v1509, 1, -1 do
					t120[#t120 + 1] = v1507[i]
				end
			else
				for i = 1, v1509 do
					t120[#t120 + 1] = v1507[i]
				end
			end
		end

		local sig = table.concat(t120, "\n")

		if sig == res.sig then
			return
		end

		res.sig = sig
		pcall(function()
			res.list:SetItems(t120)
		end)
		t1._wake("status")
	end

	t1.Hist.renderResults = renderResults
end

t1.Hist.refreshSoon = function()
	local Hist = t1.Hist

	if Hist.queued or not Hist.list then
		return
	end

	local v1514 = (Hist.renderAt or -1e9) + 0.75 - os.clock()

	if v1514 <= 0 then
		t1.Hist.render()

		return
	end

	Hist.queued = true

	local Generation = t1.Generation

	task.delay(v1514, function()
		Hist.queued = false

		if t1.Running and Generation == t1.Generation then
			t1.Hist.render()
		end
	end)
end
t1.Esp = {
	layer = nil,
	under = nil,
	groups = {}
}
t1.Esp.VALUE = {
	1,
	3,
	3,
	5,
	9,
	99
}
t1.Esp.PIECE = {
	"Pawn",
	"Knight",
	"Bishop",
	"Rook",
	"Queen",
	"King"
}
t1.Esp.ui = function(p358, p359, p360)
	local instance = Instance.new(p358)

	for k, v in pairs(p360) do
		instance[k] = v
	end

	instance.Parent = p359

	return instance
end

do
	t1.Esp.color = function(p361)
		for _, v in ipairs({
			t12[p361],
			t13[p361]
		}) do
			if type(v) == "table" and tonumber(v[1]) and tonumber(v[2]) and tonumber(v[3]) then
				return Color3.fromRGB(math.clamp(v[1], 0, 255), math.clamp(v[2], 0, 255), math.clamp(v[3], 0, 255))
			end
		end

		return Color3.fromRGB(255, 0, 0)
	end
end

t1.Esp.group = function(p362, p363, p364)
	local frame = type(p363) == "table" and p363.frame or nil

	if typeof(frame) ~= "Instance" or not frame.Parent then
		return nil
	end

	local layer = t1.Esp.layer

	if not layer or layer.Parent ~= frame or not t1.Esp.under or t1.Esp.under.Parent ~= frame then
		t1.Esp.destroy()
		layer = t1.Esp.ui("Frame", frame, {
			Name = "Marks",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 6
		})
		t1.Esp.under = t1.Esp.ui("Frame", frame, {
			Name = "MarksUnder",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 4
		})

		local Esp = t1.Esp

		t1.Esp.layer = layer
		Esp.groups = {}
	end

	local v1524 = p364 == "arrow"
	local worker = v1524 and p362.worker .. "|arrow" or p362.worker
	local v1526 = v1524 and t1.Esp.arrowsUnder(p362)

	if not v1526 then
		v1526 = (p362.z or 4) < 4
	end

	v1526 = v1526 and t1.Esp.under or layer

	local Frame = t1.Esp.groups[worker]

	if not Frame or Frame.Parent ~= v1526 then
		if Frame then
			pcall(function()
				Frame:Destroy()
			end)
		end

		Frame = t1.Esp.ui("Frame", v1526, {
			Name = v1524 and "Arrows" or "Marks",
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = v1524 and 4 or p362.z or 4
		})
		t1.Esp.groups[worker] = Frame
	end

	return Frame
end

do
	t1.Esp.arrowsUnder = function(p365)
		local layer = type(p365.flags) == "table" and p365.flags.layer or nil

		return layer ~= nil and t12[layer] == "Under Pieces"
	end
end

t1.Esp.rehint = function()
	local v1529 = t1.G.board()
	local hint = type(v1529) == "table" and type(v1529.arrows) == "table" and v1529.arrows.hint or nil

	if type(hint) ~= "table" or type(v1529.hintEsp) ~= "table" then
		return
	end

	local v1531 = t1.Esp.group(v1529.hintEsp, v1529, "arrow")

	if not v1531 then
		return
	end

	v1531:ClearAllChildren()
	t1.Esp.arrow(v1531, v1529, hint.from, hint.to, t1.G.HINT, 0.15, 1)
end
t1.Esp.clear = function(p366)
	for _, v in ipairs({
		p366.worker,
		p366.worker .. "|arrow"
	}) do
		local v1534 = t1.Esp.groups[v]

		if v1534 then
			pcall(function()
				v1534:ClearAllChildren()
			end)
		end
	end

	p366.key = nil
	p366.draw = nil
	p366.drawn = nil
end
t1.Esp.destroy = function()
	if t1.Esp.layer then
		pcall(function()
			t1.Esp.layer:Destroy()
		end)
	end

	if t1.Esp.under then
		pcall(function()
			t1.Esp.under:Destroy()
		end)
	end

	local Esp = t1.Esp
	local Esp2 = t1.Esp

	t1.Esp.layer = nil
	Esp.under = nil
	Esp2.groups = {}
end
t1.Esp.box = function(p367, p368, p369, p370, p371, p372, p373)
	local v1537, v1538 = t1.call(p368.cellPos, p368, p369)

	if not v1537 or typeof(v1538) ~= "UDim2" then
		return
	end

	local Frame = t1.Esp.ui("Frame", p367, {
		Position = v1538,
		Size = UDim2.fromScale(0.125, 0.125),
		BackgroundColor3 = p370,
		BackgroundTransparency = 1 - (1 - p371) * (p373 or 0.35),
		BorderSizePixel = 0,
		ZIndex = 4
	})

	if (p372 or 0) > 0 then
		t1.Esp.ui("UIStroke", Frame, {
			Color = p370,
			Transparency = p371,
			Thickness = p372,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		})
	end
end
t1.Esp.ghost = function(p374, p375, p376, p377, p378)
	local v1540, v1541 = t1.call(p375.cellPos, p375, p376)
	local Chess = t1.G.module("Chess", "Sprites")

	if not v1540 or typeof(v1541) ~= "UDim2" or type(Chess) ~= "table" then
		return
	end

	local ImageLabel = t1.Esp.ui("ImageLabel", p374, {
		Name = "Ghost",
		Position = v1541,
		Size = UDim2.fromScale(0.125, 0.125),
		BackgroundTransparency = 1,
		ZIndex = 5
	})

	if t1.call(Chess.applyPiece, ImageLabel, p377) then
		ImageLabel.ImageTransparency = p378

		return
	end

	ImageLabel:Destroy()
end
t1.Esp.text = function(p379)
	if t12.EspText and p379.textName and t1._listHas(t12.EspTextOn, p379.textName) then
		return {
			k = math.clamp(tonumber(t12.EspTextSize) or 1, 0.1, 1.9),
			t = math.clamp((tonumber(t12.EspTextTransparency) or 0) / 100, 0, 0.9),
			x = math.clamp((tonumber(t12.EspTextOffsetX) or 0) / 100, -1, 1),
			y = math.clamp((tonumber(t12.EspTextOffsetY) or 0) / 100, -1, 1),
			dark = math.clamp((tonumber(t12.EspTextOutline) or 30) / 100, 0, 1)
		}
	end

	return nil
end
t1.Esp.label = function(p380, p381, p382, p383, p384, p385)
	local v1544, v1545 = t1.call(p381.cellPos, p381, p382)

	if not v1544 or typeof(v1545) ~= "UDim2" or type(p383) ~= "string" then
		return
	end

	local v1546 = tonumber(p381.size) or 480

	t1.Esp.ui("UIStroke", t1.Esp.ui("TextLabel", p380, {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(v1545.X.Scale + 0.0625 + p385.x * 0.125, v1545.X.Offset, v1545.Y.Scale + 0.0625 - p385.y * 0.125, v1545.Y.Offset),
		Size = UDim2.fromScale(0.1175 * p385.k, 0.0425 * p385.k),
		BackgroundTransparency = 1,
		Text = p383,
		TextColor3 = p384,
		TextTransparency = p385.t,
		TextScaled = true,
		Font = Enum.Font.GothamBold,
		ZIndex = 8
	}), {
		Color = p384:Lerp(Color3.new(0, 0, 0), p385.dark),
		Transparency = p385.t,
		Thickness = math.max(1, math.floor(v1546 / 8 / 40 * p385.k + 0.5))
	})
end

do
	t1.Esp.words = function(p386, p387, p388, p389, p390, p391)
		local sq = p389.ghost and p389.ghost.sq or p389.arrow and p389.arrow.to or p389.target or p389.squares and p389.squares[2]

		if sq and p388.word then
			t1.Esp.label(p386, p387, sq, p388.word, p390, p391)
		end

		if p388.boxWord then
			local ipairs_ = ipairs
			local boxes = p389.boxes or {}

			for _, boxe in ipairs_(boxes) do
				if boxe ~= sq then
					t1.Esp.label(p386, p387, boxe, p388.boxWord, p390, p391)
				end
			end
		end

		local fills = p389.fills or {}

		for _, fill in ipairs(fills) do
			if fill.text then
				t1.Esp.label(p386, p387, fill.sq, fill.text, fill.col or p390, p391)
			end
		end
	end
end

t1.Esp.HEAD = "rbxassetid://123649495070536"
t1.Esp.SWEEP = math.rad(36)
t1.Esp.arrow = function(p392, p393, p394, p395, p396, p397, p398, p399)
	local v1555, v1556 = t1.call(p393.cellPos, p393, p394)
	local v1557, v1558 = t1.call(p393.cellPos, p393, p395)

	if not v1555 or not v1557 or typeof(v1556) ~= "UDim2" or typeof(v1558) ~= "UDim2" then
		return
	end

	local v1559 = v1556.X.Scale + 0.0625
	local v1560 = v1556.Y.Scale + 0.0625
	local v1561 = v1558.X.Scale + 0.0625 - v1559
	local v1562 = v1558.Y.Scale + 0.0625 - v1560
	local v1563 = math.sqrt(v1561 * v1561 + v1562 * v1562)

	if v1563 < 0.01 then
		return
	end

	local v1564 = v1561 / v1563
	local v1565 = v1562 / v1563
	local v1566 = 0.125 * math.clamp(p398 or 1, 0.5, 2)
	local v1567 = math.tan(t1.Esp.SWEEP)
	local v1568 = v1566 * 0.26
	local v1569 = v1568 * 0.45
	local v1570 = v1568 * 0.17
	local v1571 = v1568 / v1567
	local v1572 = v1568 / math.sin(2 * t1.Esp.SWEEP)
	local v1573 = v1563 + (p399 and -(0.0625 / math.max(math.abs(v1564), math.abs(v1565)) + v1570 + v1566 * 0.03) or v1566 * 0.1)
	local v1574 = math.max(v1566 * 0.2, v1571 + v1568 * 0.3 - v1573)
	local v1575 = v1573 + v1574
	local v1576 = 2 * v1568
	local v1577 = v1575 / 2 - v1574
	local HEAD = t1.Esp.HEAD
	local v1579 = p396:Lerp(Color3.new(0, 0, 0), 0.55)
	local v1580 = math.deg(math.atan2(v1562, v1561))

	local function v1581(p400, p401, p402, p403, p404, p405, p406, p407, p408)
		local v1582 = (p401 + p403) / 2
		local v1583 = (p402 + p404) / 2
		local v1584 = p405 - v1582
		local v1585 = p406 - v1583
		local v1586 = math.sqrt(v1584 * v1584 + v1585 * v1585)
		local v1587 = math.sqrt((p403 - p401) ^ 2 + (p404 - p402) ^ 2)

		if v1586 <= 0 or v1587 <= 0 then
			return
		end

		t1.Esp.ui("ImageLabel", p400, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale((v1582 + v1584 / 2) / v1575, (v1583 + v1585 / 2) / v1576),
			Size = UDim2.fromScale(v1586 / v1575, v1587 / v1576),
			Rotation = math.deg(math.atan2(v1585, v1584)),
			Image = HEAD,
			ImageColor3 = p407,
			BackgroundTransparency = 1,
			ZIndex = p408
		})
	end
	local function v1588(p409, p410, p411, p412, p413)
		local v1589 = p411[1] - p410[1]
		local v1590 = p411[2] - p410[2]
		local v1591 = math.sqrt(v1589 * v1589 + v1590 * v1590)

		if v1591 <= 0 then
			return
		end

		t1.Esp.ui("Frame", p409, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale((p410[1] + p411[1]) / 2 / v1575, (p410[2] + p411[2]) / 2 / v1576),
			Size = UDim2.fromScale(v1591 / v1575, 2 * v1570 / v1576),
			Rotation = math.deg(math.atan2(v1590, v1589)),
			BackgroundColor3 = p412,
			BorderSizePixel = 0,
			ZIndex = p413
		})
	end
	local function v1592(p414, p415, p416, p417)
		t1.Esp.ui("UICorner", t1.Esp.ui("Frame", p414, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(p415[1] / v1575, p415[2] / v1576),
			Size = UDim2.fromScale(2 * v1570 / v1575, 2 * v1570 / v1576),
			BackgroundColor3 = p416,
			BorderSizePixel = 0,
			ZIndex = p417
		}), {
			CornerRadius = UDim.new(0.5, 0)
		})
	end

	local t121 = {
		v1575,
		v1568
	}
	local t122 = {
		v1575 - v1571,
		0
	}
	local t123 = {
		v1575 - v1571,
		v1576
	}
	local t124 = {
		v1575 - v1572,
		v1568
	}
	local v1597 = v1575 - v1568 * 0.85
	local t125 = {
		0,
		v1568 - v1569
	}
	local t126 = {
		0,
		v1568 + v1569
	}
	local t127 = {
		v1597,
		v1568 - v1569
	}
	local t128 = {
		v1597,
		v1568 + v1569
	}

	local function v1602(p418, p419, p420, p421, p422)
		local Frame = t1.Esp.ui("Frame", p418, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(v1559 + v1564 * v1577 + p419, v1560 + v1565 * v1577 + p420),
			Size = UDim2.fromScale(v1575, v1576),
			Rotation = v1580,
			BackgroundTransparency = 1,
			ZIndex = 4
		})

		for _, v in ipairs({
			{
				t121,
				t122
			},
			{
				t122,
				t124
			},
			{
				t121,
				t123
			},
			{
				t123,
				t124
			},
			{
				t125,
				t127
			},
			{
				t126,
				t128
			},
			{
				t125,
				t126
			}
		}) do
			v1588(Frame, v[1], v[2], p422, 4)
		end

		for _, v in ipairs({
			t121,
			t122,
			t123,
			t125,
			t126
		}) do
			v1592(Frame, v, p422, 4)
		end

		v1581(Frame, v1575 - v1572, v1568 - v1572 * v1567, v1575 - v1572, v1568 + v1572 * v1567, v1575, v1568, p421, 5)
		v1581(Frame, v1575, v1568, t122[1], t122[2], t124[1], t124[2], p421, 6)
		v1581(Frame, v1575, v1568, t123[1], t123[2], t124[1], t124[2], p421, 6)
		t1.Esp.ui("Frame", Frame, {
			Position = UDim2.fromScale(0, (v1568 - v1569) / v1576),
			Size = UDim2.fromScale(v1597 / v1575, 2 * v1569 / v1576),
			BackgroundColor3 = p421,
			BorderSizePixel = 0,
			ZIndex = 6
		})
	end

	v1602(t1.Esp.ui("CanvasGroup", p392, {
		Name = "Arrow",
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		GroupTransparency = p397,
		ZIndex = 4
	}), 0, 0, p396, v1579)
end
t1.Esp.render = function(p423)
	local draw = p423.draw
	local v1609 = t1.G.board()

	if not draw or not v1609 then
		return
	end

	local v1610 = t1.Esp.group(p423, v1609)
	local v1611 = t1.Esp.group(p423, v1609, "arrow")

	if not v1610 or not v1611 then
		return
	end

	local v1612 = math.clamp(tonumber(t12[p423.flags.size]) or 1, 0.1, 1.9)
	local v1613 = math.clamp((tonumber(t12[p423.flags.tr]) or 20) / 100, 0, 0.9)
	local v1614 = t1.Esp.color(p423.flags.color)
	local v1615 = math.clamp((tonumber(t12[p423.flags.ghost]) or 55) / 100, 0, 0.95)
	local v1616 = math.clamp((tonumber(t12[p423.flags.arrow]) or 20) / 100, 0, 0.9)
	local v1617 = t1.Esp.text(p423)
	local drawn = table.concat({
		tostring(draw),
		tostring(v1609.flipped),
		v1612,
		v1613,
		v1615,
		v1616,
		v1614:ToHex(),
		v1617 and table.concat({
			v1617.k,
			v1617.t,
			v1617.x,
			v1617.y,
			v1617.dark
		}, ",") or "-"
	}, "|")

	if p423.drawn == drawn and p423.grp == v1610 and p423.agrp == v1611 then
		return
	end

	v1610:ClearAllChildren()
	v1611:ClearAllChildren()

	local v1619 = math.max(1, (tonumber(v1609.size) or 480) / 160) * v1612
	local fills = draw.fills or {}

	for _, fill in ipairs(fills) do
		t1.Esp.box(v1610, v1609, fill.sq, fill.col or v1614, v1613, fill.px and v1619 * fill.px or 0, fill.fill)
	end

	local boxes = draw.boxes or {}

	for _, boxe in ipairs(boxes) do
		t1.Esp.box(v1610, v1609, boxe, v1614, v1613, 0, 0.6)
	end

	local squares = draw.squares or {}

	for _, square in ipairs(squares) do
		t1.Esp.box(v1610, v1609, square, v1614, v1613, v1619 * 1.5)
	end

	if draw.arrow then
		t1.Esp.arrow(v1611, v1609, draw.arrow.from, draw.arrow.to, v1614, v1616, v1612, draw.ghost ~= nil)
	end

	if draw.ghost then
		t1.Esp.ghost(v1610, v1609, draw.ghost.sq, draw.ghost.piece, v1615)
	end

	if v1617 then
		t1.Esp.words(v1610, v1609, p423, draw, v1614, v1617)
	end

	p423.drawn = drawn
	p423.grp = v1610
	p423.agrp = v1611
end
t1.Esp.hanging = function(p424, p425)
	local Engine = t1.G.mod("Engine")

	if not Engine or type(p424) ~= "table" or type(p424.board) ~= "table" then
		return {}
	end

	local v1630, v1631 = t1.call(Engine.clone, p424)

	if not v1630 or type(v1631) ~= "table" then
		return {}
	end

	v1631.turn = -p425

	local v1632, v1633 = t1.call(Engine.pseudoMoves, v1631)

	if not v1632 or type(v1633) ~= "table" then
		return {}
	end

	local t129 = {}

	for _, v in ipairs(v1633) do
		local v1637 = tonumber(v1631.board[v.to]) or 0

		if v1637 ~= 0 and v1637 > 0 == (p425 > 0) and math.abs(v1637) ~= 6 then
			local v1638 = t1.Esp.VALUE[math.abs(tonumber(v1631.board[v.from]) or 0)] or 99

			if v1638 < (t129[v.to] or math.huge) then
				t129[v.to] = v1638
			end
		end
	end

	local t130 = {}

	for k, v in pairs(t129) do
		local v1642 = t1.Esp.VALUE[math.abs(tonumber(p424.board[k]) or 0)] or 0
		local v1643, v1644 = t1.call(Engine.isAttacked, p424, k, p425)

		if not v1643 or not v1644 or v < v1642 then
			t130[#t130 + 1] = k
		end
	end

	table.sort(t130)

	return t130
end
t1.Esp.evalText = function(p426)
	if type(p426) ~= "number" then
		return "?"
	end

	local v1645 = t1.Brain.white(p426, true)

	if math.abs(v1645) >= 99000 then
		return (v1645 > 0 and "M" or "-M") .. math.max(1, math.ceil((100000 - math.abs(v1645)) / 2))
	end

	return string.format("%+.1f", v1645 / 100)
end
t1.Esp.passFen = function(p427)
	if type(p427) ~= "string" then
		return nil
	end

	local v1646 = string.split(p427, " ")

	if #v1646 < 4 then
		return nil
	end

	v1646[2] = v1646[2] == "w" and "b" or "w"
	v1646[4] = "-"

	return table.concat(v1646, " ")
end
t1.Esp.move = function(p428)
	if type(p428) ~= "string" or #p428 < 4 then
		return nil
	end

	local function v1647(p429)
		local v1648 = p429:byte(1) - 96
		local v1649 = tonumber(p429:sub(2, 2))

		if v1648 and v1649 and v1648 >= 1 and v1648 <= 8 and v1649 >= 1 and v1649 <= 8 then
			return (v1649 - 1) * 8 + v1648
		end

		return nil
	end

	local v1650 = v1647(p428:sub(1, 2))
	local v1651 = v1647(p428:sub(3, 4))
	local v1652 = ({
		n = 2,
		b = 3,
		r = 4,
		q = 5
	})[p428:sub(5, 5)] or 0
	local v1653 = v1650 and v1651 and {
		from = v1650,
		to = v1651,
		promo = v1652
	} or nil

	return v1653
end
t1.Esp.piece = function(p430, p431)
	local v1654 = tonumber(p430.board[p431.from]) or 0
	local v1655 = tonumber(p431.promo) or 0
	local v1656 = v1655 ~= 0 and v1654 ~= 0

	if v1656 then
		v1656 = v1655 * (v1654 > 0 and 1 or -1)
	end

	return v1656 or v1654
end
t1.Esp.game = function()
	return t1.Chess.live(t1.G.game())
end
t1.Esp.think = function(p432, p433)
	return t1.Play.budget(t1.Chess.clock(p432, p432.you, p433.turn), t1.Chess.key(p432), p433)
end

do
	t1.Esp.gate = function(p434, p435, p436, p437, p438)
		local v1657 = t1.Esp.game()

		if not p435 or not v1657 then
			t1.Esp.clear(p434)
			p434.text = nil

			return nil
		end

		if not t1._listHas(p436, t1.Chess.kind(v1657)) then
			t1.Esp.clear(p434)
			p434.text = "[WAITING] Awaiting Match | " .. t1.Chess.kind(v1657) .. " Not Selected"

			return nil
		end

		if type(p437) == "table" and #p437 ~= 0 then
			return v1657
		end

		t1.Esp.clear(p434)
		p434.text = "[WAITING] Awaiting Selection | " .. (p438 or "Marks")

		return nil
	end
end

t1.BestEsp = {
	text = nil,
	worker = "bestesp",
	textName = "Best Move ESP",
	word = "Best",
	boxWord = "Win",
	flags = {
		color = "BestEspColor",
		size = "BestEspSize",
		tr = "BestEspTransparency",
		ghost = "BestEspGhostTransparency",
		arrow = "BestEspArrowTransparency",
		layer = "BestEspArrowLayer"
	}
}
t1.BestEsp.run = function()
	local BestEsp = t1.BestEsp
	local v1659 = t1.Esp.gate(BestEsp, t12.BestEsp, t12.BestEspGames, t12.BestEspMarks)

	if not v1659 then
		return
	end

	local v1660 = t1.Chess.position(v1659)

	if not v1660 or v1660.turn ~= v1659.you then
		t1.Esp.clear(BestEsp)
		BestEsp.text = v1660 and "[WAITING] Awaiting Turn | " .. t1.Chess.opponent(v1659) .. " To Move" or "[WAITING] Awaiting Board"

		return
	end

	local v1661 = t1.Chess.key(v1659)
	local key = v1661 .. "|" .. table.concat(t12.BestEspMarks, ",")

	if BestEsp.key == key then
		t1.Esp.render(BestEsp)

		return
	end

	BestEsp.text = "[THINKING] Move " .. t1.Chess.moveNo(v1659) .. " | Searching"
	t1._wake("status")

	local v1663, v1664 = t1.call(t1.G.mod("Engine").legalMoves, v1660)

	if not v1663 then
		return
	end

	local function v1665()
		local v1666 = t1.Esp.game()

		return t12.BestEsp and v1666 ~= nil and t1.Chess.key(v1666) == v1661
	end

	local v1667, v1668 = t1.Esp.think(v1659, v1660)
	local v1669, v1670 = t1.Fish.best(t1.Brain.fen(v1660), v1667, v1665)
	local v1671 = v1669 ~= nil

	if not v1671 then
		v1669, v1670 = t1.Brain.best(t1.Brain.fen(v1660), v1667, nil, v1665, nil, v1668)
	end

	if v1670 == "cut" or not v1665() then
		t1._wake("bestesp")

		return
	end

	if v1670 == "busy" then
		BestEsp.text = "[WAITING] Awaiting Engine"
		t1._wakeIn("bestesp", 2)

		return
	end

	local v1672 = t1._set(t12.BestEspMarks)
	local v1673 = t1.Brain.gameMove(v1660, v1669, v1664)
	local draw = {
		squares = {},
		boxes = {}
	}
	local t131 = { "[SHOWN] Move " .. t1.Chess.moveNo(v1659) }

	if v1673 then
		local v1676 = t1.Esp.evalText(v1670)

		t131[#t131 + 1] = t1.Brain.san(v1660, v1673, v1664)
		t131[#t131 + 1] = v1676

		if v1671 then
			t131[#t131 + 1] = "RoChess"
		end

		if v1672["Ghost Piece"] then
			draw.ghost = {
				sq = v1673.to,
				piece = t1.Esp.piece(v1660, v1673)
			}
		end

		if v1672.Squares then
			draw.squares = {
				v1673.from,
				v1673.to
			}
		end

		if v1672.Arrow then
			draw.arrow = {
				from = v1673.from,
				to = v1673.to
			}
		end
	else
		t131[#t131 + 1] = "No Engine Move"
	end

	if v1672["Winnable Pieces"] then
		draw.boxes = t1.Esp.hanging(v1660, -v1659.you)
		t131[#t131 + 1] = #draw.boxes .. " Winnable"
	end

	BestEsp.key = key
	BestEsp.draw = draw
	t1.Esp.render(BestEsp)
	BestEsp.text = t131[1] .. " | " .. table.concat(t131, ", ", 2)
	t1._wake("status")
end

do
	t1.BestEsp.status = function()
		return t1.BestEsp.text or t1.Chess.idle()
	end
end

t1.ThreatEsp = {
	text = nil,
	worker = "threatesp",
	textName = "Threat ESP",
	word = "Threat",
	boxWord = "Hanging",
	flags = {
		color = "ThreatEspColor",
		size = "ThreatEspSize",
		tr = "ThreatEspTransparency",
		ghost = "ThreatEspGhostTransparency",
		arrow = "ThreatEspArrowTransparency",
		layer = "ThreatEspArrowLayer"
	}
}
t1.ThreatEsp.run = function()
	local ThreatEsp = t1.ThreatEsp
	local v1678 = t1.Esp.gate(ThreatEsp, t12.ThreatEsp, t12.ThreatEspGames, t12.ThreatEspMarks)

	if not v1678 then
		return
	end

	local v1679 = t1.Chess.position(v1678)

	if not v1679 then
		t1.Esp.clear(ThreatEsp)
		ThreatEsp.text = "[WAITING] Awaiting Board"

		return
	end

	local v1680 = t1.Chess.key(v1678)
	local key = v1680 .. "|" .. table.concat(t12.ThreatEspMarks, ",")

	if ThreatEsp.key == key then
		t1.Esp.render(ThreatEsp)

		return
	end

	local Engine = t1.G.mod("Engine")
	local v1683 = t1._set(t12.ThreatEspMarks)
	local you = v1678.you
	local draw = {
		squares = {},
		boxes = {}
	}

	if v1683["Hanging Pieces"] then
		draw.boxes = t1.Esp.hanging(v1679, you)
	end

	local v1686
	local s8

	if v1683.Arrow or v1683["Ghost Piece"] or v1683.Squares then
		local v1688 = t1.Brain.fen(v1679)

		if v1679.turn == you then
			local v1689, v1690 = t1.call(Engine.inCheck, v1679, you)

			if v1689 and v1690 then
				s8 = "In Check"
			end

			v1688 = v1689 and not v1690 and t1.Esp.passFen(v1688) or nil
		end

		if v1688 then
			ThreatEsp.draw = {
				boxes = draw.boxes
			}
			t1.Esp.render(ThreatEsp)
			ThreatEsp.text = "[THINKING] Move " .. t1.Chess.moveNo(v1678) .. " | Reading Threats"
			t1._wake("status")

			local function v1691()
				local v1692 = t1.Esp.game()

				return t12.ThreatEsp and v1692 ~= nil and t1.Chess.key(v1692) == v1680
			end

			local v1693, v1694 = t1.Esp.think(v1678, v1679)
			local v1695, v1696 = t1.Fish.best(v1688, v1693, v1691)

			if not v1695 then
				v1695, v1696 = t1.Brain.best(v1688, v1693, nil, v1691, nil, v1694)
			end

			if v1696 == "cut" or not v1691() then
				t1._wake("threatesp")

				return
			end

			if v1696 == "busy" then
				ThreatEsp.text = "[WAITING] Awaiting Engine"
				t1._wakeIn("threatesp", 2)

				return
			end

			v1686 = t1.Esp.move(v1695)
			s8 = s8 or not v1686 and "None Found" or nil
		end
	end

	local t132 = {}

	if v1686 then
		if v1683["Ghost Piece"] then
			draw.ghost = {
				sq = v1686.to,
				piece = t1.Esp.piece(v1679, v1686)
			}
		end

		if v1683.Squares then
			draw.squares = {
				v1686.from,
				v1686.to
			}
		end

		if v1683.Arrow then
			draw.arrow = {
				from = v1686.from,
				to = v1686.to
			}
		end

		local v1698 = t1.Esp.PIECE[math.abs(tonumber(v1679.board[v1686.from]) or 0)] or "Piece"
		local v1699 = t1.Esp.PIECE[math.abs(tonumber(v1679.board[v1686.to]) or 0)]

		t132[1] = "[SHOWN] Threat | " .. v1698 .. " " .. t1.Hist.sqName(v1686.from) .. "-" .. t1.Hist.sqName(v1686.to) .. (v1699 and " Takes " .. v1699 or "")
	elseif s8 then
		t132[1] = "[SHOWN] Threat | " .. s8
	else
		t132[1] = "[SHOWN] Hanging Pieces"
	end

	if v1683["Hanging Pieces"] then
		t132[#t132 + 1] = #draw.boxes .. " Hanging"
	end

	ThreatEsp.key = key
	ThreatEsp.draw = draw
	t1.Esp.render(ThreatEsp)
	ThreatEsp.text = table.concat(t132, ", ")
	t1._wake("status")
end

do
	t1.ThreatEsp.status = function()
		return t1.ThreatEsp.text or t1.Chess.idle()
	end
end

t1.AutoEsp = {
	text = nil,
	worker = "autoesp",
	textName = "Auto Play ESP",
	word = "Auto Play",
	flags = {
		color = "AutoEspColor",
		size = "AutoEspSize",
		tr = "AutoEspTransparency",
		ghost = "AutoEspGhostTransparency",
		arrow = "AutoEspArrowTransparency",
		layer = "AutoEspArrowLayer"
	}
}
t1.AutoEsp.run = function()
	local AutoEsp = t1.AutoEsp
	local v1701 = t1.Esp.gate(AutoEsp, t12.AutoEsp, t12.AutoEspGames, t12.AutoEspMarks)

	if not v1701 then
		return
	end

	if not t1.Play.wanted(v1701) then
		t1.Esp.clear(AutoEsp)
		AutoEsp.text = "[WAITING] Awaiting Toggle | Auto Play"

		return
	end

	local v1702 = t1.Chess.key(v1701)
	local planned = t1.Play.planned

	if not planned or planned.key ~= v1702 then
		t1.Esp.clear(AutoEsp)

		local v1704 = t1.Chess.position(v1701)

		if not v1704 or v1704.turn == v1701.you then
			AutoEsp.text = "[THINKING] Move " .. t1.Chess.moveNo(v1701) .. " | Auto Play Is Choosing"
		else
			AutoEsp.text = "[WAITING] Awaiting Turn | " .. t1.Chess.opponent(v1701) .. " To Move"
		end

		return
	end

	local key = v1702 .. "|" .. table.concat(t12.AutoEspMarks, ",")

	if AutoEsp.key == key then
		t1.Esp.render(AutoEsp)

		return
	end

	local v1706 = t1._set(t12.AutoEspMarks)
	local draw = {}

	if v1706["Ghost Piece"] then
		draw.ghost = {
			sq = planned.move.to,
			piece = planned.piece
		}
	end

	if v1706.Squares then
		draw.squares = {
			planned.move.from,
			planned.move.to
		}
	end

	if v1706.Arrow then
		draw.arrow = {
			from = planned.move.from,
			to = planned.move.to
		}
	end

	AutoEsp.key = key
	AutoEsp.draw = draw
	t1.Esp.render(AutoEsp)
	AutoEsp.text = "[SHOWN] Move " .. t1.Chess.moveNo(v1701) .. " | " .. planned.san .. " (" .. tostring(planned.source or "Auto Play") .. ")"
	t1._wake("status")
end
t1.AutoEsp.status = function()
	return t1.AutoEsp.text or t1.Chess.idle()
end
t1.PlayAssist = {
	text = nil,
	worker = "playassist",
	textName = "Play Assist",
	word = "Play Assist",
	pick = nil,
	flags = {
		color = "PlayAssistColor",
		size = "PlayAssistSize",
		tr = "PlayAssistTransparency",
		ghost = "PlayAssistGhostTransparency",
		arrow = "PlayAssistArrowTransparency",
		layer = "PlayAssistArrowLayer"
	}
}
t1.PlayAssist.engineTag = function(p439)
	return table.concat({
		p439,
		tostring(t12.EngineMode),
		t1.Fish.level(),
		tostring(t12.TargetRating),
		tostring(t1._listHas(t12.PlayActions, "Opening Book"))
	}, "|")
end

do
	t1.PlayAssist.pick = function(p440, p441, p442, p443, p444)
		if #p442 == 1 then
			return p442[1], "Only Move"
		end

		local v1708 = t12.EngineMode == "Match Rating"

		if v1708 or t12.EngineMode ~= "RoChess" and t1._listHas(t12.PlayActions, "Opening Book") then
			local v1709 = t1.Play.book(p440, p441, p442)

			if v1709 then
				return v1709, "Book"
			end
		end

		local v1710 = t1.Chess.clock(p440, p440.you, p441.turn)
		local v1711, v1712 = t1.Play.budget(v1710, p443, p441)
		local v1713 = v1708 and t1.Play.who() or nil

		if v1713 and not v1713.beyond then
			v1711 = math.max(0.1, math.min(v1713.time, v1711))
		end

		v1712 = v1712 and math.min(v1712, v1711)

		if t12.EngineMode == "RoChess" and v1710 >= 3 then
			local now = os.clock()
			local v1715 = t1.Fish.play(t1.Brain.fen(p441), t1.Play.budget(v1710, p443, p441, t1.Fish.MAX), v1710, p444)
			local v1716 = v1715 and t1.Brain.gameMove(p441, v1715.uci, p442) or nil

			if v1716 then
				return v1716, "ROCHESS " .. t1.Fish.level()
			end

			v1711 = math.max(0.1, v1711 - (os.clock() - now))
			v1712 = v1712 and math.min(v1712, v1711)
		end

		if not p444() then
			return nil, "cut"
		end

		local v1717, v1718, v1719, v1720, v1721 = t1.Brain.best(t1.Brain.fen(p441), v1711, "move", p444, v1713 and v1713.cap or nil, v1712)

		if v1718 == "cut" or v1718 == "busy" then
			return nil, v1718
		end

		local v1722 = t1.Play.flavour(v1713, v1717, v1718, v1720, v1721)
		local v1723 = t1.Brain.gameMove(p441, v1722, p442)

		if not v1723 then
			return nil, nil
		end

		local v1724 = v1713 and "Like " .. tostring(v1713.name) .. ", Depth " .. tostring(v1719) or "Depth " .. tostring(v1719)

		if v1722 ~= v1717 then
			v1724 ..= ", Second Choice"
		end

		return v1723, v1724
	end
end

t1.PlayAssist.run = function()
	local PlayAssist = t1.PlayAssist
	local v1726 = t1.Esp.gate(PlayAssist, t12.PlayAssist, t12.PlayAssistGames, t12.PlayAssistMarks)

	if not v1726 then
		return
	end

	local v1727 = t1.Chess.position(v1726)

	if not v1727 or v1727.turn ~= v1726.you then
		t1.Esp.clear(PlayAssist)
		PlayAssist.text = v1727 and "[WAITING] Awaiting Turn | " .. t1.Chess.opponent(v1726) .. " To Move" or "[WAITING] Awaiting Board"

		return
	end

	local v1728 = t1.Chess.key(v1726)
	local v1729 = t1.PlayAssist.engineTag(v1728)
	local pick = PlayAssist.pick

	if t1.Play.wanted(v1726) then
		local planned = t1.Play.planned

		if not planned or planned.key ~= v1728 then
			PlayAssist.pick = nil
			t1.Esp.clear(PlayAssist)
			PlayAssist.text = "[THINKING] Move " .. t1.Chess.moveNo(v1726) .. " | Auto Play Is Choosing"

			return
		end

		if not pick or pick.engine ~= v1729 .. "|auto" or pick.move ~= planned.move then
			pick = {
				engine = v1729 .. "|auto",
				move = planned.move,
				piece = planned.piece,
				san = planned.san,
				source = "Auto Play, " .. tostring(planned.source or "Engine")
			}
			PlayAssist.pick = pick
			PlayAssist.key = nil
		end
	elseif not pick or pick.engine ~= v1729 then
		PlayAssist.pick = nil
		t1.Esp.clear(PlayAssist)
		PlayAssist.text = "[THINKING] Move " .. t1.Chess.moveNo(v1726) .. " | " .. (t12.EngineMode == "RoChess" and "ROCHESS Level " .. t1.Fish.level() or tostring(t12.EngineMode))
		t1._wake("status")

		local v1732, v1733 = t1.call(t1.G.mod("Engine").legalMoves, v1727)

		if not v1732 or type(v1733) ~= "table" or #v1733 == 0 then
			return
		end

		local function v1734()
			local v1735 = t1.Esp.game()

			return t12.PlayAssist and t1.Running and v1735 ~= nil and t1.Chess.key(v1735) == v1728 and not t1.Play.wanted(v1735) and t1.PlayAssist.engineTag(v1728) == v1729
		end

		local v1736, v1737 = t1.PlayAssist.pick(v1726, v1727, v1733, v1728, v1734)

		if v1737 == "cut" or not v1734() then
			t1._wake("playassist")

			return
		end

		if v1737 == "busy" then
			PlayAssist.text = "[WAITING] Awaiting Engine"
			t1._wakeIn("playassist", 2)

			return
		end

		pick = {
			engine = v1729,
			move = v1736,
			piece = v1736 and t1.Esp.piece(v1727, v1736),
			san = v1736 and t1.Brain.san(v1727, v1736, v1733),
			source = v1737
		}
		PlayAssist.pick = pick
	end

	local key = pick.engine .. "|" .. table.concat(t12.PlayAssistMarks, ",")

	if PlayAssist.key == key then
		t1.Esp.render(PlayAssist)

		return
	end

	local v1739 = t1._set(t12.PlayAssistMarks)
	local draw = {}

	if pick.move then
		if v1739["Target Square"] then
			local to = pick.move.to

			draw.fills = { {
				sq = pick.move.to,
				fill = 0.55
			} }
			draw.target = to
		end

		if v1739["Ghost Piece"] then
			draw.ghost = {
				from = pick.move.from,
				sq = pick.move.to,
				piece = pick.piece
			}
		end

		if v1739.Squares then
			draw.squares = {
				pick.move.from,
				pick.move.to
			}
		end

		if v1739.Arrow then
			draw.arrow = {
				from = pick.move.from,
				to = pick.move.to
			}
		end
	end

	PlayAssist.key = key
	PlayAssist.draw = draw
	t1.Esp.render(PlayAssist)

	if pick.move then
		PlayAssist.text = "[SHOWN] Move " .. t1.Chess.moveNo(v1726) .. " | " .. pick.san .. " (" .. tostring(pick.source) .. ")"
	else
		PlayAssist.text = "[MISSED] Move " .. t1.Chess.moveNo(v1726) .. " | No Engine Move"
	end

	t1._wake("status")
end
t1.PlayAssist.status = function()
	return t1.PlayAssist.text or t1.Chess.idle()
end
t1.Grade = {
	text = nil,
	worker = "grades",
	textName = "Grade Colors",
	flags = {
		tr = "GoodColorsTransparency"
	},
	prev = nil,
	result = nil,
	tally = {},
	shown = {},
	gates = {},
	gameId = nil
}
t1.Grade.GROUPS = {
	"GoodColors",
	"MistakeColors"
}
t1.Grade.GOOD = {
	Best = true,
	Book = true,
	Brilliant = true,
	Excellent = true,
	Good = true,
	Great = true
}

do
	local function group(p445)
		return t1.Grade.GOOD[p445] and "GoodColors" or "MistakeColors"
	end

	t1.Grade.group = group
end

t1.Grade.paints = function(p446)
	local v1743 = t1.Grade.group(p446.level.name)
	local v1744 = t12[v1743 .. "Side"]

	return t1.Grade.gates[v1743] == true and (v1744 == "Both" or v1744 == p446.side) and t1._listHas(t12[v1743 .. "Grades"], p446.level.name)
end

do
	t1.Grade.groupTag = function()
		local t133 = {}

		for _, group in ipairs(t1.Grade.GROUPS) do
			t133[#t133 + 1] = tostring(t1.Grade.gates[group] == true) .. ":" .. tostring(t12[group .. "Side"]) .. ":" .. tostring(t12[group .. "Squares"]) .. ":" .. table.concat(t12[group .. "Grades"] or {}, ",")
		end

		return table.concat(t133, "|")
	end
end

t1.Grade.LEVELS = {}

for _, v in ipairs({
	"Brilliant",
	"Great",
	"Best",
	"Excellent",
	"Good",
	"Book",
	"Inaccuracy",
	"Mistake",
	"Miss",
	"Blunder"
}) do
	local t134 = {
		name = v,
		flag = "MoveGrades" .. v .. "Color"
	}

	t1.Grade.LEVELS[#t1.Grade.LEVELS + 1] = t134
	t1.Grade.LEVELS[v] = t134
end

t1.Grade.NAMES = {}

for _, level in ipairs(t1.Grade.LEVELS) do
	t1.Grade.NAMES[#t1.Grade.NAMES + 1] = level.name
end

table.sort(t1.Grade.NAMES)
t1.Grade.VALUE = {
	100,
	300,
	320,
	500,
	900,
	0
}
t1.Grade.colorTag = function()
	local t135 = {}

	for _, level in ipairs(t1.Grade.LEVELS) do
		t135[#t135 + 1] = t1.Esp.color(level.flag):ToHex()
	end

	return table.concat(t135, ",")
end

do
	local function cp(p447)
		return math.clamp(tonumber(p447) or 0, -1500, 1500)
	end

	t1.Grade.cp = cp
end

do
	t1.Grade.sacrifice = function(p448, p449, p450, p451, p452)
		local board = type(p449.board) == "table" and p449.board or {}
		local v1758 = math.abs(tonumber(board[p451]) or 0)
		local v1759 = math.abs(tonumber(board[p452]) or 0)

		if v1758 < 2 or v1758 > 5 then
			return false
		end

		local v1760, v1761 = t1.call(p448.isAttacked, p450, p452, -p449.turn)
		local v1762 = v1760 and v1761 == true

		if v1762 then
			v1762 = t1.Grade.VALUE[v1758] - (t1.Grade.VALUE[v1759] or 0) >= 200
		end

		return v1762
	end
end

t1.Grade.classify = function(p453, p454, p455, p456, p457, p458)
	local LEVELS = t1.Grade.LEVELS

	if p457 then
		return LEVELS.Best, 0
	end

	local v1764 = t1.Grade.cp(p454.score)
	local v1765 = t1.Grade.cp(-p455.score)
	local v1766 = v1764 - v1765
	local v1767 = t1.Hist.sqName(p456.from) .. t1.Hist.sqName(p456.to)
	local v1768 = type(p454.uci) == "string" and p454.uci:sub(1, 4) == v1767

	if p455.ply <= 6 and v1766 < 40 then
		return LEVELS.Book, v1766
	end

	if (v1768 or v1766 < 15) and v1765 > -60 and v1764 < 600 and t1.Grade.sacrifice(p453, p454.pos, p455.pos, p456.from, p456.to) then
		return LEVELS.Brilliant, v1766
	end

	if v1768 then
		if v1764 < 800 and tonumber(p454.alt) and t1.Grade.cp(p454.alt) <= v1764 - 150 then
			return LEVELS.Great, v1766
		end

		return LEVELS.Best, v1766
	end

	if v1765 > 500 and v1766 < 300 then
		return v1766 < 60 and LEVELS.Excellent or LEVELS.Good, v1766
	end

	if (p458 == "Mistake" or p458 == "Blunder") and v1766 >= 120 then
		return LEVELS.Miss, v1766
	end

	if v1766 < 25 then
		return LEVELS.Excellent, v1766
	end

	if v1766 < 70 then
		return LEVELS.Good, v1766
	end

	if v1766 < 150 then
		return LEVELS.Inaccuracy, v1766
	end

	if v1766 < 300 then
		return LEVELS.Mistake, v1766
	end

	return LEVELS.Blunder, v1766
end

do
	t1.Grade.tallyText = function(p459)
		local v1769 = t1.Grade.tally[p459] or {}
		local t136 = {}

		for _, level in ipairs(t1.Grade.LEVELS) do
			if v1769[level.name] then
				t136[#t136 + 1] = v1769[level.name] .. " " .. level.name
			end
		end

		return #t136 > 0 and p459 .. ": " .. table.concat(t136, ", ") or nil
	end
end

do
	t1.Grade.paint = function(p460)
		local result = p460.result
		local draw = {
			fills = {}
		}

		if result and p460.colorGate == true and t1.Grade.paints(result) then
			local v1775 = t1.Grade.group(result.level.name)
			local v1776 = t1.Esp.color(result.level.flag)
			local t137 = {
				sq = result.to,
				col = v1776,
				fill = 0.7,
				px = 1.5,
				text = result.level.name
			}

			p460.flags.tr = v1775 .. "Transparency"

			local fills

			if t12[v1775 .. "Squares"] == "Target" then
				fills = { t137 }
			else
				fills = {
					{
						sq = result.from,
						col = v1776,
						fill = 0.45
					},
					t137
				}
			end

			draw.fills = fills
		end

		p460.draw = draw
		t1.Esp.render(p460)
	end
end

t1.Grade.want = function(p461, p462, p463, p464, p465)
	if not p462 then
		return nil
	end

	if not p461 then
		return t1.Chess.idle()
	end

	local v1779 = t1.Chess.kind(p461)

	if not t1._listHas(p463, v1779) then
		return "[WAITING] Awaiting Match | " .. v1779 .. " Not Selected"
	end

	if type(p464) ~= "table" or #p464 == 0 then
		return "[WAITING] Awaiting Selection | Sides"
	end

	if p465 and (type(p465) ~= "table" or #p465 == 0) then
		return "[WAITING] Awaiting Selection | Grades"
	end

	return true
end

do
	t1.Grade.run = function()
		local Grade = t1.Grade
		local v1781 = t1.Esp.game()

		Grade.gradeGate = t1.Grade.want(v1781, t12.MoveGrades, t12.MoveGradesGames, t12.MoveGradesSides)
		Grade.colorGate = nil

		for _, group in ipairs(t1.Grade.GROUPS) do
			local v1784 = t1.Grade.want(v1781, t12[group], t12[group .. "Games"], { t12[group .. "Side"] }, t12[group .. "Grades"])

			Grade.gates[group] = v1784

			if v1784 == true then
				Grade.colorGate = true
			end
		end

		if Grade.gradeGate ~= true and Grade.colorGate ~= true then
			t1.Esp.clear(Grade)
			Grade.text = nil

			return
		end

		local v1785 = t1.Chess.position(v1781)
		local Engine = t1.G.mod("Engine")

		if not v1785 or not Engine then
			t1.Esp.clear(Grade)
			Grade.text = "[WAITING] Awaiting Board"

			return
		end

		if Grade.gameId ~= v1781.id then
			Grade.gameId = v1781.id
			Grade.prev = nil
			Grade.result = nil
			Grade.tally = {}
			Grade.shown = {}
		end

		local v1787 = t1.Chess.key(v1781)
		local painted = v1787 .. "|" .. tostring(Grade.colorGate == true) .. "|" .. t1.Grade.groupTag() .. "|" .. t1.Grade.colorTag()

		if Grade.key == v1787 then
			if Grade.painted == painted then
				t1.Esp.render(Grade)
			else
				Grade.painted = painted
				t1.Grade.paint(Grade)
			end

			return
		end

		Grade.text = "[THINKING] Move " .. t1.Chess.moveNo(v1781) .. " | Grading"
		t1._wake("status")

		local function v1789()
			local v1790 = t1.Esp.game()

			return (t12.MoveGrades or t12.GoodColors or t12.MistakeColors) and v1790 ~= nil and t1.Chess.key(v1790) == v1787
		end

		local v1791, v1792 = t1.call(Engine.inCheck, v1785, v1785.turn)
		local v1793, v1794 = t1.call(Engine.legalMoves, v1785)
		local v1795 = v1791 and v1792 == true and v1793

		v1795 = v1795 and type(v1794) == "table" and #v1794 == 0

		local v1796
		local v1797
		local v1798

		if not v1795 then
			local v1799, v1800 = t1.Esp.think(v1781, v1785)
			local v1801, v1802, v1803

			v1796, v1797, v1801, v1802, v1803 = t1.Brain.best(t1.Brain.fen(v1785), v1799, nil, v1789, nil, v1800)
			v1798 = v1803

			if v1797 == "cut" or not v1789() then
				t1._wake("grades")

				return
			end

			if v1797 == "busy" then
				Grade.text = "[WAITING] Awaiting Engine"
				t1._wakeIn("grades", 2)

				return
			end
		end

		local prev = {
			ply = tonumber(v1781.ply) or 0,
			uci = v1796,
			score = type(v1797) == "number" and v1797 or nil,
			alt = v1798,
			pos = v1785
		}
		local prev2 = Grade.prev
		local last = type(v1781.last) == "table" and v1781.last or nil

		Grade.prev = prev
		Grade.key = v1787
		Grade.painted = painted

		if not prev2 or not prev2.score or not ((prev.score or v1795) and not (prev2.ply ~= prev.ply - 1 or not last or not tonumber(last.from) or not tonumber(last.to))) then
			Grade.result = nil
			t1.Grade.paint(Grade)
			Grade.text = "[WAITING] Awaiting Move"
			t1._wake("status")

			return
		end

		local result = Grade.result
		local v1808, v1809 = t1.Grade.classify(Engine, prev2, prev, last, v1795, result and result.ply == prev2.ply and result.level.name or nil, v1789)

		if not v1789() then
			Grade.key = nil
			t1._wake("grades")

			return
		end

		local v1810 = -v1785.turn == v1781.you and "You" or "Opponent"

		Grade.tally[v1810] = Grade.tally[v1810] or {}
		Grade.tally[v1810][v1808.name] = (Grade.tally[v1810][v1808.name] or 0) + 1
		Grade.result = {
			side = v1810,
			from = last.from,
			to = last.to,
			level = v1808,
			loss = v1809,
			ply = prev.ply
		}
		t1.Grade.paint(Grade)

		local t138 = { v1808.name }

		if v1809 >= 10 and v1808.name ~= "Best" and v1808.name ~= "Great" and v1808.name ~= "Brilliant" then
			t138[#t138 + 1] = string.format("Lost %.1f", v1809 / 100)
		end

		Grade.text = "[SHOWN] " .. v1810 .. " " .. t1.Hist.sqName(last.from) .. "-" .. t1.Hist.sqName(last.to) .. " | " .. table.concat(t138, ", ")
		Grade.shown[v1810] = Grade.text
		t1._wake("status")
	end
end

t1.Grade.countStatus = function()
	local t139 = {}
	local n64 = 0

	for _, v in ipairs({
		"You",
		"Opponent"
	}) do
		t139[#t139 + 1] = t1.Grade.tallyText(v)

		local pairs_ = pairs
		local v1817 = t1.Grade.tally[v] or {}

		for _, v2 in pairs_(v1817) do
			n64 += v2
		end
	end

	if #t139 == 0 then
		return "[WAITING] Awaiting Grades"
	end

	return "[COUNTED] " .. n64 .. " Moves | " .. table.concat(t139, "; ")
end
t1.Grade.status = function()
	local Grade = t1.Grade

	if Grade.gradeGate ~= true then
		return Grade.gradeGate or t1.Chess.idle()
	end

	local result = Grade.result

	if result and Grade.text == Grade.shown[result.side] and not t1._listHas(t12.MoveGradesSides, result.side) then
		return Grade.shown[result.side == "You" and "Opponent" or "You"] or "[WAITING] Awaiting Move"
	end

	return Grade.text or t1.Chess.idle()
end
t1.Grade.colorStatus = function(p466)
	local Grade = t1.Grade

	if Grade.gates[p466] ~= true then
		return Grade.gates[p466] or t1.Chess.idle()
	end

	local result = Grade.result

	if not result then
		return Grade.text or "[WAITING] Awaiting Move"
	end

	if t1.Grade.group(result.level.name) ~= p466 then
		return "[WAITING] Awaiting Move | Last Move " .. result.level.name
	end

	local v1824 = t12[p466 .. "Side"]

	if v1824 ~= "Both" and v1824 ~= result.side then
		return "[WAITING] Awaiting Move | " .. result.side .. " Not Selected"
	end

	if t1._listHas(t12[p466 .. "Grades"], result.level.name) then
		return "[SHOWN] " .. result.level.name .. " | " .. result.side .. " " .. t1.Hist.sqName(result.from) .. "-" .. t1.Hist.sqName(result.to)
	end

	return "[WAITING] Awaiting Move | " .. result.level.name .. " Not Colored"
end
t1.Control = {
	text = nil,
	worker = "control",
	textName = "Square Control",
	z = 3,
	flags = {
		tr = "SquareControlTransparency"
	}
}

do
	t1.Control.run = function()
		local Control = t1.Control
		local v1826 = t1.Esp.gate(Control, t12.SquareControl, t12.SquareControlGames, t12.SquareControlShow)

		if not v1826 then
			return
		end

		local v1827 = t1.Chess.position(v1826)
		local Engine = t1.G.mod("Engine")

		if not v1827 or not Engine then
			t1.Esp.clear(Control)
			Control.text = "[WAITING] Awaiting Board"

			return
		end

		local SquareControlYouColor = t1.Esp.color("SquareControlYouColor")
		local SquareControlOppColor = t1.Esp.color("SquareControlOppColor")
		local SquareControlBothColor = t1.Esp.color("SquareControlBothColor")
		local key = t1.Chess.key(v1826) .. "|" .. table.concat(t12.SquareControlShow, ",") .. "|" .. SquareControlYouColor:ToHex() .. SquareControlOppColor:ToHex() .. SquareControlBothColor:ToHex()

		if Control.key == key then
			t1.Esp.render(Control)

			return
		end

		local v1833 = t1._set(t12.SquareControlShow)
		local draw = {
			fills = {}
		}
		local t140 = {
			0,
			0,
			0
		}

		for i = 1, 64 do
			local v1837, v1838 = t1.call(Engine.isAttacked, v1827, i, v1826.you)
			local v1839, v1840 = t1.call(Engine.isAttacked, v1827, i, -v1826.you)
			local v1841 = v1837 and v1838 and true or false
			local v1842 = v1839 and v1840 and true or false
			local v1843
			local s9
			local s10

			if v1841 and v1842 then
				t140[3] += 1
				v1843 = SquareControlBothColor
				s9 = "Contested"
				s10 = "Both"
			elseif v1841 then
				t140[1] += 1
				v1843 = SquareControlYouColor
				s9 = "Your Squares"
				s10 = "You"
			elseif v1842 then
				t140[2] += 1
				v1843 = SquareControlOppColor
				s9 = "Opponent Squares"
				s10 = "Opp"
			end

			if v1843 and v1833[s9] then
				draw.fills[#draw.fills + 1] = {
					sq = i,
					col = v1843,
					fill = 0.45,
					text = s10
				}
			end
		end

		Control.key = key
		Control.draw = draw
		t1.Esp.render(Control)
		Control.text = string.format("[SHOWN] Move %d | You %d, Opponent %d, Contested %d", t1.Chess.moveNo(v1826), t140[1], t140[2], t140[3])
		t1._wake("status")
	end
end

t1.Control.status = function()
	return t1.Control.text or t1.Chess.idle()
end
t1.EspText = {
	LIST = {
		{
			"Best Move ESP",
			"BestEsp",
			"bestesp"
		},
		{
			"Threat ESP",
			"ThreatEsp",
			"threatesp"
		},
		{
			"Auto Play ESP",
			"AutoEsp",
			"autoesp"
		},
		{
			"Play Assist",
			"PlayAssist",
			"playassist"
		},
		{
			"Grade Colors",
			function()
				return t12.GoodColors or t12.MistakeColors
			end,
			"grades"
		},
		{
			"Square Control",
			"SquareControl",
			"control"
		}
	}
}
t1.EspText.wake = function()
	for _, v in ipairs(t1.EspText.LIST) do
		t1._wake(v[3])
	end

	t1._wake("status")
end

do
	t1.EspText.status = function()
		if type(t12.EspTextOn) ~= "table" or #t12.EspTextOn == 0 then
			return "[WAITING] Awaiting Selection | Text On"
		end

		local t141 = {}

		for _, v in ipairs(t1.EspText.LIST) do
			if (type(v[2]) == "function" and v[2]() or t12[v[2]]) and t1._listHas(t12.EspTextOn, v[1]) then
				t141[#t141 + 1] = v[1]
			end
		end

		if #t141 == 0 then
			return "[WAITING] Awaiting ESP | None Enabled"
		end

		return "[SHOWN] Text | " .. table.concat(t141, ", ")
	end
end

t1.EspText.posStatus = function()
	local v1851 = math.floor(tonumber(t12.EspTextOffsetX) or 0)
	local v1852 = math.floor(tonumber(t12.EspTextOffsetY) or 0)

	if v1851 == 0 and v1852 == 0 then
		return "[SHOWN] Position | Centered"
	end

	local t142 = {}

	if v1851 ~= 0 then
		t142[#t142 + 1] = math.abs(v1851) .. "% " .. (v1851 > 0 and "Right" or "Left")
	end

	if v1852 ~= 0 then
		t142[#t142 + 1] = math.abs(v1852) .. "% " .. (v1852 > 0 and "Up" or "Down")
	end

	return "[SHOWN] Position | " .. table.concat(t142, ", ")
end
t1.PzAssist = {
	text = nil,
	label = "Puzzle",
	worker = "pzassist"
}
t1.PzAssist.state = function()
	local v1854 = t1.G.session()

	if v1854 and (v1854.kind == "puzzle" or v1854.kind == "rush") and type(v1854.pz) == "table" and type(v1854.pz.sol) == "table" then
		return v1854, v1854.pz
	end

	return nil
end

do
	local function clear()
		local PzAssist = t1.PzAssist

		t1.Hint.clear(PzAssist, PzAssist.board, t1.Assist)
		PzAssist.board = nil
	end

	t1.PzAssist.clear = clear
end

t1.PzAssist.run = function()
	local PzAssist = t1.PzAssist

	if not t12.MoveAssist or not (t1._listHas(t12.AssistGames, "Puzzles") or t1._listHas(t12.AssistGames, "Puzzle Rush")) then
		t1.PzAssist.clear()
		PzAssist.text = nil

		return
	end

	local v1858, v1859 = t1.PzAssist.state()

	if not v1858 then
		t1.PzAssist.clear()
		PzAssist.text = "[WAITING] Awaiting Puzzle"

		return
	end

	local v1860 = v1858.kind == "rush" and "Puzzle Rush" or "Puzzles"

	if not t1._listHas(t12.AssistGames, v1860) then
		t1.PzAssist.clear()
		PzAssist.text = "[WAITING] Awaiting Puzzle | " .. v1860 .. " Not Selected"

		return
	end

	local v1861 = t1.G.board()

	if not v1861 then
		PzAssist.text = "[WAITING] Awaiting Board"

		return
	end

	local ok, result = pcall(function()
		return v1858:isMyTurn()
	end)

	if v1859.done or v1859.busy or not ok or not result then
		t1.PzAssist.clear()
		PzAssist.text = "[WAITING] Awaiting Turn | " .. v1860

		return
	end

	local shown = tostring(type(v1859.data) == "table" and v1859.data.id or tostring(v1858)) .. ":" .. tostring(v1859.step)

	if PzAssist.shown == shown then
		return
	end

	local v1865 = v1859.sol[v1859.step]
	local Engine = t1.G.mod("Engine")
	local ok2, result2 = pcall(function()
		return v1858.engine:getFen()
	end)
	local v1869 = Engine and ok2 and Engine.deserialize(result2) or nil
	local v1870 = v1869 and type(v1865) == "string" and Engine.fromUci(v1869, v1865) or nil

	if not v1870 then
		PzAssist.text = "[WAITING] Awaiting Turn | " .. v1860

		return
	end

	t1.PzAssist.clear()

	if t1.Hint.draw(PzAssist, t1.Assist, v1861, v1870) then
		PzAssist.shown = shown
		PzAssist.board = v1861
		PzAssist.text = "[SHOWN] " .. v1860 .. " | Move " .. tostring(v1865)
	end
end
t1.Prefs = {
	text = nil,
	setAt = {},
	tries = {}
}
t1.Prefs.MAP = {
	["Auto Queen"] = {
		autoQueen = true
	},
	["Mute Music"] = {
		music = false
	},
	["Mute Sounds"] = {
		sound = false
	},
	["No Animations"] = {
		animate = false
	},
	["No Resign Confirm"] = {
		confirmResign = false
	}
}
t1.Prefs.store = function()
	local v1871 = t1.G.app()

	if not v1871 or type(v1871.settings) ~= "table" or type(v1871.saveSettings) ~= "function" then
		return nil
	end

	t1.Prefs._store = t1.Prefs._store or {
		get = function(p467)
			local v1872 = t1.G.app()

			return v1872 and type(v1872.settings) == "table" and v1872.settings[p467] or nil
		end,
		set = function(p468, p469)
			local v1873 = t1.G.app()

			if not v1873 or type(v1873.settings) ~= "table" then
				return
			end

			v1873.settings[p468] = p469
			t1.call(v1873.saveSettings)
		end
	}

	return t1.Prefs._store
end
t1.Prefs.saved = function()
	if type(t12.PrefsOriginals) ~= "table" then
		t12.PrefsOriginals = {}
	end

	return t12.PrefsOriginals
end
t1.Prefs.same = function(p470, p471)
	if p470 == p471 then
		return true
	end

	local v1874 = tonumber(p470)
	local v1875 = tonumber(p471)

	return v1874 ~= nil and v1875 ~= nil and math.abs(v1874 - v1875) < 1e-06
end
t1.Prefs.TRIES = 3

do
	local function putBack(p472, p473, p474)
		local Prefs = t1.Prefs
		local v1878 = Prefs.setAt[p474]
		local v1879 = v1878 and os.clock() - v1878

		if v1879 and v1879 < 1 then
			t1._wakeIn("prefs", math.max(0.1, 1.05 - v1879))

			return false
		end

		local v1880, v1881 = t1.call(p472.get, p474)

		if v1878 and v1880 and t1.Prefs.same(v1881, p473[p474]) then
			local setAt = Prefs.setAt
			local tries = Prefs.tries

			p473[p474] = nil
			setAt[p474] = nil
			tries[p474] = nil

			return true
		end

		if t1.Prefs.TRIES <= (Prefs.tries[p474] or 0) then
			local setAt = Prefs.setAt
			local tries = Prefs.tries

			p473[p474] = nil
			setAt[p474] = nil
			tries[p474] = nil

			return true
		end

		t1.call(p472.set, p474, p473[p474])

		local setAt = Prefs.setAt
		local tries = Prefs.tries
		local now = os.clock()
		local v1889 = Prefs.tries[p474] or 0

		setAt[p474] = now
		tries[p474] = v1889 + 1
		t1._wakeIn("prefs", 1.1)

		return false
	end

	t1.Prefs.putBack = putBack
end

t1.Prefs.restore = function()
	local v1890 = t1.Prefs.saved()

	if next(v1890) == nil then
		return
	end

	local v1891 = t1.Prefs.store()

	if not v1891 then
		return
	end

	local v1892 = false

	for k in pairs(v1890) do
		if t1.Prefs.putBack(v1891, v1890, k) then
			v1892 = true
		end
	end

	if v1892 then
		pcall(v39)
	end
end
t1.Prefs.run = function()
	local Prefs = t1.Prefs

	if not t12.GameSettings then
		t1.Prefs.restore()
		Prefs.text = nil

		return
	end

	local v1895 = t1.Prefs.store()

	if not v1895 then
		Prefs.text = "[WAITING] Awaiting Client"

		return
	end

	local v1896 = t1.Prefs.saved()
	local v1897 = false
	local t143 = {}
	local SettingChoices = t12.SettingChoices or {}

	for _, SettingChoice in ipairs(SettingChoices) do
		local pairs_ = pairs
		local v1903 = t1.Prefs.MAP[SettingChoice] or {}

		for k, v in pairs_(v1903) do
			t143[k] = v
		end
	end

	for k in pairs(v1896) do
		if t143[k] == nil and t1.Prefs.putBack(v1895, v1896, k) then
			v1897 = true
		end
	end

	local n65 = 0
	local SettingChoices2 = t12.SettingChoices or {}

	for _, v in ipairs(SettingChoices2) do
		local v1911 = t1.Prefs.MAP[v]

		if v1911 then
			local v1912 = true

			for k, v2 in pairs(v1911) do
				local v1915, v1916 = t1.call(v1895.get, k)

				if not v1915 or v1916 == nil then
					v1912 = false
				elseif v1916 ~= v2 then
					if v1896[k] == nil then
						v1896[k] = v1916
						v1897 = true
					end

					local tries = Prefs.tries

					Prefs.setAt[k] = nil
					tries[k] = nil
					t1.call(v1895.set, k, v2)
				end
			end

			if v1912 then
				n65 += 1
			end
		end
	end

	if v1897 then
		pcall(v39)
	end

	if n65 > 0 then
		Prefs.text = "[APPLIED] Game Settings | " .. n65 .. " Set"
	elseif #(t12.SettingChoices or {}) > 0 then
		Prefs.text = "[WAITING] Awaiting Client"
	else
		Prefs.text = "[WAITING] Awaiting Choices"
	end
end
t1.Prefs.status = function()
	return t1.Prefs.text or "[WAITING] Awaiting Client"
end
t1.Goals = {}

do
	t1.Goals.open = function(p475)
		local v1918 = t1.G.tasks()

		if not v1918 then
			return nil
		end

		local p = type(v1918.p) == "table" and v1918.p or {}
		local c = type(v1918.c) == "table" and v1918.c or {}

		for _, v in ipairs(t1.G.taskDefs()) do
			local v1923 = tonumber(p[v.id]) or 0

			if p475[v.id] and not c[v.id] and v1923 < v.goal then
				return {
					id = v.id,
					text = v.label,
					target = v.goal
				}, {
					progress = v1923
				}
			end
		end

		return nil
	end
end

t1.Goals.WORK = {
	PLAYING = true,
	STARTED = true,
	SEARCHING = true,
	SOLVING = true,
	RUSHING = true,
	STUDYING = true
}
t1.Goals.FOR = {
	bots = {
		play = true,
		win = true,
		capture = true
	},
	queue = {
		play = true,
		win = true,
		capture = true
	},
	puzzles = {},
	rush = {},
	lessons = {}
}

do
	t1.Goals.wrap = function(p476, p477)
		local match = type(p476) == "string" and p476:match("^%[(%u+)%]")

		if not match or not t1.Goals.WORK[match] then
			return p476
		end

		local v1925, v1926 = t1.Goals.open(p477)

		if v1925 then
			return p476 .. " (Goal " .. tostring(v1926.progress or 0) .. "/" .. tostring(v1925.target or 1) .. ")"
		end

		return p476
	end
end

t1.Match = {}
t1.Match.busy = function()
	if t1.Chess.live(t1.G.game()) then
		return "game"
	end

	local v1927 = t1.G.app()

	if v1927 and v1927.searching then
		return "queue"
	end

	if v1927 and v1927.joining then
		return "joining"
	end

	if t1.Q.state == "matchFound" and os.clock() - t1.Q.at < 30 then
		return "joining"
	end

	return nil
end
t1.Match.after = function(p478, p479)
	local v1928 = t1.G.game()
	local v1929 = type(v1928) == "table" and v1928.over ~= nil and v1928.id ~= t1.Match.waitedFor

	if not v1929 then
		return true
	end

	t1.Match.waitedFor = v1928.id

	local function v1930()
		return not t1.Match.busy()
	end

	return t1._pause(p478, t1._roll(p479), v1930)
end
t1.Q.text = nil

do
	t1.Q.cancel = function(p480)
		if p480 and t1.Q.owner ~= p480 then
			return
		end

		local v1931 = t1.G.app()

		if v1931 and v1931.searching and t1.Q.owner then
			t1.call(v1931.cancelSearch)
		end

		t1.Q.owner = nil
	end
end

t1.Q.start = function(p481, p482)
	local v1932 = t1.G.app()

	if not v1932 or type(v1932.startSearch) ~= "function" then
		return "silent"
	end

	if not t1.Tour.fits(p482, t1.Tour.QUEUE_PAD) then
		return "tour"
	end

	if t1.Seat.run(p481, function()
		local now = os.clock()
		local Q = t1.Q
		local Q2 = t1.Q
		local v1936 = p481
		local v1937 = p482

		t1.Q.sentAt = now
		Q.owner = v1936
		Q2.tc = v1937
		t1.call(v1932.startSearch, p482)
		t1.Q.confirmed = t1._waitFor({ t1._sig.Event }, function()
			return t1.Q.at >= now and t1.Q.state ~= nil or t1.Chess.live(t1.G.game()) ~= nil
		end, 3)
	end) ~= false then
		local v1938 = t1.Q.confirmed and "ok" or "silent"

		return v1938
	end

	return "busy"
end

do
	t1.Q.run = function()
		local Q = t1.Q

		if not t12.AutoQueue then
			t1.Seat.drop("queue")
			Q.text = nil

			return
		end

		if not t1.G.profile() then
			Q.text = "[WAITING] Awaiting Profile"

			return
		end

		local v1940 = t1.Match.busy()

		if v1940 == "game" then
			local v1941 = t1.G.game()

			Q.text = "[PLAYING] " .. t1.Chess.kind(v1941):gsub("s$", "") .. " | vs " .. t1.Chess.opponent(v1941)

			return
		end

		if v1940 == "queue" then
			Q.text = "[SEARCHING] " .. tostring(t12.TimeControl) .. " | Awaiting Opponent"

			return
		end

		if v1940 then
			Q.text = "[JOINING] Match Server | Awaiting Teleport"
			t1._wakeIn("queue", 30)

			return
		end

		if t1.Q.state == "joinFailed" then
			t1.Q.state = nil
		end

		Q.text = "[WAITING] Awaiting Delay | Next Search In " .. t1._timerTag("queue")

		if t1.Match.after("queue", t12.QueueDelay) then
			if t12.AutoQueue then
				local queue = t1.Q.start("queue", t1.G.tcKey(t12.TimeControl))

				if queue == "busy" then
					Q.text = t1.Seat.busyText()
				elseif queue == "tour" then
					Q.text = "[WAITING] Awaiting Tournament | No Time For A " .. tostring(t12.TimeControl) .. " Game"
					t1._wakeIn("queue", 60)
				elseif queue == "silent" then
					Q.text = "[RETRYING] Queue | No Echo"
					t1._wakeIn("queue", t1._rng:NextNumber(1, 3))
				end

				return
			end
		end
	end
end

t1.Q.status = function()
	return t1.Goals.wrap(t1.Q.text, t1.Goals.FOR.queue) or "[WAITING] Awaiting Lobby"
end
t1.Bots = {
	text = nil
}
t1.Bots.fixed = function()
	for _, v in ipairs(t1.G.bots()) do
		if v25(v) == t12.FixedBot then
			return v.key, v.name
		end
	end

	return "vega", "Vega"
end
t1.Bots.pick = function()
	if t12.BotPick == "Next Unbeaten" then
		local v1945 = t1.G.profile()
		local bots = v1945 and type(v1945.bots) == "table" and v1945.bots or {}

		for _, v in ipairs(t1.G.bots()) do
			local v1949 = bots[v.key]

			if type(v1949) ~= "table" then
				return v.key, v.name
			end

			if (tonumber(v1949.w) or 0) > 0 then
				continue
			end

			return v.key, v.name
		end
	end

	return t1.Bots.fixed()
end
t1.Bots.start = function(p483, p484, p485)
	local v1950 = t1.G.app()

	if v1950 then
		if type(v1950.startBotGame) == "function" then
			local v1951 = t1.G.game()
			local session = type(v1951) == "table" and v1951.session or nil
			local u1953

			if t1.Seat.run(p483, function()
				t1.call(v1950.startBotGame, p484, p485)
				u1953 = t1._waitFor({ t1._sig.Event }, function()
					local v1954 = t1.Chess.live(t1.G.game())

					return v1954 ~= nil and v1954.session ~= session
				end, 3)
			end) == false then
				return "busy"
			end

			local v1955 = u1953 and "ok" or "silent"

			return v1955
		end
	end

	return "silent"
end
t1.Bots.run = function()
	local Bots = t1.Bots

	if not t12.AutoBots then
		t1.Seat.drop("bots")
		Bots.text = nil

		return
	end

	if not t1.G.profile() then
		Bots.text = "[WAITING] Awaiting Profile"

		return
	end

	if t1.Match.busy() then
		local v1957 = t1.Chess.live(t1.G.game())

		if v1957 then
			Bots.text = "[PLAYING] " .. t1.Chess.kind(v1957):gsub("s$", "") .. " | vs " .. t1.Chess.opponent(v1957)
		else
			Bots.text = "[WAITING] Awaiting Lobby | Auto Queue Searching"
		end

		return
	end

	Bots.text = "[WAITING] Awaiting Delay | Next Bot Game In " .. t1._timerTag("bots")

	if not t1.Match.after("bots", t12.BotDelay) or not t12.AutoBots then
		return
	end

	local v1958, v1959 = t1.Bots.pick()
	local v1960 = t12.BotColor == "White" and "white"
	local bots = t1.Bots.start("bots", v1958, v1960 or t12.BotColor == "Black" and "black" or "random")

	if bots == "busy" then
		Bots.text = t1.Seat.busyText()
	elseif bots == "silent" then
		Bots.text = "[RETRYING] Bot Game | No Echo"
		t1._wakeIn("bots", t1._rng:NextNumber(1, 3))
	else
		Bots.text = "[STARTED] Bot Game | vs " .. tostring(v1959)
	end
end
t1.Bots.status = function()
	return t1.Goals.wrap(t1.Bots.text, t1.Goals.FOR.bots) or "[WAITING] Awaiting Lobby"
end
t1.Tour = {
	text = nil,
	view = nil,
	at = 0,
	offset = 0,
	startAt = nil,
	fails = 0,
	bar = nil,
	barSig = nil
}
t1.Tour.REASON = {
	off = "Tournaments Paused",
	wait = "Profile Loading",
	busy = "Game In Progress",
	inTour = "Already Signed Up",
	wins = "Rated Wins",
	error = "Server Error",
	closed = "Sign-Ups Closed"
}
t1.Tour.state = function()
	local v1962 = t1.G.app()
	local state = v1962 and type(v1962.Tournament) == "table" and v1962.Tournament.state

	return type(state) == "table" and state or nil
end
t1.Tour.take = function(p486)
	if type(p486) ~= "table" or type(p486.phase) ~= "string" then
		return
	end

	if tonumber(p486.now) then
		t1.Tour.offset = p486.now - os.time()
	end

	local Tour = t1.Tour
	local Tour2 = t1.Tour
	local now = os.clock()

	Tour.view = p486
	Tour2.at = now
end
t1.Tour.apply = function(p487)
	if type(p487) ~= "table" or not p487.ok or type(p487.phase) ~= "string" then
		return
	end

	t1.Tour.take(p487)

	local v1967 = t1.G.app()
	local tournament = v1967 and type(v1967.pages) == "table" and v1967.pages.tournament

	if type(tournament) == "table" and type(tournament.apply) == "function" then
		t1.call(tournament.apply, p487)
	end
end
t1.Tour.current = function()
	local v1969 = t1.Tour.state()
	local view = v1969 and v1969.view

	if type(view) == "table" and type(view.phase) == "string" then
		return view
	end

	return t1.Tour.view
end
t1.Tour.now = function()
	local v1971 = t1.Tour.state()

	return os.time() + (v1971 and tonumber(v1971.offset) or t1.Tour.offset)
end
t1.Tour.clock = function(p488)
	local v1972 = math.max(0, math.floor(p488))

	if v1972 >= 3600 then
		return string.format("%d:%02d:%02d", v1972 // 3600, v1972 % 3600 // 60, v1972 % 60)
	end

	return string.format("%d:%02d", v1972 // 60, v1972 % 60)
end
t1.Tour.QUEUE_PAD = 90
t1.Tour.gameLen = function(p489)
	local Config = t1.G.mod("Config")
	local v1974 = Config and type(Config.TC_BY_ID) == "table" and Config.TC_BY_ID[p489] or nil
	local v1975 = type(v1974) == "table" and tonumber(v1974.base) or nil
	local v1976 = type(v1974) == "table" and tonumber(v1974.inc) or nil

	if not v1975 then
		local v1977, v1978 = string.match(tostring(p489), "^(%d+)%+(%d+)$")

		v1975 = tonumber(v1977) and tonumber(v1977) * 60
		v1976 = tonumber(v1978)

		if not v1975 then
			return nil
		end
	end

	return 2 * (v1975 + 50 * (v1976 or 0))
end
t1.Tour.left = function()
	if not t12.AutoTour then
		return nil
	end

	local v1979 = t1.Tour.current()

	if type(v1979) ~= "table" or v1979.phase ~= "lobby" or v1979.off or not tonumber(v1979.start) then
		return nil
	end

	local v1980 = t1.Tour.now()
	local v1981 = t1._listHas(t12.TourActions, "Sign Up")

	if v1981 then
		v1981 = (tonumber(v1979.wins) or 0) >= (tonumber(v1979.need) or 0)
	end

	if v1981 then
		v1981 = v1980 < (tonumber(v1979.closeAt) or v1979.start)
	end

	if v1979.joined or v1979.moving or v1981 then
		return v1979.start - v1980
	end

	return nil
end

do
	t1.Tour.fits = function(p490, p491)
		local v1982 = t1.Tour.left()

		if not v1982 then
			return true, nil
		end

		local v1983 = v1982 - math.max(0, (tonumber(t12.TourHold) or 0) * 60) - (p491 or 0)
		local v1984 = t1.Tour.gameLen(p490)

		return v1984 ~= nil and v1983 >= v1984, v1983 - (v1984 or v1983)
	end
end

t1.Tour.showBar = function(p492)
	local bar = t1.Tour.bar

	if not bar then
		return
	end

	local n66 = 0
	local s11 = "No Tournament Read Yet"

	if type(p492) == "table" then
		local v1988 = tonumber(p492.wins) or 0
		local v1989 = tonumber(p492.need) or 0

		if p492.phase == "event" then
			local v1990 = tonumber(p492.field)
			local v1991 = tonumber(p492.remaining)

			if v1990 and v1991 and v1990 > 0 then
				n66 = math.floor((1 - v1991 / v1990) * 100)
				s11 = v1991 .. " / " .. v1990 .. " Players Left"
			else
				n66 = 100
				s11 = "Bracket Running"
			end
		elseif v1989 > 0 and v1988 < v1989 then
			n66 = math.floor(v1988 / v1989 * 100)
			s11 = v1988 .. " / " .. v1989 .. " Rated Wins To Enter"
		elseif tonumber(p492.start) then
			local v1992 = p492.start - t1.Tour.now()

			n66 = math.floor(math.clamp(1 - v1992 / (tonumber(p492.interval) or 7200), 0, 1) * 100)
			s11 = "Starts In " .. t1.Tour.clock(v1992)
		end
	end

	local barSig = n66 .. "|" .. s11

	if barSig ~= t1.Tour.barSig then
		t1.Tour.barSig = barSig
		pcall(function()
			bar:SetValue(n66)
			bar:SetText(s11)
		end)

		return
	end
end
t1.Tour.why = function(p493)
	local reason = type(p493) == "table" and p493.reason or nil

	return reason, t1.Tour.REASON[reason] or t1.G.reason(p493)
end
t1.Tour.bracket = function(p494)
	local Tour = t1.Tour

	if p494.entrant and not p494.out and p494.status ~= "done" then
		t1.Seat.lease("tour")

		local v1996 = t1.Chess.live(t1.G.game())

		if v1996 then
			Tour.text = "[PLAYING] Tournament | vs " .. t1.Chess.opponent(v1996)
		else
			Tour.text = "[WAITING] Awaiting Round | Next Pairing"
		end

		t1._wakeIn("tour", 4)

		return
	end

	t1.Seat.drop("tour")

	local v1997 = p494.champion ~= nil and p494.champion == LocalPlayer.UserId and "Champion" or tonumber(p494.place) and "Place " .. tostring(p494.place) or p494.out and "Knocked Out" or "Finished"

	if not t1._listHas(t12.TourActions, "Return To Lobby") then
		Tour.text = "[DONE] Tournament | " .. v1997

		return
	end

	if t1.Match.busy() then
		Tour.text = "[WAITING] Awaiting Game | Back To Lobby"

		return
	end

	Tour.text = "[WAITING] Awaiting Delay | Back To Lobby In " .. t1._timerTag("tour")

	if not t1._pause("tour", t1._roll(t12.TourDelay), function()
		return t1.Running and t12.AutoTour
	end) then
		return
	end

	if t1.Match.busy() then
		t1._wake("tour")

		return
	end

	local v1998 = t1.G.request({
		type = "tour",
		action = "lobby"
	})

	if type(v1998) ~= "table" or not v1998.ok then
		local _, v2000 = t1.Tour.why(v1998)

		Tour.fails += 1
		Tour.text = "[RETRYING] Back To Lobby | " .. v2000
		t1._wakeIn("tour", math.min(5 * Tour.fails, 60))

		return
	end

	Tour.apply(v1998)
	Tour.fails = 0
	Tour.text = "[MOVING] Lobby | " .. v1997
	t1._wakeIn("tour", 30)
end
t1.Tour.lobby = function(p495)
	local Tour = t1.Tour
	local v2002 = Tour.now()
	local v2003 = tonumber(p495.start) or 0
	local v2004 = math.max(0, (tonumber(t12.TourHold) or 0) * 60)

	if p495.joined or p495.moving then
		if t1.Match.busy() == "queue" and t1.Q.owner and not Tour.fits(t1.Q.tc, Tour.QUEUE_PAD) then
			t1.Q.cancel()
		end

		if p495.moving or v2003 - v2002 <= v2004 then
			t1.Seat.lease("tour")

			if p495.moving then
				Tour.text = "[MOVING] Bracket Server | Starting"
			else
				Tour.text = "[SIGNED UP] Tournament | Starts In {t}, New Games Held"
			end

			t1._wakeIn("tour", 4)
		else
			t1.Seat.drop("tour")

			local v2005, v2006 = Tour.fits(t1.G.tcKey(t12.TimeControl), Tour.QUEUE_PAD)

			if not t12.AutoQueue or v2005 then
				Tour.text = "[SIGNED UP] Tournament | Starts In {t}"
			else
				Tour.text = "[SIGNED UP] Tournament | Starts In {t}, Queue Closed"
			end

			local v2007 = v2003 - v2002 - v2004

			if t12.AutoQueue and v2005 and v2006 then
				v2007 = math.min(v2007, v2006)
			end

			t1._wakeIn("tour", math.clamp(v2007, 1, 60))
		end

		return
	end

	t1.Seat.drop("tour")

	if not t1._listHas(t12.TourActions, "Sign Up") then
		Tour.text = "[WAITING] Awaiting Player | Manual Sign-Up"
		t1._wakeIn("tour", 60)

		return
	end

	local v2008 = tonumber(p495.wins) or 0
	local v2009 = tonumber(p495.need) or 0

	if v2008 < v2009 then
		Tour.text = "[WAITING] Awaiting Wins | " .. v2008 .. " / " .. v2009 .. " Rated Wins" .. (t12.AutoQueue and "" or ", Auto Queue Off")

		return
	end

	if (tonumber(p495.closeAt) or v2003) <= v2002 then
		Tour.text = "[WAITING] Awaiting Sign-Ups | Next Tournament"
		Tour.at = 0
		t1._wakeIn("tour", math.clamp(v2003 - v2002 + 15, 15, 600))

		return
	end

	if t1.Match.busy() == "game" or t1.Match.busy() == "joining" then
		Tour.text = "[WAITING] Awaiting Game | Sign-Up After It"

		return
	end

	Tour.text = "[WAITING] Awaiting Delay | Sign-Up In " .. t1._timerTag("tour")

	if not t1._pause("tour", t1._roll(t12.TourDelay), function()
		return t1.Running and t12.AutoTour and t1._listHas(t12.TourActions, "Sign Up")
	end) then
		return
	end

	if t1.Match.busy() == "game" or t1.Match.busy() == "joining" then
		t1._wake("tour")

		return
	end

	local u2010

	if t1.Seat.run("tour", function()
		if t1.Match.busy() == "queue" then
			t1.Q.cancel()
		end

		u2010 = t1.G.request({
			type = "tour",
			action = "join"
		})
	end) == false then
		Tour.text = t1.Seat.busyText()

		return
	end

	if type(u2010) == "table" and u2010.ok and type(u2010.phase) == "string" then
		Tour.apply(u2010)
		Tour.fails = 0
		Tour.text = "[SIGNED UP] Tournament | Starts In {t}"
		t1._wake("tour")

		return
	end

	local v2011, v2012 = t1.Tour.why(u2010)

	Tour.fails += 1
	Tour.at = 0
	Tour.text = "[REFUSED] Sign-Up | " .. v2012
	t1._wakeIn("tour", (v2011 == "busy" or v2011 == "wait") and 5 or math.min(10 * Tour.fails, 120))
end
t1.Tour.run = function()
	local Tour = t1.Tour

	if not t12.AutoTour then
		t1.Seat.drop("tour")
		Tour.text = nil
		Tour.startAt = nil

		return
	end

	local v2014 = t1.G.app()

	if not v2014 then
		Tour.text = "[WAITING] Awaiting Game"

		return
	end

	if #t12.TourActions == 0 then
		t1.Seat.drop("tour")
		Tour.text = "[WAITING] Awaiting Selection | Tournament Actions"

		return
	end

	local Config = t1.G.mod("Config")

	if type(v2014.Tournament) ~= "table" or Config and Config.TOURNAMENTS_ENABLED == false then
		t1.Seat.drop("tour")
		Tour.text = "[WAITING] Awaiting Tournaments | Off In The Game"
		t1._wakeIn("tour", 300)

		return
	end

	local v2016 = Tour.current()

	if not v2016 or os.clock() - Tour.at > 60 then
		local v2017 = t1.G.request({
			type = "tour",
			action = "info"
		})

		if type(v2017) == "table" and v2017.ok then
			Tour.apply(v2017)
			Tour.fails = 0
			v2016 = Tour.current()
		elseif not v2016 then
			Tour.fails += 1
			Tour.text = "[RETRYING] Tournament | No Answer"
			t1._wakeIn("tour", math.min(5 * Tour.fails, 60))

			return
		end
	end

	Tour.startAt = tonumber(v2016.start)

	if v2016.off then
		t1.Seat.drop("tour")
		Tour.text = "[WAITING] Awaiting Tournaments | Paused"
		t1._wakeIn("tour", 120)

		return
	end

	if v2016.phase == "event" then
		t1.Tour.bracket(v2016)
	else
		t1.Tour.lobby(v2016)
	end
end

do
	t1.Tour.status = function()
		t1.Tour.showBar(t1.Tour.current())

		local text = t1.Tour.text or "[WAITING] Awaiting Tournament"

		if t1.Tour.startAt then
			text = string.gsub(text, "{t}", t1.Tour.clock(t1.Tour.startAt - t1.Tour.now()))
		end

		return text
	end
end

t1.Tour.roundName = function(p496, p497)
	local v2019 = t1.G.app()
	local Tournament = v2019 and v2019.Tournament

	if type(Tournament) == "table" and type(Tournament.roundName) == "function" then
		local ok, result = pcall(Tournament.roundName, p496, p497)

		if ok and type(result) == "string" then
			return result
		end
	end

	local v2023 = tonumber(p496) or 1
	local v2024 = tonumber(p497) or 1

	if v2023 == v2024 then
		return "Final"
	end

	if v2023 == v2024 - 1 then
		return "Semi-finals"
	end

	if v2023 == v2024 - 2 then
		return "Quarter-finals"
	end

	return "Round of " .. math.floor(2 ^ (v2024 - v2023 + 1) + 0.5)
end
t1.Tour.gamesLeft = function(p498, p499)
	local v2025 = type(p498) == "table" and type(p498.bracket) == "table"

	if v2025 then
		v2025 = p498.bracket[p499 or p498.round or 0]
	end

	v2025 = v2025 or nil

	local n67 = 0
	local n68 = 0
	local v2028 = type(v2025) == "table" and v2025 or {}

	for _, v in pairs(v2028) do
		if type(v) == "table" and (v.a or v.b) then
			n68 += 1

			if not v.done then
				n67 += 1
			end
		end
	end

	return n67, n68
end
t1.Tour.info = function()
	local v2031 = t1.Tour.current()

	if type(v2031) ~= "table" then
		return "[WAITING] Awaiting Tournament | No Tournament Read Yet"
	end

	local v2032 = t1.Tour.now()

	local function v2033(p500)
		if not tonumber(p500) then
			return nil
		end

		t1._wakeIn("status", 1)

		return t1.Tour.clock(p500 - v2032)
	end

	if v2031.phase ~= "event" then
		if v2031.off then
			return "[PAUSED] Tournaments | Paused By The Game"
		end

		local v2034 = v2033(v2031.start)
		local v2035 = v2031.moving and "[MOVING] Bracket Server" or v2031.joined and "[SIGNED UP] Tournament" or "[OPEN] Next Tournament"
		local v2036 = v2034 and "Starts In " .. v2034 or "Start Not Read Yet"

		return v2035 .. " | " .. v2036
	end

	t1._wakeIn("status", 3)

	local v2037 = tonumber(v2031.rounds) or 0
	local v2038 = tonumber(v2031.round) or 0
	local status = v2031.status
	local v2040

	if status == "arrival" then
		local n69 = 0
		local n70 = 0
		local pairs_ = pairs
		local players = type(v2031.players) == "table" and v2031.players or {}

		for _, player in pairs_(players) do
			n70 += 1

			if type(player) == "table" and player.a then
				n69 += 1
			end
		end

		local v2047 = v2033(v2031.nextAt)

		v2040 = "[WAITING] Awaiting Players | " .. n69 .. " / " .. n70 .. " Here" .. (v2047 and ", Starts In " .. v2047 or "")
	elseif status == "starting" or status == "break" then
		local v2048 = v2033(v2031.nextAt)

		v2040 = "[STARTING] " .. t1.Tour.roundName(status == "break" and v2038 + 1 or math.max(1, v2038), v2037) .. " | " .. (v2048 and "Starts In " .. v2048 or "Starting")
	elseif status == "next" then
		local v2049 = v2033(v2031.nextAt)

		v2040 = "[WAITING] Awaiting Players | " .. t1.Tour.roundName(v2038, v2037) .. (v2049 and ", " .. v2049 or "")
	elseif status == "playing" then
		local v2050, v2051 = t1.Tour.gamesLeft(v2031)
		local v2052 = t1.Chess.live(t1.G.game())
		local v2053 = t1.Tour.roundName(v2038, v2037)

		if v2052 and v2031.entrant and not v2031.out then
			v2040 = "[PLAYING] " .. v2053 .. " | vs " .. t1.Chess.opponent(v2052) .. ", " .. v2050 .. " / " .. v2051 .. " Games Left"
		elseif v2050 > 0 then
			v2040 = "[WAITING] Awaiting Games | " .. (v2050 == 1 and "1 Game" or v2050 .. " Games") .. " Left In The " .. v2053
		else
			v2040 = "[WAITING] Awaiting Round | " .. v2053 .. " Done, Next Round Soon"
		end
	else
		if status == "done" then
			local s12 = "Nobody"
			local pairs_ = pairs
			local players = type(v2031.players) == "table" and v2031.players or {}

			for _, player in pairs_(players) do
				if type(player) == "table" and player.u ~= nil and player.u == v2031.champion and player.n then
					s12 = tostring(player.n)
				end
			end

			local v2059 = v2033(v2031.returnAt)
			local v2060 = v2059 and ", Back To Lobby In " .. v2059 or ""

			return "[DONE] Champion | " .. s12 .. v2060
		end

		v2040 = "[WAITING] Awaiting Bracket | " .. (tonumber(v2031.field) or 0) .. " Players, " .. v2037 .. " Rounds"
	end

	if not v2031.entrant then
		return v2040 .. ", Watching"
	end

	if not v2031.out then
		return v2040
	end

	return v2040 .. ", Knocked Out"
end
t1.Chal.text = nil
t1.Chal.accepts = function(p501, p502)
	if p502 or t12.ChallengeRule == "Decline All" then
		return false
	end

	if t12.ChallengeRule == "Accept All" then
		return true
	end

	return t1._listHas(t12.ChallengeControls, p501)
end
t1.Chal.run = function()
	local Chal = t1.Chal

	if not t12.AutoChallenges then
		Chal.text = nil
		table.clear(Chal.inbox)

		return
	end

	local t144 = {}

	for k in pairs(Chal.inbox) do
		t144[#t144 + 1] = k
	end

	for _, v in ipairs(t144) do
		local v2066 = Chal.inbox[v]

		if not t12.AutoChallenges or not t1.Running then
			return
		end

		Chal.inbox[v] = nil

		local v2067 = t1.G.tcLabel(v2066.tc)
		local v2068 = t1.Chal.accepts(v2067, t1.Chess.live(t1.G.game()) ~= nil)
		local v2069 = v2068 and (t1.Seat.owner == "tour" or not t1.Tour.fits(v2066.tc, 0))

		if v2069 then
			v2068 = false
		end

		local v2070 = type(v2066.from) == "table"

		if v2070 then
			v2070 = tostring(v2066.from.display or v2066.from.name or "Player")
		end

		v2070 = v2070 or "Player"

		local v2071 = t1.G.game()
		local session = type(v2071) == "table" and v2071.session or nil

		t1.G.send({
			type = "challengeResponse",
			accept = v2068,
			id = v
		})

		if not v2068 then
			if v2069 then
				Chal.text = "[DECLINED] Challenge | " .. v2070 .. " " .. v2067 .. ", Tournament Soon"
			else
				Chal.text = "[DECLINED] Challenge | " .. v2070 .. " " .. v2067
			end
		elseif t1._waitFor({ t1._sig.Event }, function()
					local v2073 = t1.Chess.live(t1.G.game())

					return v2073 ~= nil and v2073.session ~= session
				end, 8) then
			Chal.text = "[ACCEPTED] Challenge | " .. v2070 .. " " .. v2067
		else
			Chal.text = "[MISSED] Challenge | " .. v2070 .. " Withdrew"
		end
	end
end
t1.Chal.status = function()
	return t1.Chal.text or "[WAITING] Awaiting Challenge | None Open"
end
t1.Chat = {
	text = nil,
	greeted = {},
	thanked = {},
	lastAt = 0
}

do
	t1.Chat.send = function(p503, p504, p505)
		local v2074 = t1.G.chatIndex(p504)

		if not v2074 then
			return
		end

		p505[p503.id] = true
		t1.Chat.text = "[WAITING] Awaiting Delay | " .. p504 .. " In " .. t1._timerTag("chat")

		if not t1._pause("chat", math.max(t1._roll(t12.ChatDelay), 1.6 - (os.clock() - t1.Chat.lastAt)), function()
			local v2075 = t1.G.game()

			return t12.AutoChat and type(v2075) == "table" and v2075.id == p503.id
		end) then
			t1.Chat.text = "[MISSED] Quick Chat | Game Changed"

			return
		end

		local now = os.clock()

		t1.Chat.lastAt = now
		t1.G.send({
			type = "chat",
			id = p503.session.id,
			p = v2074
		})

		if t1._waitFor({ t1._sig.Event }, function()
			return (t1.Chat.echoAt or 0) >= now
		end, 3) then
			t1.Chat.text = "[SENT] Quick Chat | " .. p504
		else
			t1.Chat.text = "[MISSED] Quick Chat | No Echo"
		end
	end
end

do
	local function v2077()
		local Chat = t1.Chat
		local v2079 = t1.G.game()

		if not t12.AutoChat or type(v2079) ~= "table" or v2079.kind ~= "online" or v2079.id == nil then
			Chat.text = t12.AutoChat and type(v2079) == "table" and t1.Chess.live(v2079) and "[WAITING] Awaiting Match | Bot Game" or nil

			return
		end

		if Chat.gameId ~= v2079.id then
			Chat.gameId = v2079.id
			table.clear(Chat.greeted)
			table.clear(Chat.thanked)
		end

		if v2079.over ~= nil then
			if t1._listHas(t12.ChatActions, "Thank At End") and not Chat.thanked[v2079.id] then
				local v2080 = t1.Chat.pick(t12.EndMessage)

				if v2080 then
					t1.Chat.send(v2079, v2080, Chat.thanked)
				else
					Chat.text = "[WAITING] Awaiting Pick | End Message"
				end
			end
		elseif t1._listHas(t12.ChatActions, "Greet At Start") and not Chat.greeted[v2079.id] then
			if (tonumber(v2079.ply) or 0) <= 2 then
				local v2081 = t1.Chat.pick(t12.GreetMessage)

				if v2081 then
					t1.Chat.send(v2079, v2081, Chat.greeted)
				else
					Chat.text = "[WAITING] Awaiting Pick | Greeting"
				end
			end
		end
	end

	local s13 = "run"

	t1.Chat[s13] = v2077
	t1.Chat.pick = function(p506)
		if type(p506) == "string" then
			p506 = { p506 }
		end

		if type(p506) ~= "table" then
			return nil
		end

		local t145 = {}

		for _, v in ipairs(p506) do
			if type(v) == "string" and t1.G.chatIndex(v) ~= nil then
				t145[#t145 + 1] = v
			end
		end

		return #t145 > 0 and t145[math.random(1, #t145)] or nil
	end
	t1.Chat.status = function()
		return t1.Chat.text or t1.Chess.idle()
	end
	t1.Board = {}
	t1.Board.free = function()
		local v2086 = t1.Match.busy()

		if v2086 == "game" then
			return false, "Game In Progress"
		end

		if v2086 == "queue" then
			return false, "Auto Queue Searching"
		end

		if v2086 then
			return false, "Joining A Match"
		end

		return true
	end
	t1.Board.pzMove = function(p507, p508)
		local pz = p507.pz
		local ok, result = pcall(function()
			return p507.engine:getFen()
		end)

		if not ok or type(result) ~= "string" then
			return nil
		end

		local v2090 = not pz.live and type(pz.sol) == "table" and pz.sol[pz.step] or nil

		if type(v2090) ~= "string" then
			v2090 = t1.Brain.best(result, 1.5, "move", p508)

			if type(v2090) ~= "string" then
				return nil
			end
		end

		local Engine = t1.G.mod("Engine")
		local v2092 = Engine and Engine.deserialize(result)
		local v2093 = v2092 and Engine.fromUci(v2092, v2090)

		return v2093, v2090
	end
	t1.Board.myTurn = function(p509)
		local ok, result = pcall(function()
			return p509:isMyTurn()
		end)
		local v2096 = ok and result == true

		return v2096
	end
	t1.Puz = {
		text = nil,
		owner = "puzzles",
		solved = 0,
		missed = 0,
		counted = nil
	}
	t1.Puz[s13] = function()
		local Puz = t1.Puz

		if not t12.AutoPuzzles then
			t1.Seat.drop("puzzles")
			Puz.text = nil

			return
		end

		local v2098 = t1.G.session()

		if not t1.G.app() then
			Puz.text = "[WAITING] Awaiting Client"
			t1._wakeIn("puzzles", 2)

			return
		end

		local v2099 = v2098 and v2098.kind == "puzzle" and type(v2098.pz) == "table"
		local puzzles, v2101 = t1.Board.free("puzzles")

		if not puzzles then
			t1.Seat.drop("puzzles")
			Puz.text = "[WAITING] Awaiting Lobby | " .. v2101

			return
		end

		if t1.Seat.owner == "puzzles" and t1.Seat.contested("puzzles") and (not v2099 or v2098.pz.done) then
			t1.Seat.release("puzzles")
			Puz.text = t1.Seat.busyText()

			return
		end

		if not t1.Seat.lease("puzzles") then
			Puz.text = t1.Seat.busyText()

			return
		end

		if not v2099 then
			Puz.text = "[OPENING] Puzzles | Loading A Puzzle"

			if not t1.G.command({
				type = "openPuzzles"
			}) then
				Puz.text = "[RETRYING] Puzzles | Command Unavailable"
				t1._wakeIn("puzzles", 30)

				return
			end

			if t1._waitFor({ t1._sig.Event }, function()
				local v2102 = t1.G.session()

				return v2102 ~= nil and v2102.kind == "puzzle" and type(v2102.pz) == "table"
			end, 8) then
				t1._wake("puzzles")
			else
				Puz.text = "[RETRYING] Puzzles | No Puzzle Loaded"
				t1._wakeIn("puzzles", 3)
			end

			return
		end

		t1._wakeIn("puzzles", 1)

		local pz = v2098.pz
		local counted = tostring(type(pz.data) == "table" and pz.data.id or v2098)

		local function v2105()
			return t1.Running and t12.AutoPuzzles and t1.Seat.held("puzzles") and t1.G.session() == v2098 and not pz.done
		end

		if not (pz.done or pz.wrong) then
			if pz.busy or not t1.Board.myTurn(v2098) then
				Puz.text = "[WAITING] Awaiting Turn | Puzzle " .. counted

				return
			end

			local v2106 = #v2098.ucis

			local function v2107()
				return v2105() and #v2098.ucis == v2106
			end

			local v2108, v2109 = t1.Board.pzMove(v2098, v2107)

			if not v2108 then
				return
			end

			Puz.text = "[SOLVING] " .. v2109 .. " | Step " .. tostring(pz.step) .. ", " .. t1._timerTag("puzzles")

			if not t1._pause("puzzles", t1._roll(t12.PuzzlePace), v2107) then
				return
			end

			if not t1.Play.fire(v2108) then
				Puz.text = "[RETRYING] " .. v2109 .. " | Board Not Ready"
			end

			return
		end

		if Puz.counted ~= counted then
			Puz.counted = counted

			if pz.outcome == "solved" then
				Puz.solved += 1
			else
				Puz.missed += 1
			end
		end

		Puz.text = "[NEXT] Puzzle | " .. Puz.solved .. " Solved, " .. Puz.missed .. " Missed, " .. t1._timerTag("puzzles")

		if not t1._pause("puzzles", t1._roll(t12.PuzzleNextDelay), function()
			return t1.Running and t12.AutoPuzzles and t1.Seat.held("puzzles") and t1.G.session() == v2098
		end) then
			return
		end

		if t1.G.command({
			type = "nextPuzzle"
		}) then
			if not t1._waitFor({ t1._sig.Event }, function()
				return t1.G.session() ~= v2098
			end, 8) then
				Puz.text = "[RETRYING] Next Puzzle | No Puzzle Loaded"
				t1._wakeIn("puzzles", 3)
			end

			return
		end

		Puz.text = "[RETRYING] Next Puzzle | Command Unavailable"
		t1._wakeIn("puzzles", 30)
	end
end

t1.Puz.status = function()
	return t1.Goals.wrap(t1.Puz.text, t1.Goals.FOR.puzzles) or "[WAITING] Awaiting Puzzle"
end
t1.Rush = {
	text = nil,
	owner = "rush",
	runs = 0,
	best = 0,
	lastFinal = nil
}
t1.Rush.run = function()
	local Rush = t1.Rush

	if not t12.AutoRush then
		t1.Seat.drop("rush")
		Rush.text = nil

		return
	end

	local v2111 = t1.G.session()

	if not t1.G.app() then
		Rush.text = "[WAITING] Awaiting Client"
		t1._wakeIn("rush", 2)

		return
	end

	local v2112 = v2111 and v2111.kind == "rush" and type(v2111.pz) == "table"
	local run = v2112 and type(v2111.pz.run) == "table" and v2111.pz.run or nil

	if v2112 and run and not run.reason and not v2111.over then
		t1.Seat.lease("rush")
		t1._wakeIn("rush", 0.5)

		local pz = v2111.pz

		if pz.busy or pz.done or pz.wrong or not t1.Board.myTurn(v2111) then
			Rush.text = "[RUSHING] Puzzle " .. tostring(run.idx or "?") .. " | Score " .. tostring(run.score or 0)

			return
		end

		local v2115 = #v2111.ucis

		local function v2116()
			return t1.Running and t12.AutoRush and t1.G.session() == v2111 and #v2111.ucis == v2115 and not v2111.over
		end

		local v2117, v2118 = t1.Board.pzMove(v2111, v2116)

		if not v2117 then
			return
		end

		Rush.text = "[RUSHING] " .. v2118 .. " | Score " .. tostring(run.score or 0) .. ", " .. t1._timerTag("rush")

		if t1._pause("rush", t1._roll(t12.RushPace), v2116) then
			t1.Play.fire(v2117)

			return
		end

		return
	end

	if run and run ~= Rush.lastFinal then
		if not run.final then
			Rush.text = "[SUBMITTING] Puzzle Rush | Score " .. tostring(run.score or 0)
			t1._wakeIn("rush", 1)

			return
		end

		Rush.lastFinal = run
		Rush.runs += 1
		Rush.best = math.max(Rush.best, tonumber(run.final.score) or tonumber(run.score) or 0)

		local runs = Rush.runs
		local tostring_ = tostring
		local score = run.final.score or run.score

		Rush.text = "[FINISHED] Run " .. runs .. " | Score " .. tostring_(score or 0) .. ", Best " .. Rush.best
	end

	local rush, v2123 = t1.Board.free("rush")

	if not rush then
		t1.Seat.drop("rush")
		Rush.text = "[WAITING] Awaiting Lobby | " .. v2123

		return
	end

	if t1.Seat.owner == "rush" and t1.Seat.contested("rush") then
		t1.Seat.release("rush")
		Rush.text = t1.Seat.busyText()

		return
	end

	if not t1.Seat.lease("rush") then
		Rush.text = t1.Seat.busyText()

		return
	end

	local function v2124()
		return t1.Running and t12.AutoRush and t1.Seat.held("rush") and t1.Board.free("rush")
	end

	if Rush.runs > 0 then
		Rush.text = "[WAITING] Awaiting Delay | Next Run In " .. t1._timerTag("rush")

		if not t1._pause("rush", t1._roll(t12.RushRestart), v2124) then
			return
		end
	end

	Rush.text = "[STARTING] Puzzle Rush | " .. tostring(t12.RushMode)

	if t1.G.command({
		type = "openRush"
	}) then
		if t1.G.command({
			type = "startRush",
			mode = t9[t12.RushMode] or "surv"
		}) then
			if t1._waitFor({ t1._sig.Event }, function()
				local v2125 = t1.G.session()

				return v2125 ~= nil and v2125.kind == "rush" and type(v2125.pz) == "table" and type(v2125.pz.run) == "table" and not v2125.pz.run.reason
			end, 8) then
				Rush.text = "[RUSHING] " .. tostring(t12.RushMode) .. " | Run Started"
				t1._wake("rush")
			else
				Rush.text = "[RETRYING] Puzzle Rush | No Run Started"
				t1._wakeIn("rush", 4)
			end

			return
		end
	end

	Rush.text = "[RETRYING] Puzzle Rush | Command Unavailable"
	t1._wakeIn("rush", 30)
end
t1.Rush.status = function()
	return t1.Rush.text or "[WAITING] Awaiting Run"
end
t1.Les = {
	text = nil,
	owner = "lessons",
	done = nil,
	sent = {}
}
t1.Les.load = function()
	if t1.Les.done then
		return t1.Les.done
	end

	local v2126 = t1.G.request({
		type = "learnInfo"
	})

	if type(v2126) ~= "table" or not v2126.ok or type(v2126.done) ~= "table" then
		return nil
	end

	local done = {}

	for _, v in ipairs(v2126.done) do
		done[v] = true
	end

	t1.Les.done = done

	return done
end
t1.Les.next = function(p510)
	local Courses = t1.G.mod("Courses")
	local list = Courses and type(Courses.list) == "table" and Courses.list or {}

	for _, v in ipairs(list) do
		if type(v) ~= "table" or v.tutorial or type(v.lessons) ~= "table" then
			continue
		end

		for _, lesson in ipairs(v.lessons) do
			if type(lesson) ~= "table" or not lesson.id or p510[lesson.id] or t1.Les.sent[lesson.id] then
				continue
			end

			return lesson
		end
	end

	return nil
end
t1.Les.run = function()
	local Les = t1.Les

	if not t12.AutoLessons then
		t1.Study.drop("lessons")
		Les.text = nil

		return
	end

	local v2137 = t1.Les.load()

	if not v2137 then
		Les.text = "[WAITING] Awaiting Server | Lesson List"
		t1._wakeIn("lessons", 10)

		return
	end

	local v2138 = t1.Les.next(v2137)

	if not v2138 then
		Les.text = "[DONE] Lessons | All Complete"

		return
	end

	local v2139 = tostring(v2138.title or t1._title(v2138.id))
	local s14 = "busy"

	t1.Study.run("lessons", function()
		Les.text = "[STUDYING] " .. v2139 .. " | " .. t1._timerTag("lessons")

		local function v2141()
			return t1.Running and t12.AutoLessons and t1.Study.held("lessons")
		end

		if not t1._pause("lessons", t1._roll(t12.LessonPace), v2141) then
			s14 = "stopped"

			return
		end

		local v2142 = t1.G.request({
			type = "learnDone",
			id = v2138.id
		})

		t1.Les.sent[v2138.id] = true
		s14 = v2142 ~= nil and "ok" or "silent"
	end)

	if s14 == "busy" then
		Les.text = t1.Study.busyText()
	elseif s14 == "ok" then
		v2137[v2138.id] = true
		Les.text = "[COMPLETED] " .. v2139 .. " | Next Lesson"
		t1._wake("lessons")
	elseif s14 == "silent" then
		Les.text = "[RETRYING] " .. v2139 .. " | No Answer"
		t1.Les.sent[v2138.id] = nil
		t1._wakeIn("lessons", 5)
	end
end
t1.Les.status = function()
	return t1.Les.text or "[WAITING] Awaiting Lessons"
end
t1.Reward = {
	text = nil,
	claimed = 0,
	codes = {},
	tries = {}
}
t1.Reward.goal = function(p511, p512)
	local v2143 = type(p511.g) == "table" and tonumber(p511.g[p512.id])

	if v2143 then
		return v2143
	end

	local Config = t1.G.mod("Config")

	if Config and type(Config.taskGoal) == "function" and p512.def then
		local v2145, v2146 = t1.call(Config.taskGoal, p512.def, p511.day)

		if v2145 and tonumber(v2146) then
			return tonumber(v2146)
		end
	end

	return p512.goal
end
t1.Reward.weekly = function()
	local v2147 = t1.G.tasks()
	local w = v2147 and type(v2147.w) == "table" and v2147.w or nil

	if not w then
		return true, nil
	end

	local v2149 = tonumber(w.p) or 0
	local v2150 = tonumber(w.goal)

	if not w.c and v2150 and v2150 <= v2149 then
		local v2151 = t1.G.request({
			type = "claimTask",
			id = "weekly"
		})

		t1.G.applyReply(v2151)

		if type(v2151) == "table" and v2151.ok then
			t1.Reward.claimed += 1
		end

		local v2152 = t1.G.tasks() or v2147

		w = type(v2152.w) == "table" and v2152.w or w
		v2149 = tonumber(w.p) or v2149
		v2150 = tonumber(w.goal) or v2150
	end

	local v2153 = w.c == true
	local v2154 = v2153
	local v2155 = v2153 and "Claimed"

	if not v2155 then
		v2155 = math.min(v2149, v2150 or v2149) .. "/" .. tostring(v2150 or "?")
	end

	return v2154, "Weekly " .. v2155
end
t1.Reward.tasks = function()
	local v2156 = t1.G.tasks()

	if not v2156 then
		return nil
	end

	local t146 = {}
	local v2158 = true

	for _, v in ipairs(t1.G.taskDefs()) do
		local v2161 = tonumber(type(v2156.p) == "table" and v2156.p[v.id]) or 0
		local v2162 = type(v2156.c) == "table" and v2156.c[v.id] == true
		local v2163 = t1.Reward.goal(v2156, v)

		if not v2162 and v2163 <= v2161 then
			local v2164 = t1.G.request({
				type = "claimTask",
				id = v.id
			})

			t1.G.applyReply(v2164)

			if type(v2164) == "table" and v2164.ok then
				t1.Reward.claimed += 1
			end

			v2156 = t1.G.tasks() or v2156
			v2162 = type(v2156.c) == "table" and v2156.c[v.id] == true
		end

		if not v2162 then
			v2158 = false
		end

		local v2165 = #t146 + 1
		local v2166 = t1._title(v.id)
		local v2167 = v2162 and "Claimed"

		t146[v2165] = v2166 .. " " .. (v2167 or math.min(v2161, v2163) .. "/" .. v2163)
	end

	return v2158, table.concat(t146, ", ")
end
t1.Reward.redeem = function()
	local n71 = 0
	local v2169 = false

	for _, redeemCode in ipairs(t12.RedeemCodes) do
		if not t1.Reward.codes[redeemCode] then
			local v2172 = t1.G.request({
				type = "redeemCode",
				code = redeemCode
			})

			if type(v2172) == "table" and v2172.needGroup then
				v2169 = true

				break
			end

			if type(v2172) == "table" and v2172.ok then
				t1.Reward.codes[redeemCode] = "Redeemed"
				t1.G.applyReply(v2172)
			elseif type(v2172) == "table" then
				t1.Reward.codes[redeemCode] = t1.G.reason(v2172)
			else
				t1.Reward.tries[redeemCode] = (t1.Reward.tries[redeemCode] or 0) + 1

				if t1.Reward.tries[redeemCode] >= 3 then
					t1.Reward.codes[redeemCode] = "No Answer"
				else
					n71 += 1
				end
			end

			task.wait(1)
		end
	end

	return n71, v2169
end
t1.Reward.run = function()
	local Reward = t1.Reward

	if not t12.AutoReward then
		Reward.text = nil

		return
	end

	if #t12.ClaimRewards == 0 then
		Reward.text = "[WAITING] Awaiting Selection | Rewards"

		return
	end

	if not t1.G.tasks() then
		Reward.text = "[WAITING] Awaiting Tasks"
		t1._wakeIn("reward", 30)

		return
	end

	local t147 = {}
	local n72 = 0

	if t1._listHas(t12.ClaimRewards, "Codes") and #t12.RedeemCodes > 0 then
		local v2176, v2177 = t1.Reward.redeem()

		if v2177 then
			t147[#t147 + 1] = "Codes Need The 1 Elo Chess Group"
			n72 += 1
			t1._wakeIn("reward", 120)
		elseif v2176 > 0 then
			t147[#t147 + 1] = v2176 .. " Codes Unanswered"
			n72 += 1
			t1._wakeIn("reward", 15)
		end
	end

	local v2178 = true

	if t1._listHas(t12.ClaimRewards, "Daily Tasks") then
		local v2179

		v2178, v2179 = t1.Reward.tasks()

		if v2179 then
			t147[#t147 + 1] = v2179
		end
	end

	if t1._listHas(t12.ClaimRewards, "Weekly Quest") then
		local v2180, v2181 = t1.Reward.weekly()

		if v2181 then
			t147[#t147 + 1] = v2181
		end

		v2178 = v2178 and v2180
	end

	if v2178 and n72 == 0 then
		local Cosmetics = t1.G.mod("Cosmetics")
		local s15 = ""

		if Cosmetics and type(Cosmetics.dayOf) == "function" and type(Cosmetics.resetAt) == "function" then
			local serverTimeNow = workspace:GetServerTimeNow()
			local ok, result = pcall(function()
				return Cosmetics.resetAt(Cosmetics.dayOf(serverTimeNow))
			end)

			if ok and tonumber(result) then
				local v2187 = math.max(0, result - serverTimeNow)

				s15 = ", Resets In " .. math.floor(v2187 / 3600) .. "h " .. math.floor(v2187 % 3600 / 60) .. "m"
				t1._wakeIn("reward", math.min(v2187 + 5, 3600))
			end
		end

		Reward.text = "[DONE] Rewards | " .. (t1.Reward.claimed > 0 and t1.Reward.claimed .. " Claimed" or "All Claimed") .. s15
	else
		Reward.text = "[WAITING] Awaiting Progress | " .. table.concat(t147, ", ")
	end
end
t1.Reward.status = function()
	return t1.Reward.text or "[WAITING] Awaiting Tasks"
end
t1.Buy = {
	text = nil,
	bought = 0,
	opened = 0,
	turn = 0,
	bar = nil
}
t1.Buy.showBar = function(p513, p514, p515)
	local bar = t1.Buy.bar

	if not bar then
		return
	end

	pcall(function()
		bar:SetValue(p515 and math.floor(math.clamp(p513 / math.max(p514, 1), 0, 1) * 100) or 100)

		local v2189 = bar
		local SetText = bar.SetText
		local v2191 = p515

		if v2191 then
			local v2192 = " / " .. p514 .. " tokens for " .. p515

			v2191 = tostring(p513) .. v2192
		end

		SetText(v2189, v2191 or "Nothing left to buy")
	end)
end
t1.Buy.owns = function(p516, p517)
	if type(p516.owns) ~= "function" then
		return false
	end

	local v2193, v2194 = t1.call(p516.owns, p517)

	return v2193 and v2194 == true
end
t1.Buy.offers = function(p518)
	local Cosmetics = t1.G.mod("Cosmetics")

	if not Cosmetics or type(Cosmetics.dailyShop) ~= "function" or type(Cosmetics.dayOf) ~= "function" or type(Cosmetics.BY_ID) ~= "table" then
		return {}
	end

	local ok, result = pcall(function()
		return Cosmetics.dailyShop(Cosmetics.dayOf(workspace:GetServerTimeNow()))
	end)

	if not ok or type(result) ~= "table" then
		return {}
	end

	local t148 = {}

	for _, v in ipairs(result) do
		local v2201 = type(v) == "table" and Cosmetics.BY_ID[v.id]

		if type(v2201) == "table" and not t1.Buy.owns(p518, v2201.id) and t1._listHas(t12.BuyRarities, t1.G.rarityName(v2201.rarity)) then
			t148[#t148 + 1] = {
				kind = "shop",
				item = v2201,
				name = tostring(v2201.name or v2201.id),
				price = tonumber(v.price) or 0,
				rank = t1.G.rarityRank(v2201.rarity)
			}
		end
	end

	return t148
end
t1.Buy.crateMissing = function(p519, p520, p521)
	local v2202 = type(p520.CRATE_POOL) == "table" and p520.CRATE_POOL[p521] or nil

	if type(v2202) ~= "table" then
		return nil
	end

	for _, v in pairs(v2202) do
		local ipairs_ = ipairs
		local v2206 = type(v) == "table" and v or {}

		for _, v2 in ipairs_(v2206) do
			if type(v2) == "table" and v2.id and not t1.Buy.owns(p519, v2.id) then
				return true
			end
		end
	end

	return false
end

do
	t1.Buy.crates = function(p522)
		local Cosmetics = t1.G.mod("Cosmetics")
		local v2210 = Cosmetics and tonumber(Cosmetics.CRATE_PRICE) or 10
		local ITEMS = Cosmetics and type(Cosmetics.ITEMS) == "table" and Cosmetics.ITEMS or nil
		local t149 = {}
		local v2213, v2214, v2215 = ipairs(t1.G.crates())
		local v2216 = geniter(v2213, v2214, v2215)

		while true do
			local v2217 = table.pack(v2216())

			if not v2217[1] then
				break
			end

			local v2218 = v2217[3]
			local v2219 = Cosmetics
			local v2220, ipairs_, v2222, ok, result, v2225

			if not v2219 then
				if v2219 == nil and t1._listHas(t12.CrateTypes, v2218.crate) then
					v2220 = ITEMS == nil
					ipairs_ = ipairs
					v2222 = ITEMS or {}

					for _, v in ipairs_(v2222) do
						if not (type(v) ~= "table" or v.free) then
							if not (v.vip or v.tour or type(Cosmetics.crateOf) ~= "function") then
								ok, result = pcall(Cosmetics.crateOf, v)

								if ok and type(result) == "table" and result.id == v2218.id and not t1.Buy.owns(p522, v.id) then
									v2220 = true

									break
								end
							end
						end
					end

					if v2220 then
						v2225 = #t149 + 1
						t149[v2225] = {
							kind = "crate",
							id = v2218.id,
							name = v2218.crate,
							price = v2210,
							rank = 0
						}
					end
				end

				continue
			end

			local exitTo2

			while true do
				local v2229 = t1._listHas(t12.CrateTypes, v2218.crate)
				local exitTo

				while true do
					v2229 = v2229 and t1.Buy.crateMissing(p522, Cosmetics, v2218.id)

					if v2229 == nil then
						exitTo = 1

						break
					end

					if v2229 then
						t149[#t149 + 1] = {
							kind = "crate",
							id = v2218.id,
							name = v2218.crate,
							price = v2210,
							rank = 0
						}
					end

					local v2231 = table.pack(v2216())

					if v2231[1] then
						v2218 = v2231[3]
						v2229 = Cosmetics

						if not v2229 then
							continue
						end

						exitTo = 2

						break
					end

					break
				end

				if exitTo == 1 then
					exitTo2 = 1

					break
				elseif exitTo == 2 then
					continue
				end

				break
			end

			if exitTo2 == 1 then
				if t1._listHas(t12.CrateTypes, v2218.crate) then
					v2220 = ITEMS == nil
					ipairs_ = ipairs
					v2222 = ITEMS or {}

					for _, v in ipairs_(v2222) do
						if not (type(v) ~= "table" or v.free) then
							if not (v.vip or v.tour or type(Cosmetics.crateOf) ~= "function") then
								ok, result = pcall(Cosmetics.crateOf, v)

								if ok and type(result) == "table" and result.id == v2218.id and not t1.Buy.owns(p522, v.id) then
									v2220 = true

									break
								end
							end
						end
					end

					if v2220 then
						v2225 = #t149 + 1
						t149[v2225] = {
							kind = "crate",
							id = v2218.id,
							name = v2218.crate,
							price = v2210,
							rank = 0
						}
					end
				end

				continue
			end

			break
		end

		return t149
	end
end

do
	t1.Buy.run = function()
		local Buy = t1.Buy

		if not t12.AutoBuy then
			Buy.text = nil

			return
		end

		local v2235 = t1.G.app()

		if not v2235 or type(v2235.tasks) ~= "table" then
			Buy.text = "[WAITING] Awaiting Shop"
			t1._wakeIn("buy", 30)

			return
		end

		if #t12.BuySources == 0 then
			Buy.text = "[WAITING] Awaiting Selection | Buy From"

			return
		end

		local t150 = {}

		if t1._listHas(t12.BuySources, "Daily Shop") and #t12.BuyRarities > 0 then
			local v2237 = t1.Buy.offers(v2235)

			table.sort(v2237, function(p523, p524)
				if t12.BuyOrder ~= "Cheapest First" then
					if p523.rank ~= p524.rank then
						return p523.rank > p524.rank
					end
				elseif p523.price ~= p524.price then
					return p523.price < p524.price
				end

				return p523.name < p524.name
			end)

			for _, v in ipairs(v2237) do
				t150[#t150 + 1] = v
			end
		end

		if t1._listHas(t12.BuySources, "Crates") and #t12.CrateTypes > 0 then
			local v2240 = t1.Buy.crates(v2235)

			if #v2240 > 0 then
				Buy.turn = Buy.turn % #v2240 + 1
				t150[#t150 + 1] = v2240[Buy.turn]
			end
		end

		local v2241 = t1.G.tokens()

		if #t150 == 0 then
			t1.Buy.showBar(v2241, 1, nil)
			Buy.text = "[DONE] Auto Buy | Everything Chosen Owned, " .. Buy.bought + Buy.opened .. " Bought"
			t1._wakeIn("buy", 600)

			return
		end

		local v2242 = t150[1]

		t1.Buy.showBar(v2241, v2242.price + t12.TokenReserve, v2242.name)

		if v2241 - t12.TokenReserve < v2242.price then
			Buy.text = "[WAITING] Awaiting Tokens | " .. v2241 .. "/" .. v2242.price + t12.TokenReserve .. " For " .. v2242.name

			return
		end

		Buy.text = "[BUYING] " .. v2242.name .. " | " .. v2242.price .. " Tokens"
		t1._wake("status")

		if v2242.kind == "shop" then
			local v2243 = t1.G.request({
				type = "buyItem",
				id = v2242.item.id
			})

			t1.G.applyReply(v2243)

			if type(v2243) == "table" and v2243.ok then
				Buy.bought += 1
				Buy.newest = v2242.item.id
				Buy.text = "[BOUGHT] " .. v2242.name .. " | " .. Buy.bought .. " This Session"
				t1._wake("equip")
				t1._wakeIn("buy", 1)
			else
				Buy.text = "[RETRYING] " .. v2242.name .. " | " .. t1.G.reason(v2243)
				t1._wakeIn("buy", 15)
			end

			return
		end

		local v2244 = t1.G.shop()

		if not v2244 or type(v2244.openCrate) ~= "function" then
			Buy.text = "[WAITING] Awaiting Shop | Crates Loading"
			t1._wakeIn("buy", 30)

			return
		end

		t1.call(v2244.openCrate, v2242.id)

		if not t1._waitFor({ t1._sig.Event }, function()
			return t1.G.tokens() < v2241
		end, 4) then
			Buy.text = "[RETRYING] " .. v2242.name .. " | Tokens Unchanged"
			t1._wakeIn("buy", 10)

			return
		end

		Buy.opened += 1

		if t12.CrateReel == "Watch Reel" then
			task.wait(5)
		else
			for _, v in ipairs({
				0.1,
				0.3
			}) do
				task.wait(v)

				if type(v2244.reel) == "table" and type(v2244.reel.finish) == "function" then
					t1.call(v2244.reel.finish)
				end
			end
		end

		if not t1.Running or not t12.AutoBuy then
			return
		end

		Buy.text = "[OPENED] " .. v2242.name .. " | " .. Buy.opened .. " This Session"
		t1._wake("equip")
		t1._wakeIn("buy", 1)
	end
end

t1.Buy.status = function()
	return t1.Buy.text or "[WAITING] Awaiting Shop"
end
t1.Equip = {
	text = nil,
	equipped = 0
}

do
	local function current(p525, p526)
		if p526 == "board" and type(p525.settings) == "table" and p525.settings.theme then
			return p525.settings.theme
		end

		return type(p525.cos) == "table" and type(p525.cos.eq) == "table" and p525.cos.eq[p526] or nil
	end

	t1.Equip.current = current
end

do
	t1.Equip.best = function(p527, p528)
		local Cosmetics = t1.G.mod("Cosmetics")
		local v2249 = Cosmetics and type(Cosmetics.BY_TYPE) == "table" and Cosmetics.BY_TYPE[p528]

		if type(v2249) ~= "table" then
			return nil
		end

		if t12.EquipRule == "Newest Owned" then
			local inv = type(p527.cos) == "table" and type(p527.cos.inv) == "table" and p527.cos.inv or {}

			for i = #inv, 1, -1 do
				local v2252 = Cosmetics.BY_ID[inv[i]]

				if type(v2252) == "table" and v2252.type == p528 then
					return v2252
				end
			end

			return nil
		end

		local v2253
		local n73 = -1

		for _, v in ipairs(v2249) do
			if type(v) == "table" and not v.free and t1.Buy.owns(p527, v.id) then
				local v2257 = t1.G.rarityRank(v.rarity)

				if n73 < v2257 then
					v2253 = v
					n73 = v2257
				end
			end
		end

		return v2253
	end
end

do
	t1.Equip.run = function()
		local Equip = t1.Equip

		if not t12.AutoEquip then
			Equip.text = nil

			return
		end

		if #t12.EquipTypes == 0 then
			Equip.text = "[WAITING] Awaiting Selection | Slots"

			return
		end

		local v2259 = t1.G.app()
		local v2260 = t1.G.shop()

		if not v2259 or not v2260 or type(v2260.equip) ~= "function" or type(v2259.cos) ~= "table" then
			Equip.text = "[WAITING] Awaiting Inventory"
			t1._wakeIn("equip", 30)

			return
		end

		local t151 = {}

		for _, v in ipairs(t1.G.categories()) do
			if not t12.AutoEquip or not t1.Running then
				return
			end

			if t1._listHas(t12.EquipTypes, v.name) then
				local v2264 = t1.Equip.best(v2259, v.id)

				if v2264 and t1.Equip.current(v2259, v.id) ~= v2264.id then
					t1.call(v2260.equip, v2264)

					if t1.Equip.current(v2259, v.id) == v2264.id then
						Equip.equipped += 1
					end
				end

				t151[#t151 + 1] = v.name .. " " .. (v2264 and tostring(v2264.name) or "Default")
			end
		end

		Equip.text = "[EQUIPPED] " .. Equip.equipped .. " Changed | " .. table.concat(t151, ", ")
	end
end

t1.Equip.status = function()
	return t1.Equip.text or "[WAITING] Awaiting Inventory"
end
t1.Spoof = {
	text = nil,
	conns = {},
	labels = setmetatable({}, {
		__mode = "k"
	}),
	watched = {},
	nWatched = 0,
	pruneAt = 512,
	on = nil,
	hum = nil,
	names = {},
	pats = {}
}
t1.Spoof.LABELS = {
	TextLabel = true,
	TextButton = true
}
t1.Spoof.IMAGES = {
	ImageLabel = true,
	ImageButton = true
}
t1.Spoof.LOGO = "rbxassetid://102611351019145"
t1.Spoof.prepare = function()
	local Spoof = t1.Spoof

	table.clear(Spoof.names)
	table.clear(Spoof.pats)

	for _, v in ipairs({
		LocalPlayer.Name,
		LocalPlayer.DisplayName
	}) do
		if not (v == "" or v == t12.SpoofName or table.find(Spoof.names, v)) then
			Spoof.names[#Spoof.names + 1] = v
			Spoof.pats[#Spoof.pats + 1] = "%f[%w_]" .. v:gsub("%p", "%%%0") .. "%f[^%w_]"
		end
	end

	Spoof.rep = t12.SpoofName:gsub("%%", "%%%%")
	Spoof.uid = tostring(LocalPlayer.UserId)
	Spoof.logo = t1.Hub and type(t1.Hub.BrandLogo) == "string" and t1.Hub.BrandLogo or Spoof.LOGO
end
t1.Spoof.isMine = function(p529)
	local Spoof = t1.Spoof

	if type(p529) ~= "string" or Spoof.uid == nil then
		return false
	end

	local v2269 = string.lower(p529) .. "&"

	if v2269:find("rbxthumb://", 1, true) == 1 then
		return v2269:find("type=avatar", 1, true) ~= nil and v2269:find("id=" .. Spoof.uid .. "&", 1, true) ~= nil
	end

	return v2269:find("-thumbnail/", 1, true) ~= nil and v2269:find("userid=" .. Spoof.uid .. "&", 1, true) ~= nil
end
t1.Spoof.swap = function(p530)
	local Spoof = t1.Spoof
	local v2271 = false
	local v2272, v2273, v2274 = ipairs(Spoof.names)
	local v2275 = geniter(v2272, v2273, v2274)

	while true do
		local v2276 = table.pack(v2275())

		if not v2276[1] then
			break
		elseif p530:find(v2276[3], 1, true) then
			v2271 = true

			break
		end
	end

	if not v2271 then
		return p530
	end

	local v2277, v2278, v2279 = ipairs(Spoof.pats)

	for _, v in v2277, v2278, v2279 do
		p530 = p530:gsub(v, Spoof.rep)
	end

	return p530
end
t1.Spoof.prune = function()
	local Spoof = t1.Spoof
	local nWatched = 0

	for k, v in pairs(Spoof.watched) do
		if k:IsDescendantOf(game) then
			nWatched += 1
		else
			pcall(function()
				v:Disconnect()
			end)
			Spoof.watched[k] = nil
			Spoof.labels[k] = nil
		end
	end

	local pruneAt = math.max(512, nWatched * 2)

	Spoof.nWatched = nWatched
	Spoof.pruneAt = pruneAt
end
t1.Spoof.fix = function(p531)
	local Spoof = t1.Spoof

	if not Spoof.on or not t1.Running or not p531.Parent then
		return
	end

	if not Spoof.watched[p531] then
		Spoof.watched[p531] = p531:GetPropertyChangedSignal(Spoof.IMAGES[p531.ClassName] and "Image" or "Text"):Connect(function()
			if t1.Running and Spoof.on then
				Spoof.fix(p531)
			end
		end)
		Spoof.nWatched += 1

		if Spoof.pruneAt <= Spoof.nWatched then
			Spoof.prune()
		end
	end

	if Spoof.IMAGES[p531.ClassName] then
		local v2288 = Spoof.labels[p531]
		local Image = p531.Image

		if not v2288 or Image ~= v2288.set then
			if not Spoof.isMine(Image) then
				Spoof.labels[p531] = nil

				return
			end

			Spoof.labels[p531] = {
				orig = Image,
				set = Spoof.logo,
				img = true
			}
			p531.Image = Spoof.logo

			return
		end

		return
	end

	local v2290 = Spoof.labels[p531]
	local Text = p531.Text

	if type(Text) == "string" then
		if not v2290 or Text ~= v2290.set then
			local v2292 = Spoof.swap(Text)

			if v2292 ~= Text then
				Spoof.labels[p531] = {
					orig = Text,
					set = v2292
				}
				p531.Text = v2292

				return
			end

			Spoof.labels[p531] = nil

			return
		end
	end
end
t1.Spoof.fits = function(p532)
	local v2293 = t1.Spoof.IMAGES[p532.ClassName]

	if not (v2293 or t1.Spoof.LABELS[p532.ClassName]) then
		return false
	end

	if v2293 and not t1._listHas(t12.SpoofIn, "Avatar Picture") then
		return false
	end

	if p532:IsDescendantOf(workspace) then
		return (v2293 or t1._listHas(t12.SpoofIn, "World Text")) and (p532:FindFirstAncestorWhichIsA("SurfaceGui") ~= nil or p532:FindFirstAncestorWhichIsA("BillboardGui") ~= nil)
	end

	return v2293 or t1._listHas(t12.SpoofIn, "Screen Text")
end
t1.Spoof.watch = function(p533)
	local Spoof = t1.Spoof

	for _, descendant in ipairs(p533:GetDescendants()) do
		if (Spoof.LABELS[descendant.ClassName] or Spoof.IMAGES[descendant.ClassName]) and Spoof.fits(descendant) then
			Spoof.fix(descendant)
		end
	end

	Spoof.conns[#Spoof.conns + 1] = p533.DescendantAdded:Connect(function(descendant)
		if Spoof.on and t1.Running then
			if Spoof.LABELS[descendant.ClassName] or Spoof.IMAGES[descendant.ClassName] then
				task.defer(function()
					if Spoof.fits(descendant) then
						Spoof.fix(descendant)
					end
				end)
			end
		end
	end)
end

do
	t1.Spoof.overhead = function()
		local Spoof = t1.Spoof

		if Spoof.on then
			if t1._listHas(t12.SpoofIn, "Overhead Name") then
				local Character = LocalPlayer.Character
				local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

				if not Humanoid then
					return
				end

				if not Spoof.hum or Spoof.hum.h ~= Humanoid then
					Spoof.hum = {
						h = Humanoid,
						orig = Humanoid.DisplayName
					}
				end

				Spoof.hum.set = t12.SpoofName
				Humanoid.DisplayName = t12.SpoofName

				return
			end
		end
	end
end

do
	local function release()
		local Spoof = t1.Spoof

		Spoof.on = nil

		for _, conn in ipairs(Spoof.conns) do
			pcall(function()
				conn:Disconnect()
			end)
		end

		table.clear(Spoof.conns)

		for _, v in pairs(Spoof.watched) do
			pcall(function()
				v:Disconnect()
			end)
		end

		table.clear(Spoof.watched)
		Spoof.nWatched = 0
		Spoof.pruneAt = 512

		for k, label in pairs(Spoof.labels) do
			pcall(function()
				if not k.Parent then
					return
				end

				if not label.img then
					if k.Text == label.set then
						k.Text = label.orig
					end
				elseif k.Image == label.set then
					k.Image = label.orig
				end
			end)
		end

		table.clear(Spoof.labels)

		local hum = Spoof.hum

		Spoof.hum = nil

		if hum then
			pcall(function()
				if hum.h.Parent and hum.h.DisplayName == hum.set then
					hum.h.DisplayName = hum.orig
				end
			end)
		end
	end

	t1.Spoof.release = release
end

t1.Spoof.count = function()
	local n74 = 0
	local n75 = 0

	for _, label in pairs(t1.Spoof.labels) do
		if label.img then
			n75 += 1
		else
			n74 += 1
		end
	end

	return n74 .. " Labels, " .. n75 .. " Pictures"
end

do
	t1.Spoof.run = function()
		local Spoof = t1.Spoof

		if not t12.NameSpoof then
			Spoof.release()
			Spoof.text = nil

			return
		end

		if t12.SpoofName == "" then
			Spoof.release()
			Spoof.text = "[WAITING] Awaiting Name | Spoof Name"

			return
		end

		if #t12.SpoofIn == 0 then
			Spoof.release()
			Spoof.text = "[WAITING] Awaiting Selection | Spoof In"

			return
		end

		local on = t12.SpoofName .. "|" .. table.concat(t12.SpoofIn, ",")

		if Spoof.on ~= on then
			Spoof.release()
			Spoof.on = on

			local ok, result = pcall(function()
				Spoof.prepare()

				local PlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				local v2318 = t1._listHas(t12.SpoofIn, "Avatar Picture")

				if PlayerGui and (v2318 or t1._listHas(t12.SpoofIn, "Screen Text")) then
					Spoof.watch(PlayerGui)
				end

				if v2318 or t1._listHas(t12.SpoofIn, "World Text") then
					Spoof.watch(workspace)
				end

				if t1._listHas(t12.SpoofIn, "Overhead Name") then
					Spoof.conns[#Spoof.conns + 1] = LocalPlayer.CharacterAdded:Connect(function(character)
						task.spawn(function()
							character:WaitForChild("Humanoid", 10)

							if t1.Running then
								Spoof.overhead()
							end
						end)
					end)
					Spoof.overhead()
				end
			end)

			if not ok then
				Spoof.release()
				error(result, 0)
			end
		end

		Spoof.text = "[SPOOFING] " .. t12.SpoofName .. " | " .. Spoof.count()
	end
end

t1.Spoof.status = function()
	if t1.Spoof.on then
		return "[SPOOFING] " .. t12.SpoofName .. " | " .. t1.Spoof.count()
	end

	return t1.Spoof.text or "[WAITING] Awaiting Name"
end
t1.WORKERS = {
	"play",
	"ponder",
	"draws",
	"assist",
	"pzassist",
	"eval",
	"bestesp",
	"threatesp",
	"autoesp",
	"playassist",
	"grades",
	"control",
	"prefs",
	"queue",
	"bots",
	"tour",
	"challenges",
	"chat",
	"puzzles",
	"rush",
	"lessons",
	"reward",
	"buy",
	"equip",
	"spoof"
}
t1._wakeHandlers.play = v134("play", t1.Play.run, t1.Play)
t1._wakeHandlers.ponder = v134("ponder", t1.Ponder.run, t1.Ponder)
t1._wakeHandlers.draws = v134("draws", t1.Draw.run, t1.Draw)
t1._wakeHandlers.assist = v134("assist", t1.Assist.run, t1.Assist)
t1._wakeHandlers.pzassist = v134("pzassist", t1.PzAssist.run, t1.PzAssist)
t1._wakeHandlers.eval = v134("eval", t1.Eval.run, t1.Eval)
t1._wakeHandlers.bestesp = v134("bestesp", t1.BestEsp.run, t1.BestEsp)
t1._wakeHandlers.threatesp = v134("threatesp", t1.ThreatEsp.run, t1.ThreatEsp)
t1._wakeHandlers.autoesp = v134("autoesp", t1.AutoEsp.run, t1.AutoEsp)
t1._wakeHandlers.playassist = v134("playassist", t1.PlayAssist.run, t1.PlayAssist)
t1._wakeHandlers.grades = v134("grades", t1.Grade.run, t1.Grade)
t1._wakeHandlers.control = v134("control", t1.Control.run, t1.Control)
t1._wakeHandlers.prefs = v134("prefs", t1.Prefs.run, t1.Prefs)
t1._wakeHandlers.queue = v134("queue", t1.Q.run, t1.Q)
t1._wakeHandlers.bots = v134("bots", t1.Bots.run, t1.Bots)
t1._wakeHandlers.tour = v134("tour", t1.Tour.run, t1.Tour)
t1._wakeHandlers.challenges = v134("challenges", t1.Chal.run, t1.Chal)
t1._wakeHandlers.chat = v134("chat", t1.Chat.run, t1.Chat)
t1._wakeHandlers.puzzles = v134("puzzles", t1.Puz.run, t1.Puz)
t1._wakeHandlers.rush = v134("rush", t1.Rush.run, t1.Rush)
t1._wakeHandlers.lessons = v134("lessons", t1.Les.run, t1.Les)
t1._wakeHandlers.reward = v134("reward", t1.Reward.run, t1.Reward)
t1._wakeHandlers.buy = v134("buy", t1.Buy.run, t1.Buy)
t1._wakeHandlers.spoof = v134("spoof", t1.Spoof.run, t1.Spoof)
t1._wakeHandlers.equip = v134("equip", t1.Equip.run, t1.Equip)
t1.BOARD_WORKERS = {
	"play",
	"ponder",
	"draws",
	"assist",
	"pzassist",
	"eval",
	"bestesp",
	"threatesp",
	"autoesp",
	"playassist",
	"grades",
	"control",
	"chat",
	"queue",
	"bots",
	"puzzles",
	"rush",
	"lessons"
}
t1._wakeHandlers.board = function()
	for _, boardWorker in ipairs(t1.BOARD_WORKERS) do
		t1._wake(boardWorker)
	end

	t1._wake("status")
end

do
	t1._wakeHandlers.rewards = function()
		for _, v in ipairs({
			"buy",
			"equip",
			"reward"
		}) do
			t1._wake(v)
		end

		t1._wake("status")
	end
end

t1._wakeHandlers.study = function()
	for _, v in ipairs({
		"puzzles",
		"rush",
		"lessons",
		"bots"
	}) do
		t1._wake(v)
	end

	t1._wake("status")
end

do
	t1.wakeAll = function()
		for _, worker in ipairs(t1.WORKERS) do
			t1._wake(worker)
		end

		t1._wake("status")
	end
end

t1._bind = function()
	if t1._bound or not t1.Running then
		return
	end

	if t1.G.hook() then
		t1._bound = true
		t1.Cat.refresh()
		t1.wakeAll()

		return
	end

	t1._bindDelay = math.min((t1._bindDelay or 1) * 2, 30)
	t1._wakeIn("bind", t1._bindDelay)
end
t1._wakeHandlers.bind = function()
	pcall(t1._bind)
end
t1.Cat = {}
t1.Cat.lists = function()
	local v2327 = v26(t1.G.tcs(), "label")
	local t152 = {}

	for _, v in ipairs(t1.G.bots()) do
		t152[#t152 + 1] = v25(v)
	end

	local v2331 = t1.G.reactions()

	return {
		TimeControl = v2327,
		ChallengeControls = v21(v2327),
		FixedBot = t152,
		GreetMessage = v2331,
		EndMessage = v21(v2331),
		CrateTypes = t1.G.crateNames(),
		BuyRarities = t1.G.rarities(),
		RedeemCodes = t1.G.codes(),
		EquipTypes = t1.G.categoryNames()
	}
end
t1.Cat.adopt = function(p534, p535, p536)
	local v2332 = t12[p534 .. "Seen"]
	local v2333 = t12[p534]

	if type(v2332) ~= "table" or type(v2333) ~= "table" then
		return
	end

	if next(v2332) == nil then
		for _, v in ipairs(t8) do
			v2332[v.id] = v[p536]
		end
	end

	local v2336 = false
	local t153 = {}

	for _, v in ipairs(p535) do
		local v2340 = tostring(v.id)
		local v2341 = v[p536]

		if type(v2341) == "string" then
			t153[#t153 + 1] = v2341

			local v2342 = v2332[v2340]

			if v2342 == nil then
				if not table.find(v2333, v2341) then
					v2333[#v2333 + 1] = v2341
				end

				v2336 = true
			elseif v2342 ~= v2341 then
				local v2343 = table.find(v2333, v2342)

				if v2343 and table.find(v2333, v2341) then
					table.remove(v2333, v2343)
				elseif v2343 then
					v2333[v2343] = v2341
				end

				v2336 = true
			end

			v2332[v2340] = v2341
		end
	end

	t13[p534] = t153

	if v2336 then
		t1._saveSoon()
	end
end

do
	t1.Cat.refresh = function()
		local Cosmetics = t1.G.mod("Cosmetics")

		if Cosmetics and type(Cosmetics.TYPES) == "table" and #Cosmetics.TYPES > 0 then
			t1.Cat.adopt("CrateTypes", t1.G.crates(), "crate")
			t1.Cat.adopt("EquipTypes", t1.G.categories(), "name")
		end

		for k, v in pairs(t1.Cat.lists()) do
			local v2347 = t1._drops[k]

			if v2347 and type(v2347.SetValues) == "function" then
				t1._refreshing = true
				pcall(function()
					v2347:SetValues(v)
				end)

				if t1._setControl then
					t1._setControl(k, t12[k])
				end

				t1._refreshing = false
			end
		end
	end
end

t1._teardown = function()
	if t1._tornDown then
		return
	end

	t1._tornDown = true
	t1._restoreIdentity()
	pcall(t1.Assist.clear)
	pcall(t1.PzAssist.clear)
	pcall(t1.Hook.restore)

	if t1.G._eventConn then
		pcall(function()
			t1.G._eventConn:Disconnect()
		end)
	end

	local G = t1.G

	t1.G._eventConn = nil
	G._hooked = nil
	pcall(t1.Eval.hide)
	pcall(t1.Esp.destroy)
	pcall(t1.Spoof.release)
	pcall(t1.Prefs.restore)
	t1.G.closing = true
	pcall(t1.Q.cancel)
	t1.G.closing = false

	for _, v in ipairs(t1.Lease.list) do
		for k in pairs(t1.Lease.RANK) do
			pcall(v.drop, k)
		end
	end

	if t1._sig then
		pcall(function()
			t1._sig:Destroy()
		end)
	end

	pcall(function()
		t1.Brain.freed:Destroy()
	end)
end
t1._stop = function()
	t1.Running = false
	t1.Generation += 1
	pcall(t1._teardown)

	for _, conn in ipairs(t1.Conns) do
		pcall(function()
			conn:Disconnect()
		end)
	end

	t1.Conns = {}
	pcall(function()
		if t1.Hub then
			if type(t1.Hub.Destroy) == "function" then
				t1.Hub:Destroy()
			end
		end
	end)
end
nil = t1._stop
t1._conn(LocalPlayer.Idled, function()
	pcall(function()
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end)
end)
v65()

local v2354, v2355, v2356, t154, v2358

do
	local GlowButton

	do
		local Body
		local _uiUrl = nil -- TempoUI injected via shared._tempoUISetup
		local _httpRequest =  syn and syn.request or http and http.request or request
		local n76 = 1

		do
			local v2364 = type(shared._tempoUISetup) == "function" and 0 or 3
			local result

			for i = n76, v2364 do
				do
					local ok = not _httpRequest

					if not ok then
						local ok2

						ok2, result = pcall(_httpRequest, {
							Url = v2361,
							Method = "GET"
						})
						ok = not ok2 or not result or result.StatusCode ~= 200 or not result.Body or not (#result.Body > 1000)
					end

					if ok then
						local ok2, result2 = pcall(game.HttpGet, game, v2361)

						if ok2 and type(result2) == "string" and #result2 > 1000 then
							Body = result2

							break
						elseif i < 3 then
							task.wait(2)
						end
					else
						Body = result.Body

						break
					end
				end
			end
		end

		do
			local _tempoUISetup = type(shared._tempoUISetup) == "function" and shared._tempoUISetup or nil

			if not _tempoUISetup then
					error("TEMPO UI not injected — load TempoHub first", 0)

				do
					local chunk = loadstring(Body)

					if not chunk then
						return
					end

					local ok, result = pcall(chunk)

					if not ok or type(result) ~= "function" then
						return
					end

					_tempoUISetup = result
				end
			end

			v2354 = _tempoUISetup({
				Version = "4.1",
				Icon = "rbxthumb://type=AvatarHeadShot&id=583572860&w=420&h=420",
				Discord = t1.DISCORD,
				Keybind = "LeftAlt",
				LoaderDuration = 5,
				Info = "Left Alt = Toggle UI\nAuto Play moves with the RoChess chess engine",
				ConfigDir = "RoChess",
				ConfigName = "Tempo-RoChess-Configs",
				OnDestroy = function()
					t1.Running = false
					t1.Generation += 1
					pcall(t1._teardown)

					for _, conn in ipairs(t1.Conns) do
						pcall(function()
							conn:Disconnect()
						end)
					end

					t1.Conns = {}
					pcall(v39)

					if nil == t1._stop then
											end
				end
			})
		end

		if not t1.Running then
			pcall(function()
				if v2354.Lib and type(v2354.Lib.Destroy) == "function" then
					v2354.Lib:Destroy()
				end
			end)

			return
		end

		t1.Hub = v2354.Lib
		t1.Win = v2354.Window
		t1.Notify = v2354.Notify
		t1.CfgMgr = v2354.ConfigManager
		GlowButton = v2354.GlowButton
		t1._presetOwner = {}
		t1._multiFlags = {}
		t1._applyingPreset = false
		t1._settingsChanged = function()
			if t1._reapplyQueued or t1._applyingPreset then
				return
			end

			t1._reapplyQueued = true
			task.defer(function()
				t1._reapplyQueued = false

				if not t1.Running then
					return
				end

				for _, worker in ipairs(t1.WORKERS) do
					t1._wake(worker)
				end
			end)
		end
		t1._setControl = function(p537, p538)
			local v2379 = t1._ctl[p537]

			if v2379 then
				if v2379.SetValue then
					local v2380 = p538

					if t1._multiFlags[p537] and type(p538) == "table" then
						v2380 = t1._set(p538)
					end

					pcall(function()
						v2379:SetValue(v2380)
					end)

					return
				end
			end
		end
		t1._secFlags = {}
		t1._kbCtl = {}
		t1._track = function(p539, p540)
			local v2381 = t1._secFlags[p539]

			if not v2381 then
				v2381 = {}
				t1._secFlags[p539] = v2381
			end

			if not table.find(v2381, p540) then
				v2381[#v2381 + 1] = p540
			end
		end
		t1._restore = function(p541, p542)
			local n77 = 0
			local v2383 = t1._secFlags[p541] or {}

			for _, v in ipairs(v2383) do
				if not v:find("Keybind$") then
					n77 += 1
				end
			end

			if n77 ~= 0 then
				GlowButton(p541, "Restore Defaults", function()
					local t155 = {}
					local v2387 = t1._secFlags[p541] or {}

					for _, v in ipairs(v2387) do
						if t13[v] ~= nil then
							t155[v] = t13[v]
						end
					end

					t1._applyValues(t155)

					for k, v in pairs(t155) do
						if t1._kbCtl[k] then
							pcall(function()
								t1._kbCtl[k]:SetValue(v)
							end)
						end
					end

					t1._settingsChanged()
					t1._notify("Restore Defaults", "Restored " .. p542, 2)
				end)

				return
			end
		end
		t1._markCustom = function(p543)
			if t1._applyingPreset then
				return
			end

			local v2392 = t1._presetOwner[p543]

			if v2392 and t12[v2392] ~= "Custom" then
				t12[v2392] = "Custom"
				t1._applyingPreset = true
				t1._setControl(v2392, "Custom")
				t1._applyingPreset = false
			end
		end
		t1._applyValues = function(p544)
			t1._applyingPreset = true

			for k, v in pairs(p544) do
				if type(v) == "table" then
					local t156 = {}

					for k2, v2 in pairs(v) do
						t156[k2] = v2
					end

					v = t156
				end

				if t15[k] then
					v = v38(k, v)
				end

				t12[k] = v
				t1._setControl(k, v)
			end

			t1._applyingPreset = false
			t1._saveSoon()
			t1._settingsChanged()
			t1._wake("status")
		end
		t1._preset = function(p545, p546, p547, p548, p549, p550, p551)
			t1._track(p545, p547)

			for _, v in ipairs(p549) do
				t1._presetOwner[v] = p547
			end

			local t157 = {}

			for k in pairs(p548) do
				t157[#t157 + 1] = k
			end

			t157[#t157 + 1] = "Custom"
			table.sort(t157)

			local v2402 = p545:AddDropdown({
				Name = p546,
				Values = t157,
				Default = t12[p547],
				Flag = p547,
				Callback = function(p552)
					if not t1._applyingPreset then
						if not t1._refreshing then
							t12[p547] = p552

							local v2403 = p548[p552]

							if type(v2403) == "function" then
								v2403 = v2403()
							end

							if type(v2403) == "table" then
								t1._applyValues(v2403)
							end

							t1._saveSoon()

							if p551 then
								p551(p552)
							end

							return
						end
					end
				end
			})

			t1._ctl[p547] = v2402

			if p550 and v2402.Link then
				v2402.Link:AddHelper({
					Text = p550
				})
			end

			return v2402
		end
		t1._toggle = function(p553, p554, p555, p556, p557, p558)
			t1._track(p553, p555)

			if p558 then
				t1._track(p553, p558)
			end

			local v2404 = p553:AddToggle({
				Name = p554,
				Default = t12[p555],
				Flag = p555,
				Callback = function(p559)
					t12[p555] = p559 == true
					t1._saveSoon()
					t1._markCustom(p555)

					if p557 then
						p557(t12[p555])
					end

					t1._settingsChanged()
					t1._wake("status")
				end
			})

			t1._ctl[p555] = v2404

			if p556 and v2404.Link then
				v2404.Link:AddHelper({
					Text = p556
				})
			end

			if p558 and v2404.Link then
				local v2405 = v2404.Link:AddKeybind({
					Default = t12[p558],
					Flag = p558,
					Callback = function(p560)
						t12[p558] = p560
						t1._saveSoon()
					end
				})

				t1._kbReg = t1._kbReg or {}
				t1._kbReg[#t1._kbReg + 1] = {
					kb = v2405,
					control = v2404,
					flag = p555,
					kbFlag = p558
				}
				t1._kbCtl[p558] = v2405
			end

			return v2404
		end
		t1._dropdown = function(p561, p562, p563, p564, p565, p566, p567)
			t1._track(p561, p564)

			local v2406 = p561:AddDropdown({
				Name = p562,
				Values = p563,
				Default = t12[p564],
				Multi = p565 == true,
				Flag = p564,
				Callback = function(p568)
					if t1._refreshing then
						return
					end

					if p565 then
						t12[p564] = t1._multiList(p568, t12[p564])
					else
						t12[p564] = p568
					end

					t1._saveSoon()
					t1._markCustom(p564)

					if p567 then
						p567(t12[p564])
					end

					t1._settingsChanged()
					t1._wake("status")
				end
			})

			t1._ctl[p564] = v2406

			if p565 then
				t1._multiFlags[p564] = true
			end

			if p566 and v2406.Link then
				v2406.Link:AddHelper({
					Text = p566
				})
			end

			return v2406
		end
		t1._segment = function(p569, p570, p571, p572, p573, p574)
			t1._track(p569, p571)

			local t158 = {}
			local t159 = {}
			local t160 = {}

			for i, v in ipairs(p572) do
				local v2412 = v[2]
				local v2413 = v[1]
				local v2414 = v[1]
				local v2415 = v[2]

				t158[i] = v[1]
				t159[v2412] = v2414
				t160[v2413] = v2415
			end

			local v2416 = p569:AddSegmented({
				Name = p570,
				Values = t158,
				Default = t159[t12[p571]] or t158[1],
				Flag = p571,
				Callback = function(p575)
					if t1._refreshing or t160[p575] == nil then
						return
					end

					t12[p571] = t160[p575]
					t1._saveSoon()
					t1._markCustom(p571)

					if p574 then
						p574(t12[p571])
					end

					t1._settingsChanged()
					t1._wake("status")
				end
			})

			t1._ctl[p571] = {
				SetValue = function(p576, p577)
					if v2416 and t159[p577] then
						pcall(function()
							v2416:SetValue(t159[p577])
						end)
					end
				end
			}

			if p573 and v2416 and v2416.Link then
				v2416.Link:AddHelper({
					Text = p573
				})
			end

			return v2416
		end
		t1._slider = function(p578, p579, p580, p581, p582, p583, p584, p585, p586)
			t1._track(p578, p582)

			local v2417 = p578:AddSlider({
				Name = p579,
				Min = p580,
				Max = p581,
				Default = t12[p582],
				Round = p586 or 0,
				Suffix = p585,
				Flag = p582,
				Callback = function(p587)
					local v2418 = tonumber(p587) or t13[p582] or p580
					local v2419 = 10 ^ (p586 or 0)

					t12[p582] = math.clamp(p586 and math.floor(v2418 * v2419 + 0.5) / v2419 or math.floor(v2418), p580, p581)
					t1._saveSoon()
					t1._markCustom(p582)

					if p584 then
						p584(t12[p582])
					end

					t1._settingsChanged()
					t1._wake("status")
				end
			})

			t1._ctl[p582] = v2417

			if p583 and v2417.Link then
				v2417.Link:AddHelper({
					Text = p583
				})
			end

			return v2417
		end
		t1._range = function(p588, p589, p590, p591, p592)
			t1._track(p588, p590)

			local v2420 = t15[p590]
			local v2421 = p588:AddRangeSlider({
				Name = p589,
				Min = v2420[1],
				Max = v2420[2],
				DefaultMin = t12[p590].Min,
				DefaultMax = t12[p590].Max,
				Round = v2420[3],
				Suffix = p592,
				Flag = p590,
				Callback = function(p593, p594)
					t12[p590] = v38(p590, {
						Min = p593,
						Max = p594
					})
					t1._saveSoon()
					t1._markCustom(p590)
					t1._settingsChanged()
					t1._wake("status")
				end
			})

			t1._ctl[p590] = v2421

			if p591 and v2421.Link then
				v2421.Link:AddHelper({
					Text = p591
				})
			end

			return v2421
		end
		t1._status = function(p595, p596, p597)
			local v2422 = p595:AddParagraph({
				Title = "Status",
				Content = "[IDLE]"
			})

			t1.registerStatus({
				para = v2422,
				on = p596,
				live = p597,
				idle = "[IDLE]"
			})

			return v2422
		end
	end

	v2355 = function(p598, p599)
		return {
			Min = p598,
			Max = p599
		}
	end
	v2356 = function(p600)
		local function v2423()
			t1._wake(p600)
		end

		return v2423
	end
	t154 = {}
	v2358 = t1.Cat.lists()
	t1.Win:DrawCategory({
		Name = "PLAY"
	})
	t154.Play = t1.Win:DrawTab({
		Name = "Auto Play",
		Icon = "crown",
		EnableScrolling = true
	})
	t154.Engine = t1.Win:DrawTab({
		Name = "Engine",
		Icon = "cpu",
		EnableScrolling = true
	})
	t154.Assist = t1.Win:DrawTab({
		Name = "Assists",
		Icon = "lightbulb",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "MATCHMAKING"
	})
	t154.Match = t1.Win:DrawTab({
		Name = "Matchmaking",
		Icon = "swords",
		EnableScrolling = true
	})
	t154.Tour = t1.Win:DrawTab({
		Name = "Tournament",
		Icon = "trophy",
		EnableScrolling = true
	})
	t154.Social = t1.Win:DrawTab({
		Name = "Social",
		Icon = "message-circle",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "VISUALS"
	})
	t154.Esp = t1.Win:DrawTab({
		Name = "Board ESP",
		Icon = "eye",
		EnableScrolling = true
	})
	t154.Insight = t1.Win:DrawTab({
		Name = "Board Insight",
		Icon = "brain",
		EnableScrolling = true
	})
	t154.Preview = t1.Win:DrawTab({
		Name = "Board Overlays",
		Icon = "crosshair",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "LABELS"
	})
	t154.Text = t1.Win:DrawTab({
		Name = "Board Text",
		Icon = "type",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "HISTORY"
	})
	t154.History = t1.Win:DrawTab({
		Name = "Match History",
		Icon = "history",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "PUZZLES"
	})
	t154.Puzzles = t1.Win:DrawTab({
		Name = "Puzzles",
		Icon = "puzzle",
		EnableScrolling = true
	})
	t154.Learn = t1.Win:DrawTab({
		Name = "Learn",
		Icon = "graduation-cap",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "SHOP"
	})
	t154.Shop = t1.Win:DrawTab({
		Name = "Auto Shop",
		Icon = "shopping-cart",
		EnableScrolling = true
	})
	t1.Win:DrawCategory({
		Name = "PROFILE"
	})
	t154.Profile = t1.Win:DrawTab({
		Name = "Profile",
		Icon = "user",
		EnableScrolling = true
	})

	local v2424 = t154.Play:DrawSection({
		Name = "Auto Play",
		Position = "left"
	})

	t1._status(v2424, function()
		return t12.AutoPlay
	end, t1.Play.status)
	t1.registerStatus({
		para = v2424:AddParagraph({
			Title = "Play History",
			Content = "[IDLE]"
		}),
		on = function()
			return t12.AutoPlay
		end,
		live = t1.Hist.playStatus,
		idle = "[IDLE]"
	})

	local v2425 = v2424:AddProgressBar({
		Name = "Turn Progress",
		Default = 0,
		Max = 100,
		Suffix = "%"
	})

	if v2425 then
		t1.registerBar({
			bar = v2425,
			on = function()
				return t12.AutoPlay
			end,
			live = t1.Play.progress,
			idle = "Turn Progress",
			max = 100
		})
	end

	t1._preset(v2424, "Play Preset", "PlayPreset", {
		Strongest = function()
			return {
				PlayActions = {
					"Clock Aware Thinking",
					"Opening Book",
					"Think On Their Turn"
				},
				MoveDelay = v2355(0.2, 0.8)
			}
		end,
		Bullet = function()
			return {
				PlayActions = {
					"Clock Aware Thinking",
					"Opening Book",
					"Think On Their Turn"
				},
				MoveDelay = v2355(0, 0.3)
			}
		end,
		["Human Like"] = function()
			return {
				PlayActions = {
					"Clock Aware Thinking",
					"Opening Book"
				},
				MoveDelay = v2355(1, 4)
			}
		end
	}, {
		"PlayActions",
		"MoveDelay"
	}, "Sets Auto Play's own settings (Play Actions and Move Delay); Engine Preset sets the engine. Strongest (recommended): every Play Action with 0.2-0.8 s delays. Bullet: every Play Action and almost no delay, for 1 min games. Human Like: book and clock-aware thinks without searching on their turn, with 1-4 s pauses.")
	t1._toggle(v2424, "Enable Auto Play", "AutoPlay", "Plays your moves in bot and online games with the engine Engine Mode picks, sent the way a board move is. Waits for your turn, plays one move, and sends again only when the server did not take it.", v2356("play"), "AutoPlayKeybind")
	t1._dropdown(v2424, "Play In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "PlayGames", true, "Which games Auto Play moves in. Bot Games: games against the game's bots. Online Games: matchmade and challenge games. Tournament Games: your tournament rounds. Nothing selected = Auto Play waits.", v2356("play"))
	t1._dropdown(v2424, "Play Actions", {
		"Clock Aware Thinking",
		"Opening Book",
		"Think On Their Turn"
	}, "PlayActions", true, "Clock Aware Thinking: thinks its share of the clock over the next 30 moves after each move's delay, plus most of the increment, never above Think Time, and shortens the delay when your clock is low; ROCHESS gets your clock and increment and spends them with its own time manager. Opening Book: plays a line from the game's own opening book for the first 8 moves. Think On Their Turn: in online games (Max Strength), searches your opponent's likely reply while they think, at a small share of each frame, so your next search goes deeper. A position with one legal move is always played at once.", v2356("ponder"))
	t1._range(v2424, "Move Delay", "MoveDelay", "Extra seconds before each move, counted from when your turn began. Under 10 s on your clock it is skipped.", " s")
	t1._restore(v2424, "Auto Play")

	local v2426 = t154.Play:DrawSection({
		Name = "Draw Offers",
		Position = "right"
	})

	t1._status(v2426, function()
		return t12.AutoDraws
	end, t1.Draw.status)
	t1._preset(v2426, "Draw Preset", "DrawPreset", {
		["Save Lost Games"] = function()
			return {
				DrawRule = "Accept When Losing",
				DrawThreshold = 150,
				DrawDelay = v2355(1, 3)
			}
		end,
		["Only When Lost"] = function()
			return {
				DrawRule = "Accept When Losing",
				DrawThreshold = 400,
				DrawDelay = v2355(1, 3)
			}
		end,
		["Play It Out"] = function()
			return {
				DrawRule = "Always Decline",
				DrawThreshold = 150,
				DrawDelay = v2355(0.5, 2)
			}
		end,
		["Take Every Draw"] = function()
			return {
				DrawRule = "Always Accept",
				DrawThreshold = 150,
				DrawDelay = v2355(0.5, 1.5)
			}
		end
	}, {
		"DrawRule",
		"DrawThreshold",
		"DrawDelay"
	}, "Save Lost Games (recommended): takes a draw once you are 1.5 pawns behind, answering after 1-3 s. Only When Lost: only 4 pawns behind. Play It Out: declines every offer after 0.5-2 s. Take Every Draw: accepts every offer after 0.5-1.5 s.", v2356("draws"))
	t1._toggle(v2426, "Enable Draw Offers", "AutoDraws", "Answers your opponent's draw offers by Draw Rule the moment they arrive.", v2356("draws"), "AutoDrawsKeybind")
	t1._segment(v2426, "Draw Rule", "DrawRule", {
		{
			"ACCEPT",
			"Always Accept"
		},
		{
			"DECLINE",
			"Always Decline"
		},
		{
			"LOSING",
			"Accept When Losing"
		}
	}, "LOSING (recommended): the engine checks the position and accepts only when you are behind by Draw Threshold. ACCEPT / DECLINE: every offer.", v2356("draws"))
	t1._slider(v2426, "Draw Threshold", 0, 500, "DrawThreshold", "Centipawns behind (100 = one pawn) before LOSING takes a draw.", nil, " cp")
	t1._range(v2426, "Draw Delay", "DrawDelay", "Seconds before answering an offer, counted from when it arrived; the engine's check counts toward it. If the offer is withdrawn while waiting, nothing is sent.", " s")
	t1._restore(v2426, "Draw Offers")

	local v2427 = t154.Engine:DrawSection({
		Name = "Engine Settings",
		Position = "left"
	})

	t1._status(v2427, function()
		return t12.AutoPlay
	end, t1.Brain.status)

	local v2428 = v2427:AddProgressBar({
		Name = "Depth Reached",
		Default = 0,
		Max = 30,
		Suffix = ""
	})

	if v2428 then
		t1.registerBar({
			bar = v2428,
			on = function()
				return t12.AutoPlay
			end,
			live = t1.Brain.progress,
			idle = "Depth Reached",
			max = 30
		})
	end

	t1._preset(v2427, "Engine Preset", "EnginePreset", {
		Strongest = function()
			return {
				EngineMode = "RoChess",
				RoChessLevel = 20,
				EngineLoad = "Full Speed",
				ThinkMode = "Adaptive",
				ThinkCap = v2355(2, 4),
				SearchDepth = 30
			}
		end,
		Bullet = function()
			return {
				EngineMode = "Max Strength",
				EngineLoad = "Full Speed",
				ThinkMode = "Think Time",
				ThinkCap = v2355(0.5, 1),
				SearchDepth = 30
			}
		end,
		["Deepest Search"] = function()
			return {
				EngineMode = "Max Strength",
				EngineLoad = "Max Power",
				ThinkMode = "Adaptive",
				ThinkCap = v2355(3, 8),
				SearchDepth = 40
			}
		end,
		["Beyond Vortex"] = function()
			return {
				EngineMode = "Match Rating",
				TargetRating = 4000,
				EngineLoad = "Smooth FPS",
				ThinkMode = "Adaptive",
				ThinkCap = v2355(1, 3),
				SearchDepth = 30
			}
		end,
		["Human Like"] = function()
			return {
				EngineMode = "Match Rating",
				TargetRating = 1600,
				EngineLoad = "Smooth FPS",
				ThinkMode = "Adaptive",
				ThinkCap = v2355(1, 3),
				SearchDepth = 30
			}
		end,
		ROCHESS = function()
			return {
				EngineMode = "RoChess",
				RoChessLevel = 20,
				EngineLoad = "Smooth FPS",
				ThinkMode = "Adaptive",
				ThinkCap = v2355(1, 4),
				SearchDepth = 30
			}
		end,
		["ROCHESS Bullet"] = function()
			return {
				EngineMode = "RoChess",
				RoChessLevel = 20,
				EngineLoad = "Full Speed",
				ThinkMode = "Think Time",
				ThinkCap = v2355(0.5, 1),
				SearchDepth = 30
			}
		end,
		["ROCHESS Club"] = function()
			return {
				EngineMode = "RoChess",
				RoChessLevel = 10,
				EngineLoad = "Smooth FPS",
				ThinkMode = "Adaptive",
				ThinkCap = v2355(1, 3),
				SearchDepth = 30
			}
		end
	}, {
		"EngineMode",
		"TargetRating",
		"RoChessLevel",
		"EngineLoad",
		"ThinkMode",
		"ThinkCap",
		"SearchDepth"
	}, "Sets every Engine Setting. Strongest: ROCHESS Level 20 thinking up to the longest the server allows (3 s a move), spending your clock with its own time manager, with the local engine at Full Speed for the moves the server does not answer. Bullet: 0.5-1 s thinks at Full Speed, for 1 min games. Deepest Search: Max Power, depth 40 and 3-8 s adaptive thinks for 10 min games; your FPS halves while it thinks. Beyond Vortex: Match Rating 4000, stronger than the game's boss bot (Vortex 2800). Human Like: plays like a 1600 rated bot. ROCHESS (recommended, the default): the ROCHESS engine at full strength (Level 20), run on the ROCHESS server so your FPS stays untouched. ROCHESS Bullet: full-strength ROCHESS with Bullet's fast local engine behind it for the moves the server does not answer, for 1 min games. ROCHESS Club: ROCHESS Level 10, strong but beatable, with mistakes a club player makes. Every ROCHESS preset needs the ROCHESS loader; without it the local engine plays.", v2356("play"))
	t1._segment(v2427, "Engine Mode", "EngineMode", {
		{
			"RATING",
			"Match Rating"
		},
		{
			"STRENGTH",
			"Max Strength"
		},
		{
			"RoChess",
			"RoChess"
		}
	}, "STRENGTH: the local engine searches the whole think time. RATING: plays at Target Rating, like the game's own bot up to 2200 (book, noise and blunders included) and with the local engine above it. ROCHESS (recommended, the default): the ROCHESS engine plays at ROCHESS Level, and Best Move ESP, Threat ESP and Move Assist use it at Level 20; it runs on the ROCHESS server, so your FPS stays untouched and it needs the ROCHESS loader. Under 10 s on your clock, or whenever the server does not answer in time, the local engine plays that move.", v2356("play"))
	t1._slider(v2427, "Target Rating", 400, 10000, "TargetRating", "Match Rating mode plays at this rating. Up to 2200 it plays like the game's own bot nearest to it (Pebble 250 to Apex 2200), noise and blunders included. Above 2200 the local engine takes over: every 400 more searches one move deeper, from 2800 it plays like Vortex and beyond, and 10000 is the full engine with no depth limit, the same as Max Strength. Think Time and your clock still limit each think; Engine Load Max Power searches deepest.", nil, "")
	t1._slider(v2427, "ROCHESS Level", 1, 20, "RoChessLevel", "ROCHESS mode plays at this level. 20 is full strength, far beyond any player; each step down makes it weaker and more likely to pick a worse move, and 1 is a beginner. At 20 the server thinks as long as your Think Time gives each move, up to 3 s; lower levels stop at a shallower depth. Shorter when Think Time is shorter.", v2356("play"), "")
	t1._dropdown(v2427, "Engine Load", {
		"Balanced",
		"Full Speed",
		"Max Power",
		"Smooth FPS"
	}, "EngineLoad", false, "How much of each frame the engine may use while it thinks (Auto Play, Move Assist, Live Eval Bar and Draw Offers); more frame time searches deeper in the same seconds. Smooth FPS (recommended): keeps your frame rate within about 10% of normal. Balanced: within about 30%. Full Speed: 6 ms a frame, your FPS can drop by half. Max Power: the strongest play, about twice Full Speed's search, while your FPS halves during each think. Below your FPS cap the engine uses the spare time either way.")
	t1._segment(v2427, "Think Mode", "ThinkMode", {
		{
			"ADAPTIVE",
			"Adaptive"
		},
		{
			"TIMED",
			"Think Time"
		}
	}, "ADAPTIVE (recommended): thinks by how hard the position is, inside Think Time. It starts near the low end on a quiet position (few moves, nothing to take) and near the high end on a sharp one (many moves, captures on offer, a full board), then keeps searching while the best move keeps changing or its score falls, and stops early once one move clearly stands out. TIMED: a new random time inside Think Time for every position. Clock Aware Thinking still shortens both when your clock runs low.", v2356("play"))
	t1._range(v2427, "Think Time", "ThinkCap", "Seconds the engine thinks per move. Adaptive: the shortest and longest think it may choose. Think Time: a new random time inside this range for every position, so moves never come at the same pace. The ESPs search the same time on the same position.", " s")
	t1._slider(v2427, "Search Depth", 4, 40, "SearchDepth", "Deepest search the engine goes. 30 = limited by time only.", nil, "")
	t1._restore(v2427, "Engine Settings")

	local v2429 = t154.History:DrawSection({
		Name = "MATCH HISTORY",
		Position = "left"
	})

	t1.registerStatus({
		para = v2429:AddParagraph({
			Title = "Status",
			Content = "[IDLE]"
		}),
		on = function()
			return t12.MatchHistoryPreview
		end,
		live = t1.Hist.status,
		idle = "[IDLE]"
	})

	local function v2430()
		t1.Hist.render()
		t1._wake("status")
	end

	local v2431 = v2429:AddSegmented({
		Name = "History View",
		Values = t1.Hist.SIDES,
		Default = t12.MatchHistoryView,
		Flag = "MatchHistoryView",
		Callback = function(p601)
			t12.MatchHistoryView = p601 == "OPPONENT" and "OPPONENT" or "YOU"
			t1._saveSoon()
			v2430()
		end
	})

	t1._ctl.MatchHistoryView = v2431

	if v2431 and v2431.Link then
		v2431.Link:AddHelper({
			Text = "YOU: the moves you played, by Auto Play or by hand. OPPONENT: the moves your opponent played."
		})
	end

	t1.Hist.list = v2429:AddList({
		Name = "Match History",
		Height = 220,
		MaxItems = 100,
		AutoScroll = false
	})

	if t1.Hist.list and t1.Hist.list.Link then
		t1.Hist.list.Link:AddHelper({
			Text = "Time | Move Number | Move | From-To | Auto Play (its search) or Manual | Opponent. A Game End row closes each game with its result."
		})
	end

	t1._dropdown(v2429, "History Order", {
		"Newest First",
		"Oldest First"
	}, "MatchHistoryOrder", false, "Whether the newest or oldest moves appear first.", v2430)
	t1._slider(v2429, "History Amount", 5, 100, "MatchHistoryAmount", "How many moves the list shows.", v2430, "")
	t1._toggle(v2429, "Preview History", "MatchHistoryPreview", "Shows or hides the recorded moves. Recording continues while it is off.", v2430, "MatchHistoryPreviewKeybind")
	GlowButton(v2429, "Clear History", function()
		table.clear(t1.Hist.viewRows())
		t1.Hist.sig = nil
		v2430()
	end)
	t1._restore(v2429, "Match History")
	t1.Hist.sig = nil
	t1.Hist.render()

	local v2432 = t154.History:DrawSection({
		Name = "RESULTS HISTORY",
		Position = "right"
	})

	t1.registerStatus({
		para = v2432:AddParagraph({
			Title = "Status",
			Content = "[IDLE]"
		}),
		on = function()
			return t12.MatchResultsPreview
		end,
		live = t1.Hist.resultStatus,
		idle = "[IDLE]"
	})

	local function v2433()
		t1.Hist.renderResults()
		t1._wake("status")
	end

	local v2434 = v2432:AddSegmented({
		Name = "Results View",
		Values = t1.Hist.RESULTS,
		Default = t12.MatchResultsView,
		Flag = "MatchResultsView",
		Callback = function(p602)
			t12.MatchResultsView = p602 == "LOSS" and "LOSS" or "VICTORY"
			t1._saveSoon()
			v2433()
		end
	})

	t1._ctl.MatchResultsView = v2434

	if v2434 and v2434.Link then
		v2434.Link:AddHelper({
			Text = "VICTORY: the games you won. LOSS: the games you lost. Both come from the game's own Game History, so games from earlier sessions show too; draws are left out."
		})
	end

	t1.Hist.res.list = v2432:AddList({
		Name = "Match Results",
		Height = 220,
		MaxItems = 100,
		AutoScroll = false
	})

	if t1.Hist.res.list and t1.Hist.res.list.Link then
		t1.Hist.res.list.Link:AddHelper({
			Text = "Date | Victory or Loss | How it ended | Opponent (rating) | Moves | Accuracy | Time control and Bot or Online Game | Rating change, as the game's Game History shows them."
		})
	end

	t1._dropdown(v2432, "Results Order", {
		"Newest First",
		"Oldest First"
	}, "MatchResultsOrder", false, "Whether the newest or oldest games appear first.", v2433)
	t1._slider(v2432, "Results Amount", 5, 100, "MatchResultsAmount", "How many games the list shows.", v2433, "")
	t1._toggle(v2432, "Preview Results", "MatchResultsPreview", "Shows or hides the games. The game keeps recording them while it is off.", v2433, "MatchResultsPreviewKeybind")
	GlowButton(v2432, "Clear History", function()
		t1.Hist.clearResults()
		v2433()
	end)
	t1._restore(v2432, "Results History")
end

t1.Hist.res.sig = nil
t1.Hist.renderResults()

local n78 = 0

t1._wakeHandlers.results = function()
	n78 += 1
	t1.Hist.renderResults()

	if (not t1.G.profile() or #t1.Hist.recent() == 0) and n78 < 30 then
		t1._wakeIn("results", 2)
	end
end
t1._wakeIn("results", 2)

do
	local v2436 = t154.Assist:DrawSection({
		Name = "Move Assist",
		Position = "left"
	})

	local function v2437()
		t1._wake("assist")
		t1._wake("pzassist")
	end

	t1._status(v2436, function()
		return t12.MoveAssist
	end, t1.Assist.status)
	t1._preset(v2436, "Assist Preset", "AssistPreset", {
		Everywhere = {
			AssistGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games",
				"Puzzle Rush",
				"Puzzles"
			},
			AssistThink = v2355(600, 800)
		},
		["Games Only"] = {
			AssistGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			AssistThink = v2355(600, 800)
		},
		["Puzzles Only"] = {
			AssistGames = {
				"Puzzle Rush",
				"Puzzles"
			},
			AssistThink = v2355(600, 800)
		},
		["Deeper Hints"] = {
			AssistGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games",
				"Puzzle Rush",
				"Puzzles"
			},
			AssistThink = v2355(1500, 2500)
		}
	}, {
		"AssistGames",
		"AssistThink"
	}, "Everywhere (recommended): the arrow in every game and puzzle after a 0.6-0.8 s think. Games Only: bot and online games. Puzzles Only: puzzles and Puzzle Rush. Deeper Hints: everywhere, with 1.5-2.5 s thinks for stronger moves in games.", v2437)
	t1._toggle(v2436, "Enable Move Assist", "MoveAssist", "Draws the best move with the game's own hint arrow on your turn, so you play it yourself. In games the engine picks it (ROCHESS at Level 20 with Engine Mode ROCHESS; off while Auto Play is moving in that game); in puzzles it is the puzzle's next solution move, without the game's hint, so the puzzle still counts as solved.", v2437, "MoveAssistKeybind")
	t1._dropdown(v2436, "Assist In", {
		"Bot Games",
		"Online Games",
		"Tournament Games",
		"Puzzle Rush",
		"Puzzles"
	}, "AssistGames", true, "Where the arrow shows. Puzzles: the daily puzzle and rated puzzles. Nothing selected = Move Assist waits.", v2437)
	t1._segment(v2436, "Arrow Layer", "AssistArrowLayer", {
		{
			"ABOVE",
			"Above Pieces"
		},
		{
			"UNDER",
			"Under Pieces"
		}
	}, "ABOVE (recommended): the hint arrow draws over the pieces. UNDER: the arrow draws beneath the game's pieces, so the pieces stay readable.", function()
		t1.Esp.rehint()
	end)
	t1._range(v2436, "Assist Think", "AssistThink", "Milliseconds the engine thinks before drawing the arrow in a game: a new random time inside this range for every position.", " ms")
	t1._restore(v2436, "Move Assist")
end

local v2438 = t154.Assist:DrawSection({
	Name = "Live Eval Bar",
	Position = "left"
})

t1._status(v2438, function()
	return t12.EvalBar
end, t1.Eval.status)
t1._toggle(v2438, "Enable Live Eval Bar", "EvalBar", "Shows the game's evaluation bar during live games, updated after every move with the engine's score.", v2356("eval"), "EvalBarKeybind")
t1._range(v2438, "Eval Think", "EvalThink", "Milliseconds the engine thinks per position: a new random time inside this range every time.", " ms")
t1._restore(v2438, "Live Eval Bar")

do
	local function v2439(p603, p604, p605, p606, p607)
		t1._track(p603, p605)

		local function v2440(p608)
			local v2441 = type(p608) == "table" and p608 or t13[p605]

			return Color3.fromRGB(tonumber(v2441[1]) or 255, tonumber(v2441[2]) or 0, tonumber(v2441[3]) or 0)
		end

		local v2442 = p603:AddColorPicker({
			Name = p604,
			Default = v2440(t12[p605]),
			Callback = function(p609)
				if typeof(p609) ~= "Color3" or not t1.Running then
					return
				end

				t12[p605] = {
					math.floor(p609.R * 255 + 0.5),
					math.floor(p609.G * 255 + 0.5),
					math.floor(p609.B * 255 + 0.5)
				}
				t1._saveSoon()
				t1._wake(p607)
			end
		})

		t1._ctl[p605] = {
			SetValue = function(p610, p611)
				pcall(function()
					v2442:SetValue(v2440(p611))
				end)
			end
		}

		if p606 and v2442 and v2442.Link then
			v2442.Link:AddHelper({
				Text = p606
			})
		end
	end

	local v2443 = t154.Assist:DrawSection({
		Name = "Play Assist",
		Position = "right"
	})

	t1._status(v2443, function()
		return t12.PlayAssist
	end, t1.PlayAssist.status)
	t1._preset(v2443, "Play Assist Preset", "PlayAssistPreset", {
		["Ghost And Arrow"] = {
			PlayAssistGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			PlayAssistMarks = {
				"Arrow",
				"Ghost Piece",
				"Target Square"
			},
			PlayAssistArrowTransparency = 20,
			PlayAssistGhostTransparency = 45
		},
		["Full Marks"] = {
			PlayAssistGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			PlayAssistMarks = {
				"Arrow",
				"Ghost Piece",
				"Target Square",
				"Squares"
			},
			PlayAssistArrowTransparency = 20,
			PlayAssistGhostTransparency = 45
		},
		["Arrow Only"] = {
			PlayAssistGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			PlayAssistMarks = { "Arrow" },
			PlayAssistArrowTransparency = 20,
			PlayAssistGhostTransparency = 45
		},
		["Faint Hints"] = {
			PlayAssistGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			PlayAssistMarks = {
				"Arrow",
				"Ghost Piece",
				"Target Square"
			},
			PlayAssistArrowTransparency = 55,
			PlayAssistGhostTransparency = 70
		}
	}, {
		"PlayAssistGames",
		"PlayAssistMarks",
		"PlayAssistArrowTransparency",
		"PlayAssistGhostTransparency"
	}, "Ghost And Arrow (recommended): a green ghost of the piece on its square, the square filled green and a green arrow to it, in bot and online games. Full Marks: also outlines the from and to squares. Arrow Only: just the arrow. Faint Hints: the ghost, square and arrow, much fainter.", v2356("playassist"))
	v2439(v2443, "Play Assist Color", "PlayAssistColor", "Color of the arrow, the filled target square and the outlines (green by default).", "playassist")
	t1._toggle(v2443, "Enable Play Assist", "PlayAssist", "For playing by hand: on your turn, the move your selected engine would play shows as a green ghost of the piece on its square, that square filled green and a green arrow to it, so you play it yourself. It picks the move the way Auto Play does, with Engine Mode and its settings (ROCHESS at ROCHESS Level, Match Rating at Target Rating, or Max Strength), Think Time and Opening Book. With Auto Play on it shows the move Auto Play picked until it plays it, so you can see it working. Your move clears it.", v2356("playassist"), "PlayAssistKeybind")
	t1._dropdown(v2443, "Show In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "PlayAssistGames", true, "Which games Play Assist shows in. Nothing selected = it waits.", v2356("playassist"))
	t1._dropdown(v2443, "Play Assist Marks", {
		"Arrow",
		"Ghost Piece",
		"Target Square",
		"Squares"
	}, "PlayAssistMarks", true, "Arrow: an arrow from the piece to its square. Ghost Piece: a dimmed copy of the piece on the square it moves to. Target Square: fills the square it moves to in the Play Assist color. Squares: outlines the from and to squares. Nothing selected = it waits.", v2356("playassist"))
	t1._segment(v2443, "Arrow Layer", "PlayAssistArrowLayer", {
		{
			"ABOVE",
			"Above Pieces"
		},
		{
			"UNDER",
			"Under Pieces"
		}
	}, "ABOVE (recommended): the arrow draws over the pieces. UNDER: the arrow draws beneath the game's pieces, so the pieces stay readable.", v2356("playassist"))
	t1._slider(v2443, "Play Assist Size", 0.1, 1.9, "PlayAssistSize", "Square outline and Arrow thickness: 1 is normal, 0.1 the thinnest, 1.9 the thickest.", v2356("playassist"), "x", 1)
	t1._slider(v2443, "Play Assist Arrow Transparency", 0, 90, "PlayAssistArrowTransparency", "Transparency of the Arrow in percent: higher is fainter.", v2356("playassist"), "%")
	t1._slider(v2443, "Play Assist Ghost Transparency", 0, 95, "PlayAssistGhostTransparency", "Transparency of the Ghost Piece in percent: higher is fainter.", v2356("playassist"), "%")
	t1._restore(v2443, "Play Assist")

	local v2444 = t154.Esp:DrawSection({
		Name = "Best Move ESP",
		Position = "left"
	})

	t1._status(v2444, function()
		return t12.BestEsp
	end, t1.BestEsp.status)
	v2439(v2444, "Best Move Color", "BestEspColor", "Color of the best move's squares and the pieces you can win. The move and its score (+1.0 = a pawn up, M3 = mate in 3) show on the status.", "bestesp")
	t1._toggle(v2444, "Enable Best Move ESP", "BestEsp", "For playing by hand: on your turn, previews the engine's best move on the board as a dimmed copy of the piece on its square, so you can play it yourself. Works with Auto Play off, always at full engine strength; it borrows Auto Play's Think Cap, Search Depth and Engine Load settings, and shows the move Auto Play found when both are on. With Engine Mode ROCHESS, the ROCHESS engine at Level 20 picks the move (the status ends with ROCHESS), and the local engine whenever the server does not answer.", v2356("bestesp"), "BestEspKeybind")
	t1._dropdown(v2444, "Show In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "BestEspGames", true, "Which games Best Move ESP marks. Nothing selected = it waits.", v2356("bestesp"))
	t1._dropdown(v2444, "Best Move Marks", {
		"Arrow",
		"Ghost Piece",
		"Squares",
		"Winnable Pieces"
	}, "BestEspMarks", true, "Arrow: an outlined arrow from the moving piece to its square. Ghost Piece: a dimmed copy of the piece on the square it moves to. Squares: outlines the from and to squares. Winnable Pieces: fills the squares of your opponent's pieces you can take for free or with a cheaper piece. Nothing selected = it waits.", v2356("bestesp"))
	t1._segment(v2444, "Arrow Layer", "BestEspArrowLayer", {
		{
			"ABOVE",
			"Above Pieces"
		},
		{
			"UNDER",
			"Under Pieces"
		}
	}, "ABOVE (recommended): the arrow draws over the pieces. UNDER: the arrow draws beneath the game's pieces, so the pieces stay readable.", v2356("bestesp"))
	t1._slider(v2444, "Best Move Size", 0.1, 1.9, "BestEspSize", "Square outline and Arrow thickness: 1 is normal, 0.1 the thinnest, 1.9 the thickest.", v2356("bestesp"), "x", 1)
	t1._slider(v2444, "Best Move Transparency", 0, 90, "BestEspTransparency", "Transparency of the marks in percent.", v2356("bestesp"), "%")
	t1._slider(v2444, "Best Move Arrow Transparency", 0, 90, "BestEspArrowTransparency", "Transparency of the Arrow in percent: higher is fainter.", v2356("bestesp"), "%")
	t1._slider(v2444, "Best Move Preview Transparency", 0, 95, "BestEspGhostTransparency", "Transparency of the Ghost Piece preview in percent: higher is fainter.", v2356("bestesp"), "%")
	t1._restore(v2444, "Best Move ESP")

	local v2445 = t154.Esp:DrawSection({
		Name = "Threat ESP",
		Position = "right"
	})

	t1._status(v2445, function()
		return t12.ThreatEsp
	end, t1.ThreatEsp.status)
	v2439(v2445, "Threat Color", "ThreatEspColor", "Color of the threat's squares and your hanging pieces.", "threatesp")
	t1._toggle(v2445, "Enable Threat ESP", "ThreatEsp", "Previews your opponent's best move as a dimmed copy of their piece on its square: on their turn the move they are likely to play, on yours what they threaten if you ignore it (skipped while you are in check). Also fills your pieces they can win. Uses Auto Play's engine settings; with Engine Mode ROCHESS, the ROCHESS engine at Level 20 finds the threat, and the local engine whenever the server does not answer.", v2356("threatesp"), "ThreatEspKeybind")
	t1._dropdown(v2445, "Show In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "ThreatEspGames", true, "Which games Threat ESP marks. Nothing selected = it waits.", v2356("threatesp"))
	t1._dropdown(v2445, "Threat Marks", {
		"Arrow",
		"Ghost Piece",
		"Hanging Pieces",
		"Squares"
	}, "ThreatEspMarks", true, "Arrow: an outlined arrow from the opponent's piece to the square it threatens. Ghost Piece: a dimmed copy of the opponent's piece on the square it threatens to move to. Hanging Pieces: fills the squares of your pieces they can take for free or with a cheaper piece (no engine search). Squares: outlines the threat's from and to squares. Nothing selected = it waits.", v2356("threatesp"))
	t1._segment(v2445, "Arrow Layer", "ThreatEspArrowLayer", {
		{
			"ABOVE",
			"Above Pieces"
		},
		{
			"UNDER",
			"Under Pieces"
		}
	}, "ABOVE (recommended): the arrow draws over the pieces. UNDER: the arrow draws beneath the game's pieces, so the pieces stay readable.", v2356("threatesp"))
	t1._slider(v2445, "Threat Size", 0.1, 1.9, "ThreatEspSize", "Square outline and Arrow thickness: 1 is normal, 0.1 the thinnest, 1.9 the thickest.", v2356("threatesp"), "x", 1)
	t1._slider(v2445, "Threat Transparency", 0, 90, "ThreatEspTransparency", "Transparency of the marks in percent.", v2356("threatesp"), "%")
	t1._slider(v2445, "Threat Arrow Transparency", 0, 90, "ThreatEspArrowTransparency", "Transparency of the Arrow in percent: higher is fainter.", v2356("threatesp"), "%")
	t1._slider(v2445, "Threat Preview Transparency", 0, 95, "ThreatEspGhostTransparency", "Transparency of the Ghost Piece preview in percent: higher is fainter.", v2356("threatesp"), "%")
	t1._restore(v2445, "Threat ESP")

	local v2446 = t154.Insight:DrawSection({
		Name = "Move Grades",
		Position = "left"
	})

	t1._status(v2446, function()
		return t12.MoveGrades
	end, t1.Grade.status)
	t1.registerStatus({
		para = v2446:AddParagraph({
			Title = "Grade Count",
			Content = "[IDLE]"
		}),
		on = function()
			return t12.MoveGrades
		end,
		live = t1.Grade.countStatus,
		idle = "[IDLE]"
	})
	t1._preset(v2446, "Grade Preset", "GradePreset", {
		["Review Everything"] = {
			MoveGradesGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			MoveGradesSides = {
				"Opponent",
				"You"
			}
		},
		["Review My Play"] = {
			MoveGradesGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			MoveGradesSides = { "You" }
		},
		["Scout Opponent"] = {
			MoveGradesGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			MoveGradesSides = { "Opponent" }
		},
		["Online Only"] = {
			MoveGradesGames = { "Online Games" },
			MoveGradesSides = {
				"Opponent",
				"You"
			}
		}
	}, {
		"MoveGradesGames",
		"MoveGradesSides"
	}, "Review Everything (recommended): grades both sides in every game. Review My Play: the status shows your grades. Scout Opponent: the status shows your opponent's grades. Online Only: grades online games only.", v2356("grades"))
	t1._toggle(v2446, "Enable Move Grades", "MoveGrades", "Grades every move the moment it is played, with the game's own review labels: Brilliant, Great, Best, Excellent, Good, Book, Inaccuracy, Mistake, Miss or Blunder. Uses the game review's rules on Auto Play's deeper engine, so grades are more accurate than the post-game review. The grade shows on the status and Grade Count counts each side's grades for the game; Good Move Colors and Mistake Colors color them on the board.", v2356("grades"), "MoveGradesKeybind")
	t1._dropdown(v2446, "Grade In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "MoveGradesGames", true, "Which games Move Grades runs in. Nothing selected = it waits.", v2356("grades"))
	t1._dropdown(v2446, "Grade Moves By", {
		"Opponent",
		"You"
	}, "MoveGradesSides", true, "Whose grades the status shows. Both sides are always graded for Grade Count. Nothing selected = it waits.", function()
		t1._wake("status")
	end)
	t1._restore(v2446, "Move Grades")

	local v2447 = t154.Insight:DrawSection({
		Name = "Good Move Colors",
		Position = "right"
	})

	t1._status(v2447, function()
		return t12.GoodColors
	end, function()
		return t1.Grade.colorStatus("GoodColors")
	end)
	t1._preset(v2447, "Good Preset", "GoodColorsPreset", {
		["Every Good Move"] = {
			GoodColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			GoodColorsSide = "Both",
			GoodColorsSquares = "Both",
			GoodColorsGrades = {
				"Best",
				"Book",
				"Brilliant",
				"Excellent",
				"Good",
				"Great"
			},
			GoodColorsTransparency = 20
		},
		Highlights = {
			GoodColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			GoodColorsSide = "Both",
			GoodColorsSquares = "Target",
			GoodColorsGrades = {
				"Brilliant",
				"Great"
			},
			GoodColorsTransparency = 20
		},
		["My Best Moves"] = {
			GoodColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			GoodColorsSide = "You",
			GoodColorsSquares = "Both",
			GoodColorsGrades = {
				"Best",
				"Brilliant",
				"Great"
			},
			GoodColorsTransparency = 20
		},
		["Scout Opponent"] = {
			GoodColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			GoodColorsSide = "Opponent",
			GoodColorsSquares = "Both",
			GoodColorsGrades = {
				"Best",
				"Book",
				"Brilliant",
				"Excellent",
				"Good",
				"Great"
			},
			GoodColorsTransparency = 20
		}
	}, {
		"GoodColorsGames",
		"GoodColorsSide",
		"GoodColorsSquares",
		"GoodColorsGrades",
		"GoodColorsTransparency"
	}, "Every Good Move (recommended): colors Brilliant, Great, Best, Excellent, Good and Book for both sides. Highlights: only Brilliant and Great, on the target square. My Best Moves: Brilliant, Great and Best on your own moves. Scout Opponent: your opponent's good moves.", v2356("grades"))
	t1._toggle(v2447, "Enable Good Move Colors", "GoodColors", "Colors the squares of each graded move that is a good move (Brilliant, Great, Best, Excellent, Good or Book) with its grade's color. Grades the moves itself, so it works with Move Grades on or off.", v2356("grades"), "GoodColorsKeybind")
	t1._segment(v2447, "Color Moves By", "GoodColorsSide", {
		{
			"YOU",
			"You"
		},
		{
			"BOTH",
			"Both"
		},
		{
			"OPPONENT",
			"Opponent"
		}
	}, "BOTH (recommended): colors good moves by either side. YOU: your own moves only. OPPONENT: your opponent's moves only.", v2356("grades"))
	t1._segment(v2447, "Color Squares", "GoodColorsSquares", {
		{
			"BOTH",
			"Both"
		},
		{
			"TARGET",
			"Target"
		}
	}, "BOTH (recommended): colors the square the piece left and the square it landed on. TARGET: only the square it landed on, which keeps the board cleaner.", v2356("grades"))
	t1._dropdown(v2447, "Color In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "GoodColorsGames", true, "Which games Good Move Colors colors (Bot, Online and Tournament games). Nothing selected = it waits.", v2356("grades"))
	t1._dropdown(v2447, "Color Grades", {
		"Best",
		"Book",
		"Brilliant",
		"Excellent",
		"Good",
		"Great"
	}, "GoodColorsGrades", true, "Which good moves are colored; the others leave the board clear. Nothing selected = it waits.", v2356("grades"))
	t1._slider(v2447, "Color Transparency", 0, 90, "GoodColorsTransparency", "Transparency of the good move colors in percent.", v2356("grades"), "%")
	v2439(v2447, "Brilliant Color", "MoveGradesBrilliantColor", "Color of a sound sacrifice: a knight, bishop, rook or queen left where it can be taken, and still the best or near best move.", "grades")
	v2439(v2447, "Great Color", "MoveGradesGreatColor", "Color of the engine's move when it was the only good one (every other move is 1.5+ pawns worse).", "grades")
	v2439(v2447, "Best Color", "MoveGradesBestColor", "Color of the engine's best move, or a move that checkmates.", "grades")
	v2439(v2447, "Excellent Color", "MoveGradesExcellentColor", "Color of moves that lose under a quarter pawn.", "grades")
	v2439(v2447, "Good Color", "MoveGradesGoodColor", "Color of moves that lose under 0.7 of a pawn.", "grades")
	v2439(v2447, "Book Color", "MoveGradesBookColor", "Color of sound opening moves in the first 3 moves each.", "grades")
	t1._restore(v2447, "Good Move Colors")

	local v2448 = t154.Insight:DrawSection({
		Name = "Mistake Colors",
		Position = "left"
	})

	t1._status(v2448, function()
		return t12.MistakeColors
	end, function()
		return t1.Grade.colorStatus("MistakeColors")
	end)
	t1._preset(v2448, "Mistake Preset", "MistakeColorsPreset", {
		["Big Mistakes"] = {
			MistakeColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			MistakeColorsSide = "Both",
			MistakeColorsSquares = "Both",
			MistakeColorsGrades = {
				"Blunder",
				"Miss",
				"Mistake"
			},
			MistakeColorsTransparency = 20
		},
		["Every Mistake"] = {
			MistakeColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			MistakeColorsSide = "Both",
			MistakeColorsSquares = "Both",
			MistakeColorsGrades = {
				"Blunder",
				"Inaccuracy",
				"Miss",
				"Mistake"
			},
			MistakeColorsTransparency = 20
		},
		["My Mistakes"] = {
			MistakeColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			MistakeColorsSide = "You",
			MistakeColorsSquares = "Both",
			MistakeColorsGrades = {
				"Blunder",
				"Inaccuracy",
				"Miss",
				"Mistake"
			},
			MistakeColorsTransparency = 20
		},
		["Scout Opponent"] = {
			MistakeColorsGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			MistakeColorsSide = "Opponent",
			MistakeColorsSquares = "Both",
			MistakeColorsGrades = {
				"Blunder",
				"Inaccuracy",
				"Miss",
				"Mistake"
			},
			MistakeColorsTransparency = 20
		}
	}, {
		"MistakeColorsGames",
		"MistakeColorsSide",
		"MistakeColorsSquares",
		"MistakeColorsGrades",
		"MistakeColorsTransparency"
	}, "Every Mistake (recommended): colors Inaccuracy, Mistake, Miss and Blunder for both sides. Big Mistakes: Mistake, Miss and Blunder only. My Mistakes: your own moves, to learn from them. Scout Opponent: your opponent's mistakes, to punish them.", v2356("grades"))
	t1._toggle(v2448, "Enable Mistake Colors", "MistakeColors", "Colors the squares of each graded move that is a mistake (Inaccuracy, Mistake, Miss or Blunder) with its grade's color. Grades the moves itself, so it works with Move Grades on or off.", v2356("grades"), "MistakeColorsKeybind")
	t1._segment(v2448, "Color Moves By", "MistakeColorsSide", {
		{
			"YOU",
			"You"
		},
		{
			"BOTH",
			"Both"
		},
		{
			"OPPONENT",
			"Opponent"
		}
	}, "BOTH (recommended): colors mistakes by either side. YOU: your own moves only. OPPONENT: your opponent's moves only.", v2356("grades"))
	t1._segment(v2448, "Color Squares", "MistakeColorsSquares", {
		{
			"BOTH",
			"Both"
		},
		{
			"TARGET",
			"Target"
		}
	}, "BOTH (recommended): colors the square the piece left and the square it landed on. TARGET: only the square it landed on, which keeps the board cleaner.", v2356("grades"))
	t1._dropdown(v2448, "Color In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "MistakeColorsGames", true, "Which games Mistake Colors colors (Bot, Online and Tournament games). Nothing selected = it waits.", v2356("grades"))
	t1._dropdown(v2448, "Color Grades", {
		"Blunder",
		"Inaccuracy",
		"Miss",
		"Mistake"
	}, "MistakeColorsGrades", true, "Which mistakes are colored; the others leave the board clear. Nothing selected = it waits.", v2356("grades"))
	t1._slider(v2448, "Color Transparency", 0, 90, "MistakeColorsTransparency", "Transparency of the mistake colors in percent.", v2356("grades"), "%")
	v2439(v2448, "Inaccuracy Color", "MoveGradesInaccuracyColor", "Color of moves that lose 0.7 to 1.5 pawns.", "grades")
	v2439(v2448, "Mistake Color", "MoveGradesMistakeColor", "Color of moves that lose 1.5 to 3 pawns.", "grades")
	v2439(v2448, "Miss Color", "MoveGradesMissColor", "Color of moves that let the opponent off the hook right after their mistake or blunder.", "grades")
	v2439(v2448, "Blunder Color", "MoveGradesBlunderColor", "Color of moves that lose 3+ pawns, or miss a mate.", "grades")
	t1._restore(v2448, "Mistake Colors")

	local v2449 = t154.Preview:DrawSection({
		Name = "Square Control",
		Position = "right"
	})

	t1._status(v2449, function()
		return t12.SquareControl
	end, t1.Control.status)
	t1._preset(v2449, "Control Preset", "ControlPreset", {
		["Full Map"] = {
			SquareControlGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			SquareControlShow = {
				"Contested",
				"Opponent Squares",
				"Your Squares"
			},
			SquareControlTransparency = 30
		},
		["Battle Lines"] = {
			SquareControlGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			SquareControlShow = { "Contested" },
			SquareControlTransparency = 30
		},
		["Their Space"] = {
			SquareControlGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			SquareControlShow = { "Opponent Squares" },
			SquareControlTransparency = 30
		},
		["Soft Overlay"] = {
			SquareControlGames = {
				"Bot Games",
				"Online Games",
				"Tournament Games"
			},
			SquareControlShow = {
				"Contested",
				"Opponent Squares",
				"Your Squares"
			},
			SquareControlTransparency = 60
		}
	}, {
		"SquareControlGames",
		"SquareControlShow",
		"SquareControlTransparency"
	}, "Full Map (recommended): every attacked square in all three colors. Battle Lines: only squares both sides fight over. Their Space: only squares your opponent alone attacks, where your pieces are not safe. Soft Overlay: the full map at 60% transparency.", v2356("control"))
	v2439(v2449, "Your Color", "SquareControlYouColor", "Color of the squares only your pieces attack.", "control")
	v2439(v2449, "Opponent Color", "SquareControlOppColor", "Color of the squares only your opponent's pieces attack.", "control")
	v2439(v2449, "Contested Color", "SquareControlBothColor", "Color of the squares both sides attack.", "control")
	t1._toggle(v2449, "Enable Square Control", "SquareControl", "Colors every square by who attacks it, beneath the other marks: yours, your opponent's, or contested. Shows space, weak squares and where your pieces work. No engine search.", v2356("control"), "SquareControlKeybind")
	t1._dropdown(v2449, "Show In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "SquareControlGames", true, "Which games Square Control colors. Nothing selected = it waits.", v2356("control"))
	t1._dropdown(v2449, "Control Marks", {
		"Contested",
		"Opponent Squares",
		"Your Squares"
	}, "SquareControlShow", true, "Contested: squares both sides attack. Opponent Squares: only your opponent attacks them. Your Squares: only you attack them. Nothing selected = it waits.", v2356("control"))
	t1._slider(v2449, "Control Transparency", 0, 90, "SquareControlTransparency", "Transparency of the colored squares in percent.", v2356("control"), "%")
	t1._restore(v2449, "Square Control")

	local v2450 = t154.Preview:DrawSection({
		Name = "Auto Play ESP",
		Position = "left"
	})

	t1._status(v2450, function()
		return t12.AutoEsp
	end, t1.AutoEsp.status)
	v2439(v2450, "Auto Play Color", "AutoEspColor", "Color of Auto Play's move squares (red by default).", "autoesp")
	t1._toggle(v2450, "Enable Auto Play ESP", "AutoEsp", "Previews the move Auto Play is about to play as a dimmed copy of the piece on its square, from the moment Auto Play picks it until it is played (all of Move Delay). The status names the move and where it came from (engine depth, opening book, or the bot it plays like).", v2356("autoesp"), "AutoEspKeybind")
	t1._dropdown(v2450, "Show In", {
		"Bot Games",
		"Online Games",
		"Tournament Games"
	}, "AutoEspGames", true, "Which games Auto Play ESP marks. Nothing selected = it waits.", v2356("autoesp"))
	t1._dropdown(v2450, "Auto Play Marks", {
		"Arrow",
		"Ghost Piece",
		"Squares"
	}, "AutoEspMarks", true, "Arrow: an outlined arrow from the piece Auto Play moves to its square. Ghost Piece: a dimmed copy of the piece on the square Auto Play moves it to. Squares: outlines the from and to squares. Nothing selected = it waits.", v2356("autoesp"))
	t1._segment(v2450, "Arrow Layer", "AutoEspArrowLayer", {
		{
			"ABOVE",
			"Above Pieces"
		},
		{
			"UNDER",
			"Under Pieces"
		}
	}, "ABOVE (recommended): the arrow draws over the pieces. UNDER: the arrow draws beneath the game's pieces, so the pieces stay readable.", v2356("autoesp"))
	t1._slider(v2450, "Auto Play Size", 0.1, 1.9, "AutoEspSize", "Square outline and Arrow thickness: 1 is normal, 0.1 the thinnest, 1.9 the thickest.", v2356("autoesp"), "x", 1)
	t1._slider(v2450, "Auto Play Transparency", 0, 90, "AutoEspTransparency", "Transparency of the marks in percent.", v2356("autoesp"), "%")
	t1._slider(v2450, "Auto Play Arrow Transparency", 0, 90, "AutoEspArrowTransparency", "Transparency of the Arrow in percent: higher is fainter.", v2356("autoesp"), "%")
	t1._slider(v2450, "Auto Play Preview Transparency", 0, 95, "AutoEspGhostTransparency", "Transparency of the Ghost Piece preview in percent: higher is fainter.", v2356("autoesp"), "%")
	t1._restore(v2450, "Auto Play ESP")
end

do
	local function v2451()
		t1.EspText.wake()
	end

	local v2452 = t154.Text:DrawSection({
		Name = "Text Labels",
		Position = "left"
	})

	t1._status(v2452, function()
		return t12.EspText
	end, t1.EspText.status)

	local t161 = {
		"Auto Play ESP",
		"Best Move ESP",
		"Grade Colors",
		"Play Assist",
		"Threat ESP"
	}

	t1._preset(v2452, "Text Preset", "EspTextPreset", {
		Readable = {
			EspTextOn = t161,
			EspTextSize = 1,
			EspTextTransparency = 35,
			EspTextOutline = 30
		},
		["Large Text"] = {
			EspTextOn = t161,
			EspTextSize = 1.4,
			EspTextTransparency = 35,
			EspTextOutline = 30
		},
		Subtle = {
			EspTextOn = t161,
			EspTextSize = 0.8,
			EspTextTransparency = 60,
			EspTextOutline = 20
		},
		["Every ESP"] = {
			EspTextOn = {
				"Auto Play ESP",
				"Best Move ESP",
				"Grade Colors",
				"Play Assist",
				"Square Control",
				"Threat ESP"
			},
			EspTextSize = 1,
			EspTextTransparency = 35,
			EspTextOutline = 30
		}
	}, {
		"EspTextOn",
		"EspTextSize",
		"EspTextTransparency",
		"EspTextOutline"
	}, "Readable (recommended): every move ESP and Grade Colors name their marks, see-through, in their own colors. Large Text: the same, bigger. Subtle: smaller and fainter, with a lighter outline. Every ESP: Square Control's squares too (You, Opp, Both).", v2451)
	t1._toggle(v2452, "Enable ESP Text", "EspText", "Writes what each mark means on its square, in that ESP's own color: Best and Win (Best Move ESP), Threat and Hanging (Threat ESP), Auto Play, Play Assist, the grade's name (Grade Colors), and You, Opp or Both (Square Control). The word goes on the square the move goes to and on each filled square, and follows it when the board flips.", v2451, "EspTextKeybind")
	t1._dropdown(v2452, "Text On", {
		"Auto Play ESP",
		"Best Move ESP",
		"Grade Colors",
		"Play Assist",
		"Square Control",
		"Threat ESP"
	}, "EspTextOn", true, "Which ESPs write their words; each still needs its own toggle on. Nothing selected = it waits.", v2451)
	t1._slider(v2452, "Text Size", 0.1, 1.9, "EspTextSize", "Size of the words: 1 is normal, 0.1 the smallest, 1.9 the largest. Long words shrink to fit their square.", v2451, "x", 1)
	t1._slider(v2452, "Text Transparency", 0, 90, "EspTextTransparency", "Transparency of the words and their outline in percent: higher is fainter.", v2451, "%")
	t1._slider(v2452, "Outline Darkness", 0, 100, "EspTextOutline", "How much darker than the word its outline is, in percent: 0 is the word's own color, 100 is black.", v2451, "%")
	t1._restore(v2452, "Text Labels")

	local v2454 = t154.Text:DrawSection({
		Name = "Text Position",
		Position = "right"
	})

	t1._status(v2454, function()
		return t12.EspText
	end, t1.EspText.posStatus)
	t1._preset(v2454, "Position Preset", "TextPositionPreset", {
		Centered = {
			EspTextOffsetX = 0,
			EspTextOffsetY = 0
		},
		["Top Of Square"] = {
			EspTextOffsetX = 0,
			EspTextOffsetY = 32
		},
		["Bottom Of Square"] = {
			EspTextOffsetX = 0,
			EspTextOffsetY = -32
		},
		["Above Square"] = {
			EspTextOffsetX = 0,
			EspTextOffsetY = 62
		}
	}, {
		"EspTextOffsetX",
		"EspTextOffsetY"
	}, "Centered (recommended): each word in the middle of its square. Top Of Square and Bottom Of Square: along that edge. Above Square: just over it, clear of the piece.", v2451)
	t1._slider(v2454, "Offset X", -100, 100, "EspTextOffsetX", "Moves every word sideways from the center of its own square, in percent of a square: positive is right, 0 is centered. Words follow their squares, so this works wherever the mark is.", v2451, "%")
	t1._slider(v2454, "Offset Y", -100, 100, "EspTextOffsetY", "Moves every word up or down from the center of its own square, in percent of a square: positive is up, 0 is centered. Words follow their squares, so this works wherever the mark is.", v2451, "%")
	t1._restore(v2454, "Text Position")
end

do
	local v2455 = t154.Match:DrawSection({
		Name = "Auto Queue",
		Position = "left"
	})

	t1._status(v2455, function()
		return t12.AutoQueue
	end, t1.Q.status)

	local function v2456(p612)
		local v2457 = t1.G.tcLabel(p612)

		return v2457 ~= p612 and v2457 or t12.TimeControl
	end

	t1._preset(v2455, "Queue Preset", "QueuePreset", {
		["Daily Tasks"] = function()
			return {
				TimeControl = v2456("3+2"),
				QueueDelay = v2355(1, 3)
			}
		end,
		["Fast Games"] = function()
			return {
				TimeControl = v2456("1+0"),
				QueueDelay = v2355(0, 2)
			}
		end,
		["Long Games"] = function()
			return {
				TimeControl = v2456("10+0"),
				QueueDelay = v2355(2, 5)
			}
		end
	}, {
		"TimeControl",
		"QueueDelay"
	}, "Daily Tasks (recommended): 3 | 2 games, enough clock for Auto Play's full think every move, finishing the play, win and capture daily tasks. Fast Games: 1 min games. Long Games: 10 min games.", v2356("queue"))
	t1._toggle(v2455, "Enable Auto Queue", "AutoQueue", "Searches for an online game at Time Control whenever you are not in one, and again after each game ends. Turning it off cancels the search.", function(p613)
		if not p613 then
			t1.Q.cancel("queue")
		end

		t1._wake("queue")
	end, "AutoQueueKeybind")
	t1._drops.TimeControl = t1._dropdown(v2455, "Time Control", v2358.TimeControl, "TimeControl", false, "The game's time controls. 3 | 2 (recommended): enough time for Auto Play's full think every move.", v2356("queue"))
	t1._range(v2455, "Queue Delay", "QueueDelay", "Seconds after a game before searching again.", " s")
	t1._restore(v2455, "Auto Queue")
end

do
	local v2458 = t154.Match:DrawSection({
		Name = "Bot Games",
		Position = "right"
	})

	t1._status(v2458, function()
		return t12.AutoBots
	end, t1.Bots.status)

	local function v2459(p614)
		local v2460 = t1.G.bots()
		local v2461 = p614 == "weakest" and v2460[1] or p614 == "strongest" and v2460[#v2460] or nil

		if not v2461 then
			for _, v in ipairs(v2460) do
				if v.key == p614 then
					v2461 = v
				end
			end
		end

		return v2461 and v25(v2461) or t12.FixedBot
	end

	t1._preset(v2458, "Bot Preset", "BotPreset", {
		Ladder = function()
			return {
				BotPick = "Next Unbeaten",
				FixedBot = v2459("vega"),
				BotColor = "Random",
				BotDelay = v2355(1, 3)
			}
		end,
		["Easy Wins"] = function()
			return {
				BotPick = "Fixed Bot",
				FixedBot = v2459("weakest"),
				BotColor = "Random",
				BotDelay = v2355(1, 3)
			}
		end,
		["Strongest Bot"] = function()
			return {
				BotPick = "Fixed Bot",
				FixedBot = v2459("strongest"),
				BotColor = "Random",
				BotDelay = v2355(1, 3)
			}
		end
	}, {
		"BotPick",
		"FixedBot",
		"BotColor",
		"BotDelay"
	}, "Ladder (recommended): the weakest bot you have not beaten yet, up the list, then the Fixed Bot once every bot is beaten; each game counts for the play, win and capture daily tasks. Easy Wins: always the weakest bot. Strongest Bot: always the strongest bot.", v2356("bots"))
	t1._toggle(v2458, "Enable Bot Games", "AutoBots", "Starts bot games back to back while you are in the lobby. Pair it with Auto Play to win them, or play them yourself. Bot games are untimed.", v2356("bots"), "AutoBotsKeybind")
	t1._segment(v2458, "Bot Pick", "BotPick", {
		{
			"UNBEATEN",
			"Next Unbeaten"
		},
		{
			"FIXED",
			"Fixed Bot"
		}
	}, "UNBEATEN (recommended): the weakest bot without a win from you yet. FIXED: always the Fixed Bot.", v2356("bots"))
	t1._drops.FixedBot = t1._dropdown(v2458, "Fixed Bot", v2358.FixedBot, "FixedBot", false, "The bot for Fixed Bot, and Next Unbeaten's bot once every bot is beaten.", v2356("bots"))
	t1._dropdown(v2458, "Bot Color", {
		"Black",
		"Random",
		"White"
	}, "BotColor", false, "Your color in bot games.", v2356("bots"))
	t1._range(v2458, "Bot Delay", "BotDelay", "Seconds between bot games.", " s")
	t1._restore(v2458, "Bot Games")
end

local v2464 = t154.Tour:DrawSection({
	Name = "Auto Tournament",
	Position = "left"
})

t1._status(v2464, function()
	return t12.AutoTour
end, t1.Tour.status)
t1.registerStatus({
	para = v2464:AddParagraph({
		Title = "Bracket",
		Content = "[IDLE]"
	}),
	on = function()
		return t12.AutoTour
	end,
	live = t1.Tour.info,
	idle = "[IDLE]"
})
t1.Tour.bar = v2464:AddProgressBar({
	Name = "Next Tournament",
	Default = 0,
	Max = 100,
	Suffix = "%"
})
t1._preset(v2464, "Tournament Preset", "TourPreset", {
	["Every Tournament"] = function()
		return {
			TourActions = {
				"Return To Lobby",
				"Sign Up"
			},
			TourHold = 2,
			TourDelay = v2355(1, 3)
		}
	end,
	["Stay And Watch"] = function()
		return {
			TourActions = { "Sign Up" },
			TourHold = 2,
			TourDelay = v2355(1, 3)
		}
	end,
	["Early Stop"] = function()
		return {
			TourActions = {
				"Return To Lobby",
				"Sign Up"
			},
			TourHold = 10,
			TourDelay = v2355(1, 3)
		}
	end
}, {
	"TourActions",
	"TourHold",
	"TourDelay"
}, "Every Tournament (recommended): signs up for each tournament, keeps playing until a game could run past the start, stops everything 2 min before it, and goes back to the lobby once you are out. Stay And Watch: stays on the bracket server to watch the rest. Early Stop: stops everything 10 min before the start.", v2356("tour"))
t1._toggle(v2464, "Enable Auto Tournament", "AutoTour", "Signs up for the tournament every 2 hours between your games once you have the 10 rated wins it needs. The server moves you to your bracket at the start and each round starts by itself; turn on Auto Play with Tournament Games in Play In to win them.", v2356("tour"), "AutoTourKeybind")
t1._dropdown(v2464, "Tournament Actions", {
	"Return To Lobby",
	"Sign Up"
}, "TourActions", true, "Return To Lobby: leaves the bracket server for the lobby once you are knocked out or the tournament ends. Sign Up: signs up for each tournament between games.", v2356("tour"))
t1._slider(v2464, "Tournament Hold", 0, 30, "TourHold", "Minutes before the start when every game stops starting, Bot Games included, so you are free when the server moves you. Before that Auto Queue keeps queueing only while a game of its time control (both clocks run out, 50 moves of increment each) surely ends before the hold, cancels a search that no longer fits, and Challenges only accepts games that fit. The game itself lets you queue, and missing the start loses the round.", v2356("tour"), " min")
t1._range(v2464, "Tournament Delay", "TourDelay", "Seconds Auto Tournament waits before signing up and before going back to the lobby: a new random time inside this range each time.", " s")
t1._restore(v2464, "Auto Tournament")

do
	local v2465 = t154.Social:DrawSection({
		Name = "Challenges",
		Position = "left"
	})

	t1._status(v2465, function()
		return t12.AutoChallenges
	end, t1.Chal.status)

	local function v2466()
		return v26(t1.G.tcs(), "label")
	end

	t1._preset(v2465, "Challenge Preset", "ChallengePreset", {
		["Your Time Controls"] = function()
			return {
				ChallengeRule = "Accept Chosen Controls",
				ChallengeControls = v2466()
			}
		end,
		["Fast Games Only"] = function()
			return {
				ChallengeRule = "Accept Chosen Controls",
				ChallengeControls = { v2466()[1] }
			}
		end,
		["Take Everyone"] = function()
			return {
				ChallengeRule = "Accept All",
				ChallengeControls = v2466()
			}
		end,
		["No Challenges"] = function()
			return {
				ChallengeRule = "Decline All",
				ChallengeControls = v2466()
			}
		end
	}, {
		"ChallengeRule",
		"ChallengeControls"
	}, "Your Time Controls (recommended): accepts challenges at every time control you keep in Accepted Controls. Fast Games Only: only the shortest time control. Take Everyone: accepts every challenge. No Challenges: declines every challenge.", v2356("challenges"))
	t1._toggle(v2465, "Enable Challenges", "AutoChallenges", "Answers challenges from other players by Challenge Rule the moment they arrive.", v2356("challenges"), "AutoChallengesKeybind")
	t1._segment(v2465, "Challenge Rule", "ChallengeRule", {
		{
			"ACCEPT",
			"Accept All"
		},
		{
			"CHOSEN",
			"Accept Chosen Controls"
		},
		{
			"DECLINE",
			"Decline All"
		}
	}, "CHOSEN (recommended): accepts challenges at an Accepted Controls time control and declines the rest. ACCEPT / DECLINE: every challenge. A challenge during your own game is always declined.", v2356("challenges"))
	t1._drops.ChallengeControls = t1._dropdown(v2465, "Accepted Controls", v2358.ChallengeControls, "ChallengeControls", true, "Time controls CHOSEN accepts.")
	t1._restore(v2465, "Challenges")
end

local v2467 = t154.Social:DrawSection({
	Name = "Quick Chat",
	Position = "right"
})

t1._status(v2467, function()
	return t12.AutoChat
end, t1.Chat.status)
t1._preset(v2467, "Chat Preset", "ChatPreset", {
	["Full Courtesy"] = {
		ChatActions = {
			"Greet At Start",
			"Thank At End"
		},
		ChatDelay = v2355(1, 3)
	},
	["Greet Only"] = {
		ChatActions = { "Greet At Start" },
		ChatDelay = v2355(1, 3)
	},
	["Thank Only"] = {
		ChatActions = { "Thank At End" },
		ChatDelay = v2355(1, 3)
	},
	["Quick Replies"] = {
		ChatActions = {
			"Greet At Start",
			"Thank At End"
		},
		ChatDelay = v2355(0, 1)
	}
}, {
	"ChatActions",
	"ChatDelay"
}, "Full Courtesy (recommended): greets at the start and thanks at the end, 1-3 s after each. Greet Only / Thank Only: one line a game. Quick Replies: both lines within a second.", v2356("chat"))
t1._toggle(v2467, "Enable Quick Chat", "AutoChat", "Sends the game's own quick chat lines in online games.", v2356("chat"), "AutoChatKeybind")
t1._dropdown(v2467, "Chat Actions", {
	"Greet At Start",
	"Thank At End"
}, "ChatActions", true, "Greet At Start: Greeting in the first move. Thank At End: End Message after the result.", v2356("chat"))
t1._drops.GreetMessage = t1._dropdown(v2467, "Greeting", v2358.GreetMessage, "GreetMessage", true, "The quick chat lines for the start. Pick several and each game sends one of them at random.")
t1._drops.EndMessage = t1._dropdown(v2467, "End Message", v2358.EndMessage, "EndMessage", true, "The quick chat lines for the end. Pick several and each game sends one of them at random.")
t1._range(v2467, "Chat Delay", "ChatDelay", "Seconds to wait before each quick chat line; a new random time inside this range every time, so it never sends at the same moment.", " s")
t1._restore(v2467, "Quick Chat")

local v2468 = t154.Puzzles:DrawSection({
	Name = "Auto Puzzles",
	Position = "left"
})

t1._status(v2468, function()
	return t12.AutoPuzzles
end, t1.Puz.status)
t1._preset(v2468, "Puzzle Preset", "PuzzlePreset", {
	Paced = {
		PuzzlePace = v2355(0.8, 2),
		PuzzleNextDelay = v2355(1, 2)
	},
	Relaxed = {
		PuzzlePace = v2355(3, 8),
		PuzzleNextDelay = v2355(2, 4)
	},
	Quick = {
		PuzzlePace = v2355(0.3, 0.6),
		PuzzleNextDelay = v2355(0.5, 1)
	}
}, {
	"PuzzlePace",
	"PuzzleNextDelay"
}, "Paced (recommended): each move after 0.8-2 s and the next puzzle 1-2 s later. Relaxed: 3-8 s a move. Quick: under a second a move.", v2356("puzzles"))
t1._toggle(v2468, "Enable Auto Puzzles", "AutoPuzzles", "Opens the game's rated puzzles and plays every move of each one, then loads the next. Waits while you are in a game or searching, and steps aside between puzzles for Auto Queue and Bot Games.", v2356("puzzles"), "AutoPuzzlesKeybind")
t1._range(v2468, "Move Pace", "PuzzlePace", "Seconds before each puzzle move.", " s")
t1._range(v2468, "Next Puzzle Delay", "PuzzleNextDelay", "Seconds after a puzzle before loading the next.", " s")
t1._restore(v2468, "Auto Puzzles")

local v2469 = t154.Puzzles:DrawSection({
	Name = "Puzzle Rush",
	Position = "right"
})

t1._status(v2469, function()
	return t12.AutoRush
end, t1.Rush.status)
t1._preset(v2469, "Run Preset", "RunPreset", {
	Paced = {
		RushMode = "Survival",
		RushPace = v2355(0.4, 0.8),
		RushRestart = v2355(3, 6)
	},
	["Timed Runs"] = {
		RushMode = "3 Minutes",
		RushPace = v2355(0.3, 0.6),
		RushRestart = v2355(3, 6)
	},
	Relaxed = {
		RushMode = "Survival",
		RushPace = v2355(1.5, 3),
		RushRestart = v2355(5, 10)
	}
}, {
	"RushMode",
	"RushPace",
	"RushRestart"
}, "Paced (recommended): Survival runs, each move after 0.4-0.8 s. Timed Runs: 3 minute runs, as many puzzles as the clock allows. Relaxed: Survival at 1.5-3 s a move.", v2356("rush"))
t1._toggle(v2469, "Enable Puzzle Rush", "AutoRush", "Starts Puzzle Rush runs back to back in Rush Mode and plays every puzzle of the run; the game turns each run in. Waits while you are in a game or searching.", v2356("rush"), "AutoRushKeybind")
t1._dropdown(v2469, "Rush Mode", {
	"3 Minutes",
	"5 Minutes",
	"Survival"
}, "RushMode", false, "The game's Puzzle Rush modes. Survival (recommended): the run lasts until three misses.", v2356("rush"))
t1._range(v2469, "Move Pace", "RushPace", "Seconds before each run move.", " s")
t1._range(v2469, "Run Restart", "RushRestart", "Seconds between runs.", " s")
t1._restore(v2469, "Puzzle Rush")

local v2470 = t154.Learn:DrawSection({
	Name = "Lessons",
	Position = "left"
})

t1._status(v2470, function()
	return t12.AutoLessons
end, t1.Les.status)
t1._preset(v2470, "Lesson Preset", "LessonPreset", {
	Paced = {
		LessonPace = v2355(20, 45)
	},
	Thorough = {
		LessonPace = v2355(60, 120)
	},
	Quick = {
		LessonPace = v2355(8, 15)
	}
}, { "LessonPace" }, "Paced (recommended): each lesson after 20-45 s, about the time it takes to read one. Thorough: 1-2 minutes a lesson. Quick: 8-15 s.", v2356("lessons"))
t1._toggle(v2470, "Enable Lessons", "AutoLessons", "Completes the game's course lessons in order, each after Lesson Pace. Stops when every lesson is done.", v2356("lessons"), "AutoLessonsKeybind")
t1._range(v2470, "Lesson Pace", "LessonPace", "Seconds spent on each lesson.", " s")
t1._restore(v2470, "Lessons")

local v2471 = t154.Profile:DrawSection({
	Name = "Game Settings",
	Position = "right"
})

t1._status(v2471, function()
	return t12.GameSettings
end, t1.Prefs.status)
t1._toggle(v2471, "Enable Game Settings", "GameSettings", "Sets the game's own settings below and puts your old values back when turned off.", v2356("prefs"), "GameSettingsKeybind")
t1._dropdown(v2471, "Setting Choices", {
	"Auto Queen",
	"Mute Music",
	"Mute Sounds",
	"No Animations",
	"No Resign Confirm"
}, "SettingChoices", true, "Auto Queen: pawns promote to a queen without the picker. Mute Music / Mute Sounds: silences them. No Animations: pieces jump instead of sliding, for fast games. No Resign Confirm: resign without the confirm box.", v2356("prefs"))
t1._restore(v2471, "Game Settings")

local v2472 = t154.Profile:DrawSection({
	Name = "Rewards",
	Position = "left"
})

t1._status(v2472, function()
	return t12.AutoReward
end, t1.Reward.status)
t1._preset(v2472, "Reward Preset", "RewardPreset", {
	["Claim Everything"] = function()
		return {
			ClaimRewards = {
				"Codes",
				"Daily Tasks",
				"Weekly Quest"
			},
			RedeemCodes = t1.G.codes()
		}
	end,
	["Tasks Only"] = function()
		return {
			ClaimRewards = {
				"Daily Tasks",
				"Weekly Quest"
			},
			RedeemCodes = t1.G.codes()
		}
	end,
	["Codes Only"] = function()
		return {
			ClaimRewards = { "Codes" },
			RedeemCodes = t1.G.codes()
		}
	end
}, {
	"ClaimRewards",
	"RedeemCodes"
}, "Claim Everything (recommended): claims each daily task and the weekly quest the moment they are finished and redeems every code. Tasks Only: the daily tasks and the weekly quest. Codes Only: just the codes.", v2356("reward"))
t1._toggle(v2472, "Enable Auto Rewards", "AutoReward", "Claims finished daily tasks for their tokens and redeems the codes below. Codes need the 1 Elo Chess group; Auto Rewards reports it and never joins for you.", v2356("reward"), "AutoRewardKeybind")
t1._dropdown(v2472, "Claim Rewards", {
	"Codes",
	"Daily Tasks",
	"Weekly Quest"
}, "ClaimRewards", true, "Codes: redeems Redeem Codes. Daily Tasks: claims each finished daily task. Weekly Quest: claims the weekly quest's tokens once it is done.", v2356("reward"))
t1._drops.RedeemCodes = t1._dropdown(v2472, "Redeem Codes", v2358.RedeemCodes, "RedeemCodes", true, "Codes the game shows on its codes card, plus known ones.", v2356("reward"))
t1._restore(v2472, "Rewards")

do
	local v2473 = t154.Profile:DrawSection({
		Name = "Name Spoofer",
		Position = "left"
	})

	t1._status(v2473, function()
		return t12.NameSpoof
	end, t1.Spoof.status)
	t1._preset(v2473, "Spoof Preset", "SpoofPreset", {
		Everywhere = {
			SpoofIn = {
				"Avatar Picture",
				"Overhead Name",
				"Screen Text",
				"World Text"
			}
		},
		["Screen Only"] = {
			SpoofIn = {
				"Avatar Picture",
				"Screen Text"
			}
		}
	}, { "SpoofIn" }, "Everywhere (recommended): your avatar picture, the menus, player cards, player lists, profile cards, any world name text and your overhead name. Screen Only: your avatar picture and the menus, player cards, player lists and profile cards, leaving the world alone.", v2356("spoof"))
	t1._toggle(v2473, "Enable Name Spoofer", "NameSpoof", "Shows Spoof Name instead of your username and display name in RoChess!'s text, and the ROCHESS logo instead of your avatar picture, on your screen only. Everything goes back when you switch it off.", v2356("spoof"), "NameSpoofKeybind")
	t1._track(v2473, "SpoofName")

	local v2474 = v2473:AddTextBox({
		Name = "Spoof Name",
		Default = t12.SpoofName,
		Placeholder = "Player",
		Numeric = false,
		Flag = "SpoofName",
		Callback = function(p615)
			local spoofName = tostring(p615 or ""):gsub("^%s+", ""):gsub("%s+$", ""):sub(1, 40)

			if spoofName == t12.SpoofName then
				return
			end

			t12.SpoofName = spoofName
			t1._saveSoon()
			t1._settingsChanged()
			t1._wake("spoof")
			t1._wake("status")
		end
	})

	t1._ctl.SpoofName = v2474

	if v2474 and v2474.Link then
		v2474.Link:AddHelper({
			Text = "The name shown in place of your username and display name. Empty = it waits."
		})
	end

	t1._dropdown(v2473, "Spoof In", {
		"Avatar Picture",
		"Overhead Name",
		"Screen Text",
		"World Text"
	}, "SpoofIn", true, "Avatar Picture: the ROCHESS logo in place of your avatar picture on player cards, lists and profiles. Overhead Name: the name over your character. Screen Text: the menus, player cards, player lists and profile cards. World Text: name text on boards and signs in the world. Nothing selected = it waits.", v2356("spoof"))
	t1._restore(v2473, "Name Spoofer")
end

local v2476 = t154.Shop:DrawSection({
	Name = "Auto Buy",
	Position = "left"
})

t1._status(v2476, function()
	return t12.AutoBuy
end, t1.Buy.status)
t1.Buy.bar = v2476:AddProgressBar({
	Name = "Next Purchase",
	Default = 0,
	Max = 100,
	Suffix = "%"
})
t1._preset(v2476, "Buy Preset", "BuyPreset", {
	Collector = function()
		return {
			BuySources = {
				"Crates",
				"Daily Shop"
			},
			BuyRarities = t1.G.rarities(),
			CrateTypes = t1.G.crateNames(),
			BuyOrder = "Rarest First",
			TokenReserve = 0
		}
	end,
	["Daily Shop Only"] = function()
		return {
			BuySources = { "Daily Shop" },
			BuyRarities = t1.G.rarities(),
			CrateTypes = t1.G.crateNames(),
			BuyOrder = "Rarest First",
			TokenReserve = 0
		}
	end,
	["Crates Only"] = function()
		return {
			BuySources = { "Crates" },
			BuyRarities = t1.G.rarities(),
			CrateTypes = t1.G.crateNames(),
			BuyOrder = "Rarest First",
			TokenReserve = 0
		}
	end,
	["Keep Savings"] = function()
		return {
			BuySources = {
				"Crates",
				"Daily Shop"
			},
			BuyRarities = t1.G.rarities(),
			CrateTypes = t1.G.crateNames(),
			BuyOrder = "Cheapest First",
			TokenReserve = 50
		}
	end
}, {
	"BuySources",
	"BuyRarities",
	"CrateTypes",
	"BuyOrder",
	"TokenReserve"
}, "Collector (recommended): rarest daily shop items first, then 10 token crates that still hold items you do not own, spending every token. Daily Shop Only: today's token items only. Crates Only: crates only. Keep Savings: both, cheapest first, always keeping 50 tokens.", v2356("buy"))
t1._toggle(v2476, "Enable Auto Buy", "AutoBuy", "Spends daily task tokens on daily shop items and crates you still need, one at a time, as soon as you have the tokens. Never buys Robux items.", v2356("buy"), "AutoBuyKeybind")
t1._segment(v2476, "Buy Order", "BuyOrder", {
	{
		"RAREST",
		"Rarest First"
	},
	{
		"CHEAPEST",
		"Cheapest First"
	}
}, "RAREST (recommended): the rarest daily shop item first. CHEAPEST: the most items for your tokens.", v2356("buy"))
t1._segment(v2476, "Crate Reel", "CrateReel", {
	{
		"SKIP",
		"Skip Reel"
	},
	{
		"WATCH",
		"Watch Reel"
	}
}, "SKIP (recommended): presses the crate reel's own Skip the moment it starts, so crates open back to back. WATCH: lets each 4.6 s reel play out before the next crate.", v2356("buy"))
t1._dropdown(v2476, "Buy From", {
	"Crates",
	"Daily Shop"
}, "BuySources", true, "Daily Shop: today's token items in Buy Rarities. Crates: Crate Types that still hold an item you do not own. Nothing selected = Auto Buy waits.", v2356("buy"))
t1._drops.BuyRarities = t1._dropdown(v2476, "Buy Rarities", v2358.BuyRarities, "BuyRarities", true, "Daily shop rarities Auto Buy takes.", v2356("buy"))
t1._drops.CrateTypes = t1._dropdown(v2476, "Crate Types", v2358.CrateTypes, "CrateTypes", true, "Crates Auto Buy opens, event crates included while they are on sale.", v2356("buy"))
t1._slider(v2476, "Token Reserve", 0, 200, "TokenReserve", "Tokens Auto Buy always leaves unspent.", v2356("buy"), "")
t1._restore(v2476, "Auto Buy")

local v2477 = t154.Shop:DrawSection({
	Name = "Auto Equip",
	Position = "right"
})

t1._status(v2477, function()
	return t12.AutoEquip
end, t1.Equip.status)
t1._preset(v2477, "Equip Preset", "EquipPreset", {
	["Best Owned"] = function()
		return {
			EquipRule = "Rarest Owned",
			EquipTypes = t1.G.categoryNames()
		}
	end,
	["Latest Items"] = function()
		return {
			EquipRule = "Newest Owned",
			EquipTypes = t1.G.categoryNames()
		}
	end
}, {
	"EquipRule",
	"EquipTypes"
}, "Best Owned (recommended): your rarest item in every slot. Latest Items: the item you got last in every slot.", v2356("equip"))
t1._toggle(v2477, "Enable Auto Equip", "AutoEquip", "Equips one item per Equip Types slot by Equip Rule, and again after each purchase or crate.", v2356("equip"), "AutoEquipKeybind")
t1._dropdown(v2477, "Equip Rule", {
	"Newest Owned",
	"Rarest Owned"
}, "EquipRule", false, "Rarest Owned (recommended): your rarest owned item in each slot. Newest Owned: the item you got last.", v2356("equip"))
t1._drops.EquipTypes = t1._dropdown(v2477, "Equip Types", v2358.EquipTypes, "EquipTypes", true, "Cosmetic slots Auto Equip manages.", v2356("equip"))
t1._restore(v2477, "Auto Equip")
t1._conn(UserInputService.InputBegan, function(p616, p617)
	if p617 or UserInputService:GetFocusedTextBox() or not t1._kbReg then
		return
	end

	local Name = p616.KeyCode.Name

	for _, v in ipairs(t1._kbReg) do
		local ok, result = pcall(function()
			return v.kb:GetValue()
		end)

		if ok and (result == nil or result == "") and t12[v.kbFlag] ~= "None" then
			t12[v.kbFlag] = "None"
			t1._saveSoon()
		end

		if ok and result ~= "None" and Name == result then
			t12[v.flag] = not t12[v.flag]
			pcall(function()
				v.control:SetValue(t12[v.flag])
			end)
		end
	end
end)
v2354.BuildSettings()
t1._bind()
t1._notify("RoChess", "RoChess! loaded", 4)
t1._resyncStatuses = function()
	for _, v in ipairs(t1._statusRegistry) do
		v._last = nil
	end

	t1.syncStatuses()
end
task.defer(t1._resyncStatuses)
task.delay(6, function()
	if t1.Running then
		t1._resyncStatuses()
	end
end)
