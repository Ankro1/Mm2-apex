--!nolint
--!nocheck

local UI_LIBRARY_URL = "https://cdn.project-reverse.org/wave-ui.luau"

local function loadInterfaceLibrary()
	local uiSource = game:HttpGet(UI_LIBRARY_URL)
	local chunk, raised = loadstring(uiSource, "@wave-ui")

	if not chunk then
		error(raised, 0)
	end

	return chunk()
end

export type Bag = {
	Amount: number,
	Limit: number,
}

export type FarmState = {
	Done: { [unknown]: unknown },
	Fails: { [unknown]: unknown },
	Avoid: { [unknown]: unknown },
	BagHandled: boolean,
	Last: unknown?,
	LastPos: unknown?,
}

export type AcrylicLibrary = {
	ToggleAcrylic: (self: AcrylicLibrary, isEnabled: boolean) -> (),
}

type VectorFields = { X: number, Y: number, Z: number, Magnitude: number }
type Vector = typeof(setmetatable({} :: VectorFields, {
	__add = function(left: VectorFields, right: VectorFields): VectorFields return left end,
	__sub = function(left: VectorFields, right: VectorFields): VectorFields return left end,
}))
type Frame = { Position: Vector }
type Coin = { Position: Vector, Parent: unknown }
type Part = { Position: Vector, CFrame: Frame }
type Character = { FindFirstChild: (self: Character, name: string) -> Part? }
type LookupCharacter = {
	FindFirstChild: (self: LookupCharacter, name: string) -> unknown,
	FindFirstChildOfClass: (self: LookupCharacter, className: string) -> unknown,
}
type LookupPlayer = { Character: LookupCharacter? }
type PingPlayer = { GetNetworkPing: (self: PingPlayer) -> unknown }
type Player = { Character: Character? }
type Heartbeat = { Wait: (self: Heartbeat) -> () }
type AttributeCoin = { GetAttribute: (self: AttributeCoin, name: string) -> unknown }
type Option = { Value: unknown }
type MapCandidate = {
	Parent: unknown,
	IsA: (self: MapCandidate, className: string) -> boolean,
	FindFirstChild: (self: MapCandidate, name: string) -> unknown,
}
type MapWorld = { GetChildren: (self: MapWorld) -> { MapCandidate } }
export type MapDependencies = {
	State: { MapCache: MapCandidate?, NextScan: number },
	Workspace: MapWorld,
	Clock: () -> number,
}
type RoundPlayer = { Name: string }
type RoleInfo = { Dead: unknown, Role: unknown }
type RoleRound = {
	Info: (unknown) -> RoleInfo?,
	Tool: (unknown, string) -> unknown,
}
type AliveRound = { Info: (unknown) -> RoleInfo? }
type HealthHumanoid = { Health: number }
type Tool = {
	IsA: (self: Tool, className: string) -> boolean,
	HasTag: (self: Tool, tag: string) -> boolean,
}
type ToolContainer = { GetChildren: (self: ToolContainer) -> { Tool } }
type ToolPlayer = {
	Character: ToolContainer?,
	FindFirstChildOfClass: (self: ToolPlayer, className: string) -> ToolContainer?,
}
type CoinCandidate = {
	Parent: unknown,
	IsA: (self: CoinCandidate, className: string) -> boolean?,
	FindFirstChild: (self: CoinCandidate, name: string) -> unknown,
}
type Humanoid = { Health: number }
type FullBagFarm = {
	Status: string,
	BagHandled: boolean,
	HideHere: () -> (),
	Surface: () -> (),
}
type SurfaceMover = { Owner: string?, Release: (string, Frame?) -> () }
type SurfaceFarm = { SafeSpot: () -> Frame? }
type SafeFarm = { Last: { Parent: unknown, Position: Vector }?, LastPos: Vector? }
type HideMover = { Owner: string?, Target: Frame?, Current: () -> Frame, Hold: (string, Frame) -> () }
type HideFarm = { BagHandled: boolean, Deep: (Vector) -> Frame }
type RunningFarm = { Status: string, Enabled: () -> boolean, Surface: () -> (), Step: () -> () }
export type FarmGeometry = {
	ReadOption: (string, number) -> number,
	NewVector: (number, number, number) -> Vector,
	NewFrame: (VectorFields) -> Frame,
}
export type SafeSpotDependencies = {
	Farm: SafeFarm,
	GroundAt: (Vector) -> Frame?,
	SpawnPoint: () -> Frame?,
	Fallback: () -> Frame?,
}
export type HideDependencies = {
	Mover: HideMover,
	Farm: HideFarm,
	CharacterParts: () -> Part?,
	NewVector: (number, number, number) -> Vector,
	NewFrame: (VectorFields) -> Frame,
}
export type FarmLoopDependencies = {
	IsRunning: () -> boolean,
	Farm: RunningFarm,
	Log: (string) -> (),
	Mover: { Owner: string? },
	Wait: (number?) -> (),
}
type CoinContainer = { GetChildren: (self: CoinContainer) -> { Coin } }
type FarmMap = { FindFirstChild: (self: FarmMap, name: string) -> CoinContainer? }
type CoinRound = { Map: () -> FarmMap? }
type SpawnPart = { Position: Vector }
type SpawnFolder = { FindFirstChildWhichIsA: (self: SpawnFolder, className: string, recursive: boolean) -> SpawnPart? }
type SpawnMap = { FindFirstChild: (self: SpawnMap, name: string) -> SpawnFolder? }
export type SpawnDependencies = {
	Round: { Map: () -> SpawnMap? },
	NewFrame: (VectorFields) -> Frame?,
	Offset: Vector,
}
export type LobbySpawnDependencies = {
	Workspace: { FindFirstChild: (self: unknown, name: string) -> SpawnMap? },
	NewFrame: (VectorFields) -> Frame?,
	Offset: Vector,
}
export type GroundDependencies = {
	GroundPosition: (Vector) -> Vector?,
	NewFrame: (VectorFields) -> Frame?,
	Offset: Vector,
}
type GroundRayMap = {
	FindFirstChild: (self: GroundRayMap, name: string) -> unknown,
	CoinContainer: unknown,
}
type GroundRayWorld = {
	Raycast: (self: GroundRayWorld, origin: VectorFields, direction: Vector, parameters: RaycastParameters) -> { Position: Vector }?,
}
export type GroundRayDependencies = {
	Player: { Character: unknown },
	Round: { Map: () -> GroundRayMap? },
	Parameters: RaycastParameters,
	Workspace: GroundRayWorld,
	OriginOffset: Vector,
	Direction: Vector,
}
type ExposedCoin = { Position: Vector, Parent: unknown }
type PlayerWithCharacter = { Character: unknown }
type PlayerService = { GetPlayers: (self: PlayerService) -> { PlayerWithCharacter } }
type RaycastParameters = { FilterDescendantsInstances: { unknown } }
type RaycastWorld = {
	Raycast: (self: RaycastWorld, origin: Vector, direction: Vector, parameters: RaycastParameters) -> unknown,
}
export type ExposureDependencies = {
	Cache: { [ExposedCoin]: boolean },
	Players: PlayerService,
	Parameters: RaycastParameters,
	Farm: { Hidden: (Vector) -> Frame },
	Workspace: RaycastWorld,
	RayDirection: Vector,
}
type MoveFrame = {
	Position: Vector,
	Lerp: (self: MoveFrame, goal: MoveFrame, alpha: number) -> MoveFrame,
}
type MoveRoot = { CFrame: MoveFrame }
type MovementState = {
	Owner: string?,
	Conn: unknown,
	Target: unknown,
	Current: () -> MoveFrame?,
	Hold: (string, MoveFrame) -> boolean,
}
type CollisionPart = {
	Parent: unknown,
	CanCollide: boolean,
	IsA: (self: CollisionPart, className: string) -> boolean,
}
type HeldRoot = {
	CFrame: unknown,
	AssemblyLinearVelocity: unknown,
	AssemblyAngularVelocity: unknown,
}
type HeldCharacter = {
	FindFirstChild: (self: HeldCharacter, name: string) -> HeldRoot?,
	GetDescendants: (self: HeldCharacter) -> { CollisionPart },
}
type HeldPlayer = { Character: HeldCharacter? }
type HeldMover = {
	Conn: unknown,
	Char: HeldCharacter?,
	Saved: { [CollisionPart]: boolean }?,
	Owner: string?,
	Target: unknown,
	Stop: () -> (),
}
type HoldSignal = { Connect: (self: HoldSignal, callback: () -> ()) -> unknown }
type HoldConnection = { Disconnect: (self: HoldConnection) -> () }
export type HoldDependencies = {
	Player: HeldPlayer,
	Mover: HeldMover,
	Heartbeat: HoldSignal,
	OnFrame: () -> (),
}
export type FrameDependencies = {
	Player: HeldPlayer,
	Mover: HeldMover,
	TypeOf: (unknown) -> string,
	ZeroVelocity: unknown,
}
export type StopDependencies = {
	Player: HeldPlayer,
	Mover: HeldMover,
	ZeroVelocity: unknown,
}
export type CurrentDependencies = {
	Mover: { Target: unknown },
	CharacterParts: () -> MoveRoot?,
	TypeOf: (unknown) -> string,
}
export type Mover = {
	Conn: unknown,
	Char: HeldCharacter?,
	Saved: { [CollisionPart]: boolean }?,
	Owner: string?,
	Target: unknown,
	Stop: (unknown?) -> (),
	Hold: (string, unknown) -> boolean,
	Current: () -> MoveFrame?,
	Release: (string, unknown?) -> (),
	Glide: (string, MoveFrame, number, (() -> boolean)?) -> boolean,
}
export type MoverDependencies = {
	Player: HeldPlayer,
	Heartbeat: Heartbeat & HoldSignal,
	CharacterParts: () -> MoveRoot?,
	Maximum: (number, number) -> number,
	Clock: () -> number,
	IsAlive: () -> boolean,
	Minimum: (number, number) -> number,
	TypeOf: (unknown) -> string,
	ZeroVelocity: unknown,
}
export type MovementDependencies = {
	Mover: MovementState,
	CharacterParts: () -> MoveRoot?,
	Maximum: (number, number) -> number,
	Clock: () -> number,
	IsAlive: () -> boolean,
	Minimum: (number, number) -> number,
	Heartbeat: Heartbeat,
}
type CoinFarm = {
	Done: { [Coin]: boolean },
	Fails: { [Coin]: number },
	Avoid: { [Coin]: number },
	Threat: () -> Coin?,
	BagFull: (Coin) -> boolean,
	Exposed: (Coin) -> boolean,
}
export type CoinSelectionDependencies = {
	Round: CoinRound,
	Farm: CoinFarm,
	ReadNumber: (string, number) -> number,
	ReadBoolean: (string, boolean) -> boolean,
	Clock: () -> number,
	IsCoin: (Coin) -> boolean,
}
type FarmMover = {
	Owner: string?,
	Target: Frame?,
	Current: () -> Frame,
	Hold: (string, Frame) -> (),
	Glide: (string, Frame, number, () -> boolean) -> boolean,
}
type ActiveFarm = {
	Status: string,
	Last: Coin?,
	LastPos: Vector?,
	LastCollect: number,
	Count: number,
	Done: { [Coin]: boolean },
	Fails: { [Coin]: number },
	Avoid: { [Coin]: number },
	Enabled: () -> boolean,
	AllFull: () -> boolean,
	OnBagFull: () -> (),
	Deep: (Vector) -> Frame,
	Pick: (VectorFields) -> Coin?,
	Hidden: (Vector) -> Frame,
	Threat: () -> Coin?,
	TouchCF: (Coin) -> Frame,
}
type FarmRound = {
	InRound: () -> boolean,
	Info: (Player) -> unknown,
}
export type FarmStepDependencies = {
	Round: FarmRound,
	Farm: ActiveFarm,
	Player: Player,
	Mover: FarmMover,
	CharacterParts: () -> Part?,
	SpawnPoint: () -> Part?,
	NewVector: (number, number, number) -> Vector,
	NewFrame: (number, number, number) -> Frame,
	ReadOption: (string, number) -> number,
	IsAlive: () -> boolean,
	IsCoin: (Coin) -> boolean,
	Minimum: (number, number) -> number,
	Maximum: (number, number) -> number,
	Clock: () -> number,
	BaseDelay: number,
	Jitter: () -> number,
	Touch: ((Part, Coin, number) -> ())?,
	Heartbeat: Heartbeat,
	Wait: (number) -> (),
}
type ApplicationRound = {
	Bags: { [string]: Bag },
	InRound: () -> boolean,
	Info: (Player) -> unknown,
	Map: () -> FarmMap?,
	MyRole: () -> string,
	Murderer: () -> unknown,
}
export type FarmController = {
	Done: { [Coin]: boolean },
	Fails: { [Coin]: number },
	Avoid: { [Coin]: number },
	BagHandled: boolean,
	Last: Coin?,
	LastPos: Vector?,
	LastCollect: number,
	Count: number,
	Status: string,
	Enabled: () -> boolean,
	BagOf: (Coin) -> Bag?,
	BagFull: (Coin) -> boolean,
	AllFull: () -> boolean,
	BagText: () -> string,
	Hidden: (Vector) -> Frame,
	Deep: (Vector) -> Frame,
	TouchCF: (Coin) -> Frame,
	Threat: () -> Coin?,
	Exposed: (Coin) -> boolean,
	Pick: (Vector) -> Coin?,
	SafeSpot: () -> Frame?,
	Surface: () -> (),
	HideHere: () -> (),
	OnBagFull: () -> (),
	Step: () -> (),
	Reset: () -> (),
}
export type FarmDependencies = {
	Round: ApplicationRound,
	Player: Player,
	Mover: Mover,
	QuestWants: (string) -> boolean,
	CharacterParts: () -> (Part?, Humanoid?),
	PlayerCharacterParts: (unknown) -> (unknown, unknown),
	GroundAt: (Vector) -> Frame?,
	SpawnPoint: () -> Frame?,
	Fallback: () -> Frame?,
	NewVector: (number, number, number) -> Vector,
	NewFrameAt: (VectorFields) -> Frame,
	NewFrame: (number, number, number) -> Frame,
	ReadNumber: (string, number) -> number,
	ReadBoolean: (string, boolean) -> boolean,
	ReadString: (string, string) -> string,
	IsAlive: () -> boolean,
	IsCoin: (Coin) -> boolean,
	Minimum: (number, number) -> number,
	Maximum: (number, number) -> number,
	Clock: () -> number,
	BaseDelay: number,
	Jitter: () -> number,
	Touch: ((Part, Coin, number) -> ())?,
	Heartbeat: Heartbeat,
	Wait: (number) -> (),
	Players: PlayerService,
	Parameters: RaycastParameters,
	Workspace: RaycastWorld,
	RayDirection: Vector,
}

local Farm = {}
local Appearance = {}
local Movement = {}
local Options = {}
local Lifecycle = {}
local Characters = {}
local Network = {}
local Round = {}
local Inventory = {}
local Quest = {}
local Event = {}
local Popups = {}
local Spectate = {}
local Server = {}
local Webhook = {}
local Esp = {}
local Hooks = {}
local Interface = { loadLibrary = loadInterfaceLibrary }
local Combat = {}
local Config = {}
local Application = {}
local Settings = {}
local Mobile = {}

function Application.createEnvironment(host: any, uiSource: string?): (any, any)
	local executor: any = if type(host.getgenv) == "function" then (host.getgenv :: any)() else host
	local hostGame, hostCompile = host.game, host.loadstring
	local hostHttp = hostGame:GetService("HttpService")
	local environment: any, serviceCache: any, denied: any = {}, {}, {}

	local function lookup(name: string): any
		local value = host[name]
		if value ~= nil then return value end
		return executor[name]
	end

	for name in string.gmatch([[
		assert error pcall xpcall pairs ipairs next select tonumber tostring type typeof
		rawget rawset rawequal rawlen setmetatable getmetatable unpack print warn
		buffer bit32 string table math coroutine vector os utf8 task wait spawn delay tick time
		Enum Instance Color3 Vector2 Vector3 Vector2int16 Vector3int16 CFrame UDim UDim2 Rect
		Ray Region3 Region3int16 BrickColor TweenInfo Font NumberRange NumberSequence
		NumberSequenceKeypoint ColorSequence ColorSequenceKeypoint PhysicalProperties
		RaycastParams OverlapParams Axes Faces DateTime Random PathWaypoint Content
		Drawing gethui protectgui firetouchinterest fireclickdetector fireproximityprompt
		sethiddenproperty gethiddenproperty setclipboard toclipboard setfpscap getfpscap
		isnetworkowner getconnections firesignal getgc getrawmetatable setrawmetatable setreadonly
		isreadonly checkcaller getnamecallmethod newcclosure iscclosure islclosure hookfunction hookmetamethod
		restorefunction mouse1press mouse1release mouse1click mouse2press mouse2release
		mouse2click mousemoverel mousemoveabs keypress keyrelease setthreadidentity
		set_thread_identity setidentity getthreadidentity identifyexecutor
		readfile writefile appendfile isfile isfolder makefolder listfiles delfile delfolder
		getcustomasset getsynasset UserSettings settings version
	]], "%S+") do
		environment[name] = lookup(name)
	end

	local hostDebug = lookup("debug")
	if hostDebug then environment.debug = { info = hostDebug.info, traceback = hostDebug.traceback } end

	environment._G, environment.shared = environment, {}
	environment.getgenv = function() return environment end
	environment.getfenv = function() return environment end
	environment.getrenv = function() return environment end
	environment.setfenv = function(callback: any) return host.setfenv(callback, environment) end

	local function unavailable(route: any): any
		local path = string.match(tostring(route), "^[^?]+") or tostring(route)
		if not denied[path] then
			denied[path] = true
			host.warn("[Apex offline] Local resource unavailable: " .. path)
		end
		return { Success = false, StatusCode = 503, StatusMessage = "Unavailable offline", Body = "", Headers = {} }
	end

	local function localRequest(options: any): any
		assert(type(options) == "table" and type(options.Url) == "string", "Request requires a URL")
		if options.Url == UI_LIBRARY_URL and (options.Method == nil or options.Method == "GET") then
			if uiSource == nil then
				uiSource = hostGame:HttpGet(UI_LIBRARY_URL)
			end

			return { Success = true, StatusCode = 200, StatusMessage = "UI library", Body = uiSource, Headers = {} }
		end
		return unavailable(options.Url)
	end

	local function localGet(_: any, url: string): string
		local response = localRequest({ Url = url, Method = "GET" })
		if not response.Success then error("Resource is not embedded: " .. tostring(url), 0) end
		return response.Body
	end

	local function disabledSocket()
		error("WebSocket is disabled in the local build", 0)
	end

	local function disabledQueue()
		host.warn("[Apex offline] Teleport queue disabled; add your own local launcher explicitly.")
	end

	environment.request, environment.http_request = localRequest, localRequest
	environment.http = { request = localRequest }
	environment.WebSocket, environment.websocket = { connect = disabledSocket }, { connect = disabledSocket }
	environment.queue_on_teleport, environment.queueonteleport = disabledQueue, disabledQueue
	-- This scoped build never enqueues a loader, so its queue is already empty.
	environment.clearteleportqueue = function() end
	environment.clear_teleport_queue = environment.clearteleportqueue
	environment.syn = {
		request = localRequest, protect_gui = environment.protectgui,
		getcustomasset = environment.getcustomasset, queue_on_teleport = disabledQueue,
		clear_teleport_queue = environment.clearteleportqueue,
		websocket = { connect = disabledSocket },
	}

	local httpProxy = setmetatable({}, {
		__index = function(_, name: string): any
			if name == "GetAsync" then return localGet end
			if name == "RequestAsync" then return function(_, options) return localRequest(options) end end
			if name == "PostAsync" then
				return function(_, url)
					unavailable(url)
					error("POST is unavailable offline: " .. tostring(url), 0)
				end
			end
			if name == "JSONEncode" or name == "JSONDecode" or name == "GenerateGUID" or name == "UrlEncode" then
				return function(_, ...) return hostHttp[name](hostHttp, ...) end
			end
			error("HttpService member is unavailable offline: " .. tostring(name), 0)
		end,
	})

	local function service(_: any, name: string): any
		if name == "HttpService" then return httpProxy end
		if name == "HttpRbxApiService" then error("HTTP API is unavailable offline", 0) end
		if not serviceCache[name] then serviceCache[name] = hostGame:GetService(name) end
		return serviceCache[name]
	end

	environment.game = setmetatable({}, {
		__index = function(_, name: string): any
			if name == "GetService" or name == "FindService" or name == "service" then return service end
			if name == "HttpGet" or name == "HttpGetAsync" then return localGet end
			if name == "HttpService" then return httpProxy end
			if name == "HttpPost" or name == "HttpPostAsync" then
				return function(_, url)
					unavailable(url)
					error("POST is unavailable offline: " .. tostring(url), 0)
				end
			end
			local value = hostGame[name]
			if type(value) == "function" then return function(_, ...) return (value :: any)(hostGame, ...) end end
			return value
		end,
	})
	environment.workspace = hostGame:GetService("Workspace")
	local hostClone = lookup("cloneref")
	environment.cloneref = function(value: any)
		if value == environment.game or value == httpProxy then return value end
		if hostClone then return (hostClone :: any)(value) end
		return value
	end

	environment.require = function(module: any)
		assert(host.typeof(module) == "Instance" and module:IsA("ModuleScript"), "Numeric and external require are disabled")
		return host.require(module)
	end

	environment.loadstring = function(source: any, name: any)
		assert(type(source) == "string", "Local compiler requires source text")
		local chunk, failure = hostCompile(source, name)
		if not chunk then return nil, failure end
		return host.setfenv(chunk, environment)
	end
	environment.load = environment.loadstring

	return environment, { denied = denied, executorGlobals = environment }
end

export type RoundDependencies = {
	Players: any,
	Player: any,
	Workspace: any,
	Clock: () -> number,
	GetPlayerDataState: () -> any,
}

function Round.create(dependencies: RoundDependencies): any
	local round: any = {
		Bags = {},
		CollectedThisRound = 0,
		Mode = "Classic",
		NextScan = 0,
		Watchers = {},
	}

	function round.Data()
		local data = Round.data(dependencies.GetPlayerDataState())
		if next(data) == nil and type(round.RemoteData) == "table" then return round.RemoteData end
		return data
	end
	function round.Info(player: any) return Round.info(round, player) end
	function round.Tool(player: any, tag: string) return Round.tool(Inventory.findTool, player, tag) end
	function round.IsAlive(player: any) return Round.isAlive(round, Characters.parts :: any, player) end
	function round.Role(player: any) return Round.role(round, player) end
	function round.FindRole(role: string) return Round.findRole(dependencies.Players, round, role) end
	function round.Murderer() return Round.murderer(round) end
	function round.Sheriff() return Round.sheriff(dependencies.Players, round) end
	function round.Map() return Round.map({ State = round, Workspace = dependencies.Workspace, Clock = dependencies.Clock }) end
	function round.MyRole() return Round.myRole(round, dependencies.Player) end
	function round.InRound() return Round.inRound(round, dependencies.Player) end
	function round.GunDrop() return Round.gunDrop(round, dependencies.Workspace) end

	return round
end

function Options.read(options: { [string]: Option? }, name: string, default: unknown): unknown
	local option = options[name]

	if option ~= nil and option.Value ~= nil then
		return option.Value
	end

	return default
end

function Options.readNumber(readOption: (string, number?) -> unknown, name: string, default: number?): number?
	return tonumber(readOption(name, default) :: string) or default
end

function Settings.setFps(setFpsCap: any, value: any)
	if not setFpsCap or value == "Off" then return end
	local cap = if value == "Unlimited" then 0 else tonumber(value) or 60
	pcall(setFpsCap, cap)
end

function Settings.set3D(runService: any, enabled: any)
	pcall(function() runService:Set3dRenderingEnabled(enabled) end)
end

function Settings.reduceObject(settings: any, effectTypes: any, object: any)
	if not effectTypes[object.ClassName] or settings.Saved[object] ~= nil then return end
	settings.Saved[object] = object.Enabled
	object.Enabled = false
end

export type LowGraphicsDependencies = {
	Settings: any,
	Lighting: any,
	Workspace: any,
	Visuals: any,
	Reduce: (any) -> (),
	Throttle: () -> (),
	GetSettings: () -> any,
	LowestQuality: () -> any,
}

function Settings.lowGraphics(dependencies: LowGraphicsDependencies, enabled: any)
	local settings, lighting = dependencies.Settings, dependencies.Lighting
	if settings.Low == enabled then return end
	settings.Low = enabled

	if enabled then
		settings.Lighting = { GlobalShadows = lighting.GlobalShadows }
		lighting.GlobalShadows = false
		local snapshot = settings.Lighting
		pcall(function()
			snapshot.Quality = dependencies.GetSettings().Rendering.QualityLevel
			dependencies.GetSettings().Rendering.QualityLevel = dependencies.LowestQuality()
		end)
		for _, object: any in ipairs(dependencies.Workspace:GetDescendants() :: any) do
			pcall(dependencies.Reduce, object)
			dependencies.Throttle()
		end
		settings.Conn = dependencies.Workspace.DescendantAdded:Connect(function(object)
			if settings.Low then pcall(dependencies.Reduce, object) end
		end)
		return
	end

	if settings.Conn then
		settings.Conn:Disconnect()
		settings.Conn = nil
	end
	for object: any, value in pairs(settings.Saved) do
		pcall(function() object.Enabled = value end)
	end
	table.clear(settings.Saved)
	if settings.Lighting then
		if not dependencies.Visuals.Saved then lighting.GlobalShadows = settings.Lighting.GlobalShadows end
		if settings.Lighting.Quality then
			pcall(function() dependencies.GetSettings().Rendering.QualityLevel = settings.Lighting.Quality end)
		end
	end
	settings.Lighting = nil
end

export type SettingsDependencies = {
	Lighting: any,
	Workspace: any,
	Visuals: any,
	RunService: any,
	SetFpsCap: any,
	Throttle: () -> (),
	GetSettings: () -> any,
	LowestQuality: () -> any,
}

function Settings.create(dependencies: SettingsDependencies): any
	local settings: any = {
		FpsChoices = { "Off", "15", "30", "60", "90", "120", "144", "240", "Unlimited" },
		Saved = {},
		Low = false,
	}
	local effectTypes = { Trail = true, Beam = true, ParticleEmitter = true, Smoke = true, Sparkles = true, Fire = true }

	function settings.LowGraphics(enabled: any)
		Settings.lowGraphics({
			Settings = settings,
			Lighting = dependencies.Lighting,
			Workspace = dependencies.Workspace,
			Visuals = dependencies.Visuals,
			Reduce = function(object) Settings.reduceObject(settings, effectTypes, object) end,
			Throttle = dependencies.Throttle,
			GetSettings = dependencies.GetSettings,
			LowestQuality = dependencies.LowestQuality,
		}, enabled)
	end

	function settings.SetFps(value: any) Settings.setFps(dependencies.SetFpsCap, value) end
	function settings.Set3D(enabled: any) Settings.set3D(dependencies.RunService, enabled) end
	return settings
end

function Popups.find(root: any, signal: any): (any, any)
	if not root then return nil end
	local container = root:FindFirstChild("Container")
	local button = container and container:FindFirstChild("Claim")
	if root.Visible and button then return button, signal end
	return nil
end

function Popups.open(player: any, find: (any, any) -> (any, any)): (any, any)
	local gui = player:FindFirstChildOfClass("PlayerGui")
	if not gui then return nil end
	local crossPlatform = gui:FindFirstChild("CrossPlatform")
	local newItem = crossPlatform and crossPlatform:FindFirstChild("NewItem")
	local medium = newItem and newItem:FindFirstChild("Medium")
	local button, signal = find(medium, "Activated")
	if button then return button, signal end
	local mainGui = gui:FindFirstChild("MainGUI")
	local gameGui = mainGui and mainGui:FindFirstChild("Game")
	local mainItem = gameGui and gameGui:FindFirstChild("NewItem")
	return find(mainItem, "MouseButton1Click")
end

function Popups.press(button: any, signalName: any, getConnections: any, fireSignal: any): boolean
	local signal = button[signalName]
	local fired = false
	if getConnections then
		for _, connection: any in ipairs((getConnections :: any)(signal) :: any) do
			if connection.Fire then
				local success = pcall(function() (connection.Fire :: any)(connection) end)
				if success then fired = true end
			end
		end
	end
	if not fired and fireSignal then fired = pcall(fireSignal, signal) end
	return fired
end

function Popups.claimAll(popups: any): number
	local claimed = 0
	for _ = 1, 25 do
		local button, signal = popups.Open()
		if not button or not popups.Press(button, signal) then break end
		claimed += 1
	end
	popups.Claimed += claimed
	return claimed
end

function Popups.step(readOption: (string, any) -> any, popups: any)
	if readOption("AutoClaimPopups", false) then popups.Open() end
end

function Popups.create(player: any, getConnections: any, fireSignal: any): any
	local popups: any = { Claimed = 0 }
	function popups.Open() return Popups.open(player, Popups.find) end
	function popups.Press(button: any, signal: any) return Popups.press(button, signal, getConnections, fireSignal) end
	function popups.ClaimAll() return Popups.claimAll(popups) end
	return popups
end

function Spectate.set(state: any, workspace: any, parts: (any) -> (any, any, any), localParts: () -> (any, any), player: any): boolean
	local camera = workspace.CurrentCamera
	local _, _, humanoid = parts(player)
	if player and humanoid then
		state.Target = player
		camera.CameraSubject = humanoid
		return true
	end
	state.Target = nil
	local _, ownHumanoid = localParts()
	if ownHumanoid then camera.CameraSubject = ownHumanoid end
	return false
end

function Spectate.create(workspace: any, parts: (any) -> (any, any, any), localParts: () -> (any, any)): any
	local spectate: any = {}
	function spectate.Set(player: any) return Spectate.set(spectate, workspace, parts, localParts, player) end
	return spectate
end

function Esp.color(options: any, palette: any, typeOf: (any) -> string, defaultColor: any, role: any): any
	local option = options["Color" .. role]
	if option and typeOf(option.Value) == "Color3" then return option.Value end
	return palette[role] or defaultColor
end

function Esp.destroyEntry(entry: any)
	pcall(function() entry.Highlight:Destroy() end)
	pcall(function() entry.Billboard:Destroy() end)
	if entry.Line then pcall(function() entry.Line:Remove() end) end
end

function Esp.hide(entry: any)
	if entry.Highlight then entry.Highlight.Enabled = false end
	entry.Billboard.Enabled = false
	entry.Visible = false
	if entry.Line then entry.Line.Visible = false end
end

function Esp.hideAll(esp: any, hide: (any) -> ())
	for _, entry: any in pairs(esp.Entries) do
		if entry.Visible then hide(entry) end
	end
	if esp.GunEntry and esp.GunEntry.Visible then hide(esp.GunEntry) end
	if esp.CoinEntries then
		for _, entry in pairs(esp.CoinEntries) do if entry.Visible then hide(entry) end end
	end
	if esp.TrapEntries then
		for _, entry in pairs(esp.TrapEntries) do if entry.Visible then hide(entry) end end
	end
end

function Esp.updateEntry(readNumber: (string, number) -> any, readOption: (string, any) -> any, entry: any, character: any, head: any, color: any, text: any)
	local transparency = readNumber("EspFill", 6) / 10
	local highlight = entry.Highlight
	if entry.Char and entry.Char == character then
		if highlight and highlight.Parent ~= character then pcall(function() highlight.Parent = character end) end
		if head and entry.Billboard.Parent ~= head then pcall(function() entry.Billboard.Parent = head end) end
	end
	if highlight then
		highlight.Adornee = character
		highlight.FillColor = color
		highlight.OutlineColor = color
		highlight.FillTransparency = transparency
		highlight.Enabled = (not entry.NoHighlight) and readOption("EspHighlight", true) == true
	end
	entry.Billboard.Adornee = head
	entry.Label.Text = text
	entry.Label.TextColor3 = color
	local billboard = entry.Billboard
	billboard.Enabled = readOption("EspNames", true)
	entry.Color = color
	entry.Target = head
	entry.Visible = true
end

export type EspEntryDependencies = {
	NewInstance: (string) -> any,
	NewDrawing: any,
	HasDrawing: any,
	DepthMode: () -> any,
	BillboardSize: any,
	Offset: any,
	LabelSize: any,
	Font: () -> any,
	White: any,
}

function Esp.createFolder(newInstance: (string) -> any, coreGui: any): any
	local folder = newInstance("Folder")
	folder.Name = "ApexMM2Visuals"
	local parent = coreGui
	if type(gethui) == "function" then
		local okHui, hui = pcall(gethui)
		if okHui and hui then parent = hui end
	end
	local attached = pcall(function() folder.Parent = parent end)
	if not attached or folder.Parent == nil then
		local localPlayer = game:GetService("Players").LocalPlayer
		local gui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
		pcall(function() folder.Parent = gui or coreGui end)
	end
	return folder
end

function Esp.hasDrawing(drawing: any): boolean
	return type(drawing) == "table" and type(drawing.new) == "function"
end

function Esp.palette(newColor: (number, number, number) -> any): any
	return {
		Murderer = newColor(1, 0.23529411852359772, 0.23529411852359772),
		Sheriff = newColor(0.23529411852359772, 0.5490196347236633, 1),
		Hero = newColor(1, 0.8039215803146362, 0.23529411852359772),
		Innocent = newColor(0.3137255012989044, 0.9019607901573181, 0.47058823704719543),
		Zombie = newColor(0.5882353186607361, 0.23529411852359772, 0.7843137383460999),
		Survivor = newColor(0.3137255012989044, 0.9019607901573181, 0.47058823704719543),
		Coin = newColor(1, 0.85, 0.2),
		Trap = newColor(1, 0.4, 0.1),
	}
end

function Esp.createEntry(dependencies: EspEntryDependencies, folder: any, name: any, light: boolean?): any
	local highlight
	if not light then
		highlight = dependencies.NewInstance("Highlight")
		highlight.Name = name
		highlight.DepthMode = dependencies.DepthMode()
		highlight.Enabled = false
		highlight.Parent = folder
	end

	local billboard = dependencies.NewInstance("BillboardGui")
	billboard.Name = name
	billboard.AlwaysOnTop = true
	billboard.Size = dependencies.BillboardSize
	billboard.StudsOffset = dependencies.Offset
	billboard.LightInfluence = 0
	billboard.Enabled = false
	billboard.Parent = folder

	local label = dependencies.NewInstance("TextLabel")
	label.BackgroundTransparency = 1
	label.Size = dependencies.LabelSize
	label.Font = dependencies.Font()
	label.TextSize = 13
	label.TextStrokeTransparency = 0.4
	label.TextColor3 = dependencies.White
	label.Parent = billboard

	local line
	if not light and dependencies.HasDrawing then
		local ok, drawing = pcall(dependencies.NewDrawing, "Line")
		if ok then
			line = drawing
			line.Visible = false
			line.Thickness = 1.5
			line.Transparency = 1
		end
	end
	return { Highlight = highlight, Billboard = billboard, Label = label, Line = line, NoHighlight = light == true }
end

function Esp.remove(esp: any, destroyEntry: (any) -> (), player: any)
	local entry = esp.Entries[player]
	if not entry then return end
	destroyEntry(entry)
	esp.Entries[player] = nil
end

function Esp.destroy(esp: any, destroyEntry: (any) -> (), folder: any)
	for _, entry in pairs(esp.Entries) do destroyEntry(entry) end
	table.clear(esp.Entries)
	if esp.GunEntry then
		destroyEntry(esp.GunEntry)
		esp.GunEntry = nil
	end
	if esp.CoinEntries then
		for _, entry in pairs(esp.CoinEntries) do destroyEntry(entry) end
		table.clear(esp.CoinEntries)
	end
	if esp.TrapEntries then
		for _, entry in pairs(esp.TrapEntries) do destroyEntry(entry) end
		table.clear(esp.TrapEntries)
	end
	pcall(function() folder:Destroy() end)
end

function Esp.updateTracer(entry: any, camera: any, origin: any, enabled: any, newVector2: (number, number) -> any, white: any, thickness: number?)
	if not entry.Line then return end
	if not enabled or not entry.Visible or not entry.Target or not entry.Target.Parent then
		entry.Line.Visible = false
		return
	end
	local point, visible = camera:WorldToViewportPoint(entry.Target.Position)
	if not visible then
		entry.Line.Visible = false
		return
	end
	entry.Line.From = origin
	entry.Line.To = newVector2(point.X, point.Y)
	entry.Line.Color = entry.Color or white
	entry.Line.Thickness = thickness or 1.5
	entry.Line.Visible = true
end

function Esp.tracers(state: any, readOption: (string, any) -> any, workspace: any, newVector2: (number, number) -> any, update: (any, any, any, any) -> ())
	local enabled = readOption("EspOn", false) and readOption("EspTracers", false)
	if not enabled and not state.TracersActive then return end
	state.TracersActive = enabled
	local camera = workspace.CurrentCamera
	local viewport = camera.ViewportSize
	local origin = newVector2(viewport.X / 2, viewport.Y - 4)
	local thickM = readOption("MurdererTracerStrong", true) and 3.8 or 1.5
	for _, entry in pairs(state.Entries) do
		local th = if entry.IsMurderer then thickM else 1.5
		update(entry, camera, origin, enabled, th)
	end
end

export type EspUpdateDependencies = {
	ReadOption: (string, any) -> any,
	HideAll: () -> (),
	Select: (any) -> any,
	LocalParts: () -> (any, ...any),
	Players: any,
	Player: any,
	Esp: any,
	Round: any,
	CharacterParts: (any) -> (any, any, ...any),
	CreateEntry: (any) -> any,
	Floor: (number) -> number,
	UpdateEntry: (any, any, any, any, any) -> (),
	Hide: (any) -> (),
	DestroyEntry: (any) -> (),
	TypeOf: (any) -> string,
	ObjectPosition: (any) -> any,
}


function Esp.updateWorldObjects(esp, dependencies)
	local readOption = dependencies.ReadOption
	if not readOption or not readOption("EspOn", false) then
		return
	end
	if not dependencies.Round or not dependencies.Round.Map then
		return
	end
	local map = dependencies.Round.Map()
	if not map then
		return
	end
	if not dependencies.CreateEntry or not dependencies.UpdateEntry then
		return
	end

	local coinColor = Color3.fromRGB(255, 220, 50)
	local trapColor = Color3.fromRGB(255, 100, 40)
	pcall(function()
		if esp.Color then
			coinColor = esp.Color("Coin") or coinColor
			trapColor = esp.Color("Trap") or trapColor
		end
	end)

	-- coins: label only, no Highlight (Roblox renders max 31 Highlights, coins would starve the players)
	if readOption("EspCoins", false) then
		esp.CoinEntries = esp.CoinEntries or {}
		local container = map:FindFirstChild("CoinContainer")
		local seen = {}
		if container then
			for _, coin in ipairs(container:GetChildren()) do
				local part = coin
				if not coin:IsA("BasePart") then
					part = coin:FindFirstChildWhichIsA("BasePart", true)
				end
				if part then
					seen[coin] = true
					local entry = esp.CoinEntries[coin]
					if not entry then
						entry = dependencies.CreateEntry("Coin", true)
						entry.NoHighlight = true
						esp.CoinEntries[coin] = entry
					end
					pcall(function()
						dependencies.UpdateEntry(entry, coin, part, coinColor, "Coin")
					end)
				end
			end
		end
		for coin, entry in pairs(esp.CoinEntries) do
			if not seen[coin] then
				Esp.destroyEntry(entry)
				esp.CoinEntries[coin] = nil
			end
		end
	elseif esp.CoinEntries and next(esp.CoinEntries) ~= nil then
		for coin, entry in pairs(esp.CoinEntries) do
			Esp.destroyEntry(entry)
			esp.CoinEntries[coin] = nil
		end
	end

	if readOption("EspTraps", false) then
		esp.TrapEntries = esp.TrapEntries or {}
		local now = os.clock()
		-- GetDescendants on the whole map is heavy: rescan once per second, not every tick
		if esp.TrapMap ~= map or now >= (esp.NextTrapScan or 0) then
			esp.TrapMap = map
			esp.NextTrapScan = now + 3
			local found = {}
			for _, desc in ipairs(map:GetDescendants()) do
				local lowered = string.lower(tostring(desc.Name))
				if string.find(lowered, "trap", 1, true) or string.find(lowered, "bear", 1, true) then
					if desc:IsA("BasePart") or desc:IsA("Model") then
						local part = desc
						if not desc:IsA("BasePart") then
							part = desc:FindFirstChildWhichIsA("BasePart", true)
						end
						if part then found[desc] = part end
					end
				end
			end
			esp.TrapFound = found
		end
		local seen = esp.TrapFound or {}
		for desc, part in pairs(seen) do
			if desc.Parent then
				local entry = esp.TrapEntries[desc]
				if not entry then
					entry = dependencies.CreateEntry("Trap", true)
					entry.NoHighlight = true
					esp.TrapEntries[desc] = entry
				end
				pcall(function()
					dependencies.UpdateEntry(entry, desc, part, trapColor, "Trap")
				end)
			end
		end
		for obj, entry in pairs(esp.TrapEntries) do
			if not seen[obj] or not obj.Parent then
				Esp.destroyEntry(entry)
				esp.TrapEntries[obj] = nil
			end
		end
	elseif esp.TrapEntries and next(esp.TrapEntries) ~= nil then
		for obj, entry in pairs(esp.TrapEntries) do
			Esp.destroyEntry(entry)
			esp.TrapEntries[obj] = nil
		end
	end
end


function Esp.guessRole(player: any, character: any): string
	local backpack = player:FindFirstChildOfClass("Backpack")
	if Inventory.findTool(character, "Weapon_Knife") or Inventory.findTool(backpack, "Weapon_Knife") then return "Murderer" end
	if Inventory.findTool(character, "Weapon_Gun") or Inventory.findTool(backpack, "Weapon_Gun") then return "Sheriff" end
	return "Innocent"
end

function Esp.update(dependencies: EspUpdateDependencies)
	local readOption, esp, round = dependencies.ReadOption, dependencies.Esp, dependencies.Round
	if not readOption("EspOn", false) then
		dependencies.HideAll()
		return
	end
	local roles = dependencies.Select(readOption("EspRoles", {}))
	if next(roles) == nil then
		-- filter value came back empty / in an unknown shape: that used to hide every player
		roles = { Murderer = true, Sheriff = true, Hero = true, Innocent = true }
	end
	local shown = 0
	local knownRoles = { Murderer = true, Sheriff = true, Hero = true, Innocent = true }
	local localRoot = dependencies.LocalParts()
	for _, player: any in ipairs(dependencies.Players:GetPlayers() :: any) do
		if player == dependencies.Player then continue end
		local entry = esp.Entries[player]
		local role = round.Role(player)
		local character, root, humanoid = dependencies.CharacterParts(player)
		if entry and entry.Char and entry.Char ~= character then
			-- respawned: the old Highlight died with the old character
			dependencies.DestroyEntry(entry)
			esp.Entries[player] = nil
			entry = nil
		end
		if character and root and (not humanoid or humanoid.Health > 0) then
			-- PlayerData can still say Dead (lobby / stale after a round) while the body is alive
			if role == "Dead" then role = nil end
			local guessed = Esp.guessRole(player, character)
			if role == "Hero" then
				-- authoritative role, keep it
			elseif guessed == "Murderer" or guessed == "Sheriff" then
				role = guessed
			elseif not role then
				role = guessed
			end
		end
		local passes = role ~= nil and role ~= "Dead"
			and (roles[role] == true or (not knownRoles[role] and roles.Innocent == true))
		if passes and character and root then
			if not entry then
				local okCreate, created = pcall(dependencies.CreateEntry, player.Name)
				if not okCreate then
					if not esp.WarnedCreate then esp.WarnedCreate = true; warn("[Apex ESP] could not create entry: " .. tostring(created)) end
					continue
				end
				entry = created
				entry.Char = character
				esp.Entries[player] = entry
			end
			local distance = if localRoot then dependencies.Floor((root.Position - localRoot.Position).Magnitude) else 0
			entry.IsMurderer = (role == "Murderer")
			local text = player.DisplayName .. " | " .. role
			if readOption("EspDistance", true) then text ..= " | " .. tostring(distance) .. "m" end
			local head = character:FindFirstChild("Head") or root
			local okEntry, entryError = pcall(dependencies.UpdateEntry, entry, character, head, esp.Color(role), text)
			if okEntry then
				shown += 1
			elseif not esp.WarnedUpdate then
				esp.WarnedUpdate = true
				warn("[Apex ESP] update failed: " .. tostring(entryError))
			end
		else
			if entry then dependencies.Hide(entry) end
		end
	end
	for player: any, entry in pairs(esp.Entries) do
		-- Players is a cloneref: `Parent ~= Players` is always true, that destroyed every entry each tick
		if dependencies.TypeOf(player) == "Instance" and player.Parent == nil then
			dependencies.DestroyEntry(entry)
			esp.Entries[player] = nil
		end
	end

	if os.clock() - (esp.LastInfo or 0) > 8 then
		esp.LastInfo = os.clock()
		local parentName = "?"
		pcall(function() parentName = esp.Folder.Parent and esp.Folder.Parent:GetFullName() or "nil" end)
		print(string.format("[Apex ESP] on | players: %d | drawn: %d | folder: %s", #dependencies.Players:GetPlayers() - 1, shown, parentName))
	end

	if shown == 0 and #dependencies.Players:GetPlayers() > 1 and os.clock() - (esp.LastDiag or 0) > 6 then
		esp.LastDiag = os.clock()
		local rolesKnown, mapLoaded = 0, false
		pcall(function() for _ in pairs(round.Data()) do rolesKnown += 1 end end)
		pcall(function() mapLoaded = round.Map() ~= nil end)
		local report = string.format("ESP: nothing drawn | role entries: %d | map: %s", rolesKnown, tostring(mapLoaded))
		warn("[Apex] " .. report)
		if esp.Notify then pcall(esp.Notify, report) end
	end

	local gun = if readOption("EspGun", true) then round.GunDrop() else nil
	if gun then
		esp.GunEntry = esp.GunEntry or dependencies.CreateEntry("GunDrop")
		local distance = if localRoot and dependencies.ObjectPosition(gun) then dependencies.Floor((dependencies.ObjectPosition(gun) - localRoot.Position).Magnitude) else 0
		local entry = esp.GunEntry
		local part = if gun:IsA("BasePart") then gun else gun:FindFirstChildWhichIsA("BasePart", true)
		dependencies.UpdateEntry(entry, gun, part, esp.Color("Hero"), "Dropped Gun | " .. tostring(distance) .. "m")
	elseif esp.GunEntry then
		dependencies.Hide(esp.GunEntry)
	end

	pcall(function()
		Esp.updateWorldObjects(esp, dependencies)
	end)
end

export type EspDependencies = {
	Folder: any,
	Entry: EspEntryDependencies,
	Options: any,
	Palette: any,
	White: any,
	TypeOf: (any) -> string,
	ReadOption: (string, any) -> any,
	ReadNumber: (string, number) -> any,
	Select: (any) -> any,
	LocalParts: () -> (any, ...any),
	Players: any,
	Player: any,
	Round: any,
	CharacterParts: (any) -> (any, any, ...any),
	Floor: (number) -> number,
	ObjectPosition: (any) -> any,
	Workspace: any,
	NewVector2: (number, number) -> any,
}

function Esp.create(dependencies: EspDependencies): any
	local esp: any = { Folder = dependencies.Folder, HasDrawing = dependencies.Entry.HasDrawing, Entries = {}, CoinEntries = {}, TrapEntries = {} }
	local tracerState: any = { Entries = esp.Entries, TracersActive = false }
	local function createEntry(name: any, light: any) return Esp.createEntry(dependencies.Entry, esp.Folder, name, light) end
	local function updateEntry(entry: any, character: any, head: any, color: any, text: any)
		Esp.updateEntry(dependencies.ReadNumber, dependencies.ReadOption, entry, character, head, color, text)
	end
	function esp.Color(role: any) return Esp.color(dependencies.Options, dependencies.Palette, dependencies.TypeOf, dependencies.White, role) end
	function esp.Remove(player: any) Esp.remove(esp, Esp.destroyEntry, player) end
	function esp.Destroy() Esp.destroy(esp, Esp.destroyEntry, esp.Folder) end
	function esp.Tracers()
		Esp.tracers(tracerState, dependencies.ReadOption, dependencies.Workspace, dependencies.NewVector2, function(entry, camera, origin, enabled, thickness)
			Esp.updateTracer(entry, camera, origin, enabled, dependencies.NewVector2, dependencies.White, thickness)
		end)
	end
	function esp.Update()
		Esp.update({
			ReadOption = dependencies.ReadOption,
			HideAll = function() Esp.hideAll(esp, Esp.hide) end,
			Select = dependencies.Select,
			LocalParts = dependencies.LocalParts,
			Players = dependencies.Players,
			Player = dependencies.Player,
			Esp = esp,
			Round = dependencies.Round,
			CharacterParts = dependencies.CharacterParts,
			CreateEntry = createEntry,
			Floor = dependencies.Floor,
			UpdateEntry = updateEntry,
			Hide = Esp.hide,
			DestroyEntry = Esp.destroyEntry,
			TypeOf = dependencies.TypeOf,
			ObjectPosition = dependencies.ObjectPosition,
		})
	end
	return esp
end

function Hooks.point(player: any, readOption: (string, boolean) -> any, parts: (any) -> (any, any, ...any), round: any, combat: any, ping: () -> number): any
	local character = player.Character
	if not character then return nil end
	local tool = character:FindFirstChildOfClass("Tool")
	if not tool then return nil end

	if tool:HasTag("Weapon_Gun") and readOption("GunSilentAim", false) then
		local _, root = parts(round.Murderer())
		if not root then return nil end
		local aim = combat.Aim(root)
		return aim
	end
	if tool:HasTag("Weapon_Knife") and readOption("KnifeSilentAim", false) then
		local target = if readOption("KnifeAimSheriff", true) then round.Sheriff() else nil
		if not target then
			local targets = combat.Targets()
			target = if targets[1] then targets[1].Player else nil
		end
		local _, root = parts(target)
		if not root then return nil end
		local handle = tool:FindFirstChild("Handle")
		local travel = if handle then (root.Position - handle.Position).Magnitude / 96 else 0
		return root.Position + root.AssemblyLinearVelocity * (travel + ping())
	end
	return nil
end

function Hooks.installMethod(cache: any, service: any, hooks: any, name: string, convert: (any) -> ...any)
	local original = cache[name] or service[name]
	if type(original) ~= "function" then return end
	cache[name] = original
	hooks.Orig[name] = original
	service[name] = function(...: any): (...any)
		local point = hooks.Point
		local ok, target = pcall(point)
		if ok and target then return convert(target) end
		return (original :: any)(...)
	end
end

function Hooks.install(service: any, hooks: any, installMethod: (string, (any) -> ...any) -> (), newFrame: (any) -> ...any)
	if not service then return end
	if next(hooks.Orig) then return end
	installMethod("GetMouseTargetCFrame", function(point) return newFrame(point) end)
	installMethod("GetTargetPosition", function(point) return newFrame(point) end)
end

function Hooks.remove(hooks: any, service: any)
	for name, original in pairs(hooks.Orig) do
		if service then service[name] = original end
	end
	table.clear(hooks.Orig)
end

export type HooksDependencies = {
	Service: any,
	Cache: any?,
	Player: any,
	ReadOption: (string, boolean) -> any,
	CharacterParts: (any) -> (any, any, ...any),
	Round: any,
	Combat: any,
	Ping: () -> number,
	NewFrame: (any) -> ...any,
}

function Hooks.cache(environment: any): any
	local cache = environment.ApexMM2WeaponOriginals or {}
	environment.ApexMM2WeaponOriginals = cache
	return cache
end

function Hooks.create(dependencies: HooksDependencies): any
	local hooks: any = { Orig = {} }
	local cache = dependencies.Cache or {}
	function hooks.Point()
		return Hooks.point(dependencies.Player, dependencies.ReadOption, dependencies.CharacterParts, dependencies.Round, dependencies.Combat, dependencies.Ping)
	end
	function hooks.Install()
		Hooks.install(dependencies.Service, hooks, function(name, convert)
			Hooks.installMethod(cache, dependencies.Service, hooks, name, convert)
		end, dependencies.NewFrame)
	end
	function hooks.Remove() Hooks.remove(hooks, dependencies.Service) end
	return hooks
end

function Server.list(gameObject: any, http: any, order: any): (any, string?)
	local sortOrder = if order == "Fewest" then "Asc" else "Desc"
	local url = "https://games.roblox.com/v1/games/" .. gameObject.PlaceId .. "/servers/Public?sortOrder=" .. sortOrder .. "&limit=100&excludeFullGames=true"
	local fetched, body = pcall(function() return gameObject:HttpGet(url) end)
	if not fetched then return nil, "Could not get the server list" end
	local decoded, data = pcall(function() return http:JSONDecode(body) end)
	if not decoded or type(data) ~= "table" or type(data.data) ~= "table" then return nil, "Bad server list" end
	local servers = {}
	for _, server: any in ipairs(data.data :: any) do
		if server.id ~= gameObject.JobId and type(server.playing) == "number" and type(server.maxPlayers) == "number" and server.playing < server.maxPlayers and (order ~= "Fewest" or server.playing > 1) then
			table.insert(servers, server)
		end
	end
	table.sort(servers, function(a: any, b: any)
		return if order == "Fewest" then a.playing < b.playing else a.playing > b.playing
	end)
	return servers
end

function Server.hop(server: any, minimum: (number, number) -> number, random: (number, number) -> number, teleport: any, gameObject: any, player: any, order: any): (boolean, any)
	local servers, failure = server.List(order)
	if not servers then return false, failure end
	if #servers == 0 then return false, "No other server found" end
	local selected = servers[random(1, minimum(5, #servers))]
	local action = teleport.TeleportToPlaceInstance
	local ok, result = pcall(action, teleport, gameObject.PlaceId, selected.id, player)
	if not ok then return false, result end
	return true, string.format("%d/%d players", selected.playing, selected.maxPlayers)
end

function Server.rejoin(players: any, teleport: any, gameObject: any, player: any): (boolean, ...any)
	local count = #players:GetPlayers()
	if count <= 1 then
		local action = teleport.Teleport
		return pcall(action, teleport, gameObject.PlaceId, player)
	end
	local action = teleport.TeleportToPlaceInstance
	return pcall(action, teleport, gameObject.PlaceId, gameObject.JobId, player)
end

function Server.populate(server: any, window: any, minimum: (number, number) -> number, teleport: any, gameObject: any, player: any)
	local servers = server.List("Most")
	if not servers then return end
	window:ClearServers()
	local image = string.format("rbxthumb://type=GameIcon&id=%d&w=150&h=150", gameObject.GameId)
	for index = 1, minimum(#servers, 20) do
		local item = servers[index]
		window:AddServer({
			Title = string.format("%d/%d players", item.playing, item.maxPlayers),
			Description = "Ping " .. tostring(item.ping or "?") .. " ms",
			Image = image,
			Callback = function()
				pcall(function() teleport:TeleportToPlaceInstance(gameObject.PlaceId, item.id, player) end)
			end,
		})
	end
end

export type ServerDependencies = {
	Game: any,
	Http: any,
	Players: any,
	Teleport: any,
	Player: any,
	Minimum: (number, number) -> number,
	Random: (number, number) -> number,
}

function Server.create(dependencies: ServerDependencies): any
	local server: any = {}
	function server.List(order: any) return Server.list(dependencies.Game, dependencies.Http, order) end
	function server.Hop(order: any) return Server.hop(server, dependencies.Minimum, dependencies.Random, dependencies.Teleport, dependencies.Game, dependencies.Player, order) end
	function server.Rejoin() return Server.rejoin(dependencies.Players, dependencies.Teleport, dependencies.Game, dependencies.Player) end
	return server
end

function Webhook.url(readOption: (string, any) -> any, allowedHosts: { [string]: boolean }): string?
	local value = readOption("_WebhookURL", "")
	if type(value) ~= "string" then return nil end
	local url = string.match(value, "^%s*(.-)%s*$") :: string
	local host = string.match(url, "^https://([^/]+)/api/webhooks/%d+/[%w_%-]+$")
	if not host or not allowedHosts[host] then return nil end
	return url
end

function Webhook.wants(readOption: (string, any) -> any, selectOptions: (any) -> any, event: any): boolean
	local selected = selectOptions(readOption("WebhookEvents", {}))
	return selected[event] == true
end

function Webhook.embed(readOption: (string, any) -> any, player: any, dateTime: any, title: any, description: any, color: any, fields: any): any
	local timestamp = dateTime.now():ToIsoDate()
	local name = if readOption("WebhookHideName", false) then "Hidden" else player.Name
	return {
		title = title,
		description = description,
		color = color or 4891615,
		fields = fields or {},
		timestamp = timestamp,
		footer = { text = "Apex Hub | Murder Mystery 2 | " .. name },
	}
end

function Webhook.decorate(readOption: (string, any) -> any, player: any, webhook: any, embed: any): any
	if not readOption("WebhookHideName", false) then
		embed.author = { name = player.Name, icon_url = webhook.GetAvatar() }
	end
	return embed
end

function Webhook.getAvatar(webhook: any, request: any, player: any, http: any): any
	if webhook.Avatar ~= nil then return webhook.Avatar or nil end
	webhook.Avatar = false
	if not request then return nil end
	local url = string.format("https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=150x150&format=Png", player.UserId)
	local ok, response = pcall(request, { Url = url, Method = "GET" })
	if ok and response and response.StatusCode == 200 then
		local decoded, result = pcall(function() return http:JSONDecode(response.Body or "") end)
		if decoded and result and result.data and result.data[1] and result.data[1].imageUrl then
			webhook.Avatar = result.data[1].imageUrl
		end
	end
	return webhook.Avatar or nil
end

function Webhook.send(readOption: (string, any) -> any, wants: (any) -> any, webhook: any, event: any, payload: any)
	if not readOption("WebhookEnabled", false) or not wants(event) or not webhook.Url() then return end
	if #webhook.Queue >= 20 then table.remove(webhook.Queue, 1) end
	table.insert(webhook.Queue, payload)
end

function Webhook.post(webhook: any, request: any, http: any, payload: any): (boolean, ...string?)
	local url = webhook.Url()
	if not url then return false, "Invalid webhook URL" end
	if not request then return false, "Your executor has no request function" end
	local body = http:JSONEncode(payload)
	local ok, response = pcall(request, { Url = url, Method = "POST", Body = body, Headers = { ["Content-Type"] = "application/json" } })
	if not ok or not response then return false, "Request failed" end
	if response.StatusCode == 200 or response.StatusCode == 204 then return true end
	return false, "HTTP " .. tostring(response.StatusCode)
end

function Webhook.step(webhook: any, clock: () -> number, makeEmbed: (any) -> any, readOption: (string, any) -> any, log: (string) -> ())
	if #webhook.Queue == 0 or clock() - webhook.LastSent < 2.5 then return end
	local embeds = {}
	while #webhook.Queue > 0 and #embeds < 5 do
		table.insert(embeds, makeEmbed(table.remove(webhook.Queue, 1)))
	end
	local ping = string.match(tostring(readOption("_WebhookPing", "")), "%d+")
	local content = if ping then "<@" .. ping .. ">" else nil
	webhook.LastSent = clock()
	local ok, failure = webhook.Post({ username = "Apex Hub", content = content, embeds = embeds })
	if not ok then log("Webhook: " .. tostring(failure)) end
end

function Webhook.summary(webhook: any, fields: () -> any, decorate: (any) -> any, forced: any): (...any)
	local makeEmbed = webhook.Embed
	local embed = makeEmbed("Session summary", nil, 4891615, fields())
	if forced then
		local post = webhook.Post
		return post({ username = "Apex Hub", embeds = { decorate(embed) } })
	end
	webhook.Send("Session Summary", embed)
end

function Webhook.duration(seconds: number, maximum: (number, number) -> number, floor: (number) -> number): string
	local value = maximum(0, floor(seconds))
	if value >= 3600 then return string.format("%dh %02dm", value // 3600, value % 3600 // 60) end
	return string.format("%dm %02ds", value // 60, value % 60)
end

function Webhook.candy(event: any): any
	local main = event.Main()
	if not main then return nil end
	return event.Currency(main)
end

function Webhook.summaryFields(formatNumber: (any) -> any, stats: any, candy: () -> any, maximum: (number, number) -> number, duration: (number) -> any, now: () -> number): { any }
	local fields = {
		{ name = "Coins This Session", value = formatNumber(stats.Coins), inline = true },
		{ name = "Rounds", value = formatNumber(stats.Rounds), inline = true },
		{ name = "Kills", value = formatNumber(stats.Kills), inline = true },
	}
	local current = candy()
	if current then
		local text = formatNumber(current)
		if stats.CandyStart then
			text ..= " (+" .. formatNumber(maximum(0, current - stats.CandyStart)) .. ")"
		end
		table.insert(fields, { name = "Candy", value = text, inline = true })
	end
	table.insert(fields, { name = "Running For", value = duration(now() - stats.StartedAt), inline = true })
	return fields
end

function Webhook.summaryStep(timer: any, readOption: (string, any) -> any, clock: () -> number, summary: (boolean) -> ...any)
	local option = readOption("WebhookSummaryEvery", "30 min")
	local interval = if option == "15 min" then 900 else if option == "60 min" then 3600 else 1800
	if clock() - timer.LastSummary >= interval then
		timer.LastSummary = clock()
		summary(false)
	end
end

function Webhook.statsStep(candy: () -> any, stats: any, event: any, webhook: any, fields: () -> any)
	local current = candy()
	if current and not stats.CandyStart then stats.CandyStart = current end
	local main = event.Main()
	local profile = if main then event.Profile(main) else nil
	local tier = if profile then tonumber(profile.CurrentTier) else nil
	if not tier then return end
	if stats.LastTier and tier > stats.LastTier then
		local send = webhook.Send
		local embed = webhook.Embed
		local title = "Battle pass tier " .. tostring(tier)
		local description = "Reached tier " .. tostring(tier) .. " of " .. tostring(main.EventStartInfo.BattlePass.TotalTiers)
		send("Battle Pass Tier", embed(title, description, 10181046, fields()))
	end
	stats.LastTier = tier
end

export type WebhookDependencies = {
	ReadOption: (string, any) -> any,
	Player: any,
	DateTime: any,
	Http: any,
	Request: any,
	Clock: () -> number,
	Log: (string) -> (),
}

function Webhook.create(dependencies: WebhookDependencies): (any, () -> ())
	local webhook: any = { Queue = {}, LastSent = 0 }
	local hosts = { ["discord.com"] = true, ["discordapp.com"] = true, ["canary.discord.com"] = true, ["ptb.discord.com"] = true }
	function webhook.Url() return Webhook.url(dependencies.ReadOption, hosts) end
	function webhook.GetAvatar() return Webhook.getAvatar(webhook, dependencies.Request, dependencies.Player, dependencies.Http) end
	function webhook.Embed(title: any, description: any, color: any, fields: any)
		return Webhook.embed(dependencies.ReadOption, dependencies.Player, dependencies.DateTime, title, description, color, fields)
	end
	function webhook.Send(event: any, payload: any)
		Webhook.send(dependencies.ReadOption, function(name) return Webhook.wants(dependencies.ReadOption, Config.selection, name) end, webhook, event, payload)
	end
	function webhook.Post(payload: any) return Webhook.post(webhook, dependencies.Request, dependencies.Http, payload) end
	local function step()
		Webhook.step(webhook, dependencies.Clock, function(embed) return Webhook.decorate(dependencies.ReadOption, dependencies.Player, webhook, embed) end, dependencies.ReadOption, dependencies.Log)
	end
	return webhook, step
end

export type CombatStepDependencies = {
	Combat: any,
	Round: any,
	Player: any,
	Quest: any,
	ReadOption: (string, any) -> any,
	Ready: (string, any) -> any,
	ReadNumber: (string, number) -> any,
	CharacterParts: (any) -> (any, any, ...any),
	ObjectPosition: (any) -> any,
}


function Combat.flingRun(combat, player, localRoot, power)
	local runService = game:GetService("RunService")
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local targetHumanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not root or not targetHumanoid then return false, "Target is not alive" end

	local myCharacter = localRoot.Parent
	local localHumanoid = myCharacter and myCharacter:FindFirstChildOfClass("Humanoid")
	local camera = workspace.CurrentCamera
	local oldCFrame = localRoot.CFrame
	local oldDestroyHeight = workspace.FallenPartsDestroyHeight
	if oldDestroyHeight ~= oldDestroyHeight then oldDestroyHeight = -500 end -- NaN left by a dead run
	local targetHead = character:FindFirstChild("Head") or root
	local scale = power / 180
	local startPos = root.Position

	combat.Flinging = true
	if combat.Mover then
		combat.Mover.Flinging = true
		-- farm / other holders rewrite the CFrame every Heartbeat and would kill the fling
		if combat.Mover.Conn then pcall(combat.Mover.Stop) end
	end
	pcall(function() workspace.FallenPartsDestroyHeight = 0 / 0 end) -- being thrown out of the map must not kill us
	if camera then pcall(function() camera.CameraSubject = targetHead end) end
	if localHumanoid then
		pcall(function() localHumanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false) end)
	end

	local function targetUsable()
		return player.Parent ~= nil and root.Parent == character and targetHumanoid.Health > 0
	end
	local function mineUsable()
		return localRoot.Parent ~= nil and (not localHumanoid or localHumanoid.Health > 0)
	end
	-- the only thing that counts as success: the target really left (moved far / died / gone)
	local function launched()
		if player.Parent == nil or character.Parent == nil or root.Parent ~= character then return true end
		if targetHumanoid.Health <= 0 then return true end
		return (root.Position - startPos).Magnitude > 90
	end

	local function place(offset, angle)
		local target = CFrame.new(root.Position) * offset * angle
		if myCharacter then pcall(function() myCharacter:PivotTo(target) end) end
		localRoot.CFrame = target
		localRoot.AssemblyLinearVelocity = Vector3.new(9e7, 9e8, 9e7) * scale
		localRoot.AssemblyAngularVelocity = Vector3.new(9e8, 9e8, 9e8) * scale
	end

	local function goHome()
		local returned = os.clock()
		repeat
			if not localRoot.Parent then break end
			local home = oldCFrame * CFrame.new(0, 0.5, 0)
			if myCharacter then pcall(function() myCharacter:PivotTo(home) end) end
			localRoot.CFrame = home
			if localHumanoid then pcall(function() localHumanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end) end
			if myCharacter then
				for _, part in ipairs(myCharacter:GetChildren()) do
					if part:IsA("BasePart") then
						part.AssemblyLinearVelocity = Vector3.zero
						part.AssemblyAngularVelocity = Vector3.zero
					end
				end
			end
			runService.Heartbeat:Wait()
		until (localRoot.Position - oldCFrame.Position).Magnitude < 25 or os.clock() - returned > 3
	end

	-- one spin attempt: returns true when the target's velocity spiked (the hit landed)
	local function attempt()
		local neutralised = {}
		for _, child in ipairs(localRoot:GetChildren()) do
			if child:IsA("BodyVelocity") then
				neutralised[child] = { "MaxForce", child.MaxForce }
				child.MaxForce = Vector3.zero
			elseif child:IsA("BodyGyro") then
				neutralised[child] = { "MaxTorque", child.MaxTorque }
				child.MaxTorque = Vector3.zero
			end
		end
		local keep = Instance.new("BodyVelocity")
		keep.Name = "ApexFling"
		keep.Velocity = Vector3.new(9e8, 9e8, 9e8) * scale
		keep.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		keep.Parent = localRoot

		local spiked = false
		local started = os.clock()
		local maxTime = if power >= 250 then 3 else 2.2
		local angle = 0
		pcall(function()
			while targetUsable() and mineUsable() and os.clock() - started < maxTime do
				local speed = root.AssemblyLinearVelocity.Magnitude
				if speed > 350 then spiked = true break end
				local move = targetHumanoid.MoveDirection * speed / 1.25
				if speed < 50 then
					angle += 100
					local spin = CFrame.Angles(math.rad(angle), 0, 0)
					local offsets = {
						CFrame.new(0, 1.5, 0) + move,
						CFrame.new(0, -1.5, 0) + move,
						CFrame.new(2.25, 1.5, -2.25) + move,
						CFrame.new(-2.25, -1.5, 2.25) + move,
						CFrame.new(0, 1.5, 0) + targetHumanoid.MoveDirection,
						CFrame.new(0, -1.5, 0) + targetHumanoid.MoveDirection,
					}
					for _, offset in ipairs(offsets) do
						if not (targetUsable() and mineUsable()) then break end
						place(offset, spin)
						runService.Heartbeat:Wait()
					end
				else
					local walk = targetHumanoid.WalkSpeed
					local steps = {
						{ CFrame.new(0, 1.5, walk), CFrame.Angles(math.rad(90), 0, 0) },
						{ CFrame.new(0, -1.5, -walk), CFrame.Angles(0, 0, 0) },
						{ CFrame.new(0, 1.5, walk), CFrame.Angles(math.rad(90), 0, 0) },
						{ CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0) },
						{ CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0) },
						{ CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0) },
						{ CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0) },
					}
					for _, step in ipairs(steps) do
						if not (targetUsable() and mineUsable()) then break end
						place(step[1], step[2])
						runService.Heartbeat:Wait()
					end
				end
			end
		end)

		pcall(function() keep:Destroy() end)
		for object, data in pairs(neutralised) do
			if object.Parent then pcall(function() object[data[1]] = data[2] end) end
		end
		return spiked
	end

	local flung = false
	local tries = 0
	local okRun, runError = pcall(function()
		for index = 1, 4 do
			if not targetUsable() or not mineUsable() then break end
			tries = index
			startPos = root.Position
			local spiked = attempt()
			goHome()
			if spiked or not targetUsable() then
				-- give the replicated velocity time to turn into real displacement
				local waited = os.clock()
				while not launched() and os.clock() - waited < 0.8 do runService.Heartbeat:Wait() end
			end
			if launched() then flung = true break end
			runService.Heartbeat:Wait()
		end
	end)
	if not flung and launched() then flung = true end
	if not okRun then pcall(goHome) end

	pcall(function() workspace.FallenPartsDestroyHeight = oldDestroyHeight end)
	if localHumanoid then
		pcall(function() localHumanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end)
		if camera then pcall(function() camera.CameraSubject = localHumanoid end) end
	end
	combat.Flinging = false
	if combat.Mover then combat.Mover.Flinging = false end

	if flung then return true end
	if not okRun then return false, "Fling errored: " .. tostring(runError) end
	if not mineUsable() then return false, "You died while flinging" end
	return false, "Target didn't fly after " .. tostring(tries) .. " tries"
end

function Combat.flingTarget(combat, player, power)
	power = math.clamp(tonumber(power) or 180, 40, 600)
	if not player then
		return false, "No target"
	end
	local localPlayer = game:GetService("Players").LocalPlayer
	if player == localPlayer then
		return false, "Can't fling yourself"
	end
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local targetHumanoid = character and character:FindFirstChildOfClass("Humanoid")
	if not root or not targetHumanoid or targetHumanoid.Health <= 0 then
		return false, "Target is not alive"
	end

	local localRoot = nil
	if combat.LocalParts then
		localRoot = combat.LocalParts()
	end
	if not localRoot then
		localRoot = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
	end
	if not localRoot then
		return false, "No local character"
	end
	if type(combat.Run) ~= "function" then
		return false, "Combat runner missing"
	end
	if combat.Busy then
		return false, "Another action is running"
	end

	local landed, reason = false, "Fling errored"
	local ran = combat.Run(function()
		landed, reason = Combat.flingRun(combat, player, localRoot, power)
	end)
	-- never leave these stuck, a stuck flag is what made later presses do nothing
	combat.Flinging = false
	if combat.Mover then combat.Mover.Flinging = false end
	if not ran then return false, "Fling errored" end
	return landed, reason
end


function Combat.hitboxExpand(combat, size)
	size = tonumber(size) or 6
	if type(combat.Targets) ~= "function" then
		return
	end
	combat.HitboxSaved = combat.HitboxSaved or setmetatable({}, { __mode = "k" })
	combat.HitboxActive = true
	for _, target in ipairs(combat.Targets()) do
		local character = target.Player and target.Player.Character
		if character then
			local root = character:FindFirstChild("HumanoidRootPart")
			if root and root:IsA("BasePart") then
				pcall(function()
					if not combat.HitboxSaved[root] then
						combat.HitboxSaved[root] = {
							Size = root.Size, Transparency = root.Transparency, CanCollide = root.CanCollide,
						}
					end
					root.Size = Vector3.new(size, size, size)
					root.Transparency = 0.65
					root.CanCollide = false
				end)
			end
		end
	end
end

function Combat.hitboxRestore(combat)
	if not combat.HitboxSaved then
		combat.HitboxActive = false
		return
	end
	for root, original in pairs(combat.HitboxSaved) do
		if root.Parent then
			pcall(function()
				root.Size = original.Size
				root.Transparency = original.Transparency
				root.CanCollide = original.CanCollide
			end)
		end
	end
	table.clear(combat.HitboxSaved)
	combat.HitboxActive = false
end


function Combat.triggerbotStep(combat, round, readOption, ready)
	if not readOption("Triggerbot", false) then
		return
	end
	if not ready("triggerbot", 0.15) then
		return
	end
	if not round.Tool then
		return
	end
	local murderer = round.Murderer()
	if not murderer then
		return
	end
	if type(combat.CharacterParts) ~= "function" or type(combat.LocalParts) ~= "function" then
		return
	end
	local _, root = combat.CharacterParts(murderer)
	local localRoot = combat.LocalParts()
	if not root or not localRoot then
		return
	end
	if (root.Position - localRoot.Position).Magnitude > 95 then
		return
	end
	if combat.ShootAt then
		pcall(function()
			combat.ShootAt(murderer, false)
		end)
	end
end


function Combat.step(dependencies: CombatStepDependencies)
	local combat, round, quest = dependencies.Combat, dependencies.Round, dependencies.Quest
	local readOption, readNumber, ready = dependencies.ReadOption, dependencies.ReadNumber, dependencies.Ready
	if combat.Busy or not round.InRound() then return end

	-- auto fling: works whatever role we have, retries every 2s until the target is really gone
	for _, spec in ipairs({ { "AutoFlingSheriff", "Sheriff" }, { "AutoFlingMurderer", "Murderer" } }) do
		if readOption(spec[1], false) and ready("auto" .. spec[1], 2) then
			local target = if spec[2] == "Sheriff" then round.Sheriff() else round.Murderer()
			if target and target ~= dependencies.Player and combat.Fling then
				combat.Fling(target, readNumber("FlingPower", 180))
				return
			end
		end
	end

	if round.MyRole() == "Murderer" then
		if not round.Tool(dependencies.Player, "Weapon_Knife") then return end
		local throwing = quest.Wants("Throw")
		if (readOption("AutoKillAll", false) or throwing or quest.Wants("Kill")) and ready("autokill", readNumber("KillAllDelay", 3)) then
			if throwing then combat.ThrowAll() else combat.KillAll() end
			return
		end
		if readOption("AutoKillSheriff", false) then
			local sheriff = round.Sheriff()
			if sheriff and ready("autosheriff", 1.5) then
				combat.KillOne(sheriff)
				return
			end
		end
		if readOption("KillAura", false) then
			local range = readNumber("KillAuraRange", 12)
			for _, target: any in ipairs(combat.Targets() :: any) do
				if target.Dist <= range and ready("aura" .. target.Player.UserId, 0.5) then
					combat.StabAt(target.Player, false)
				end
			end
		end
		return
	end

	if round.Tool(dependencies.Player, "Weapon_Gun") then
		local wantsShoot = quest.Wants("Shoot") or quest.Wants("Zombies")
		if (readOption("AutoShoot", false) or wantsShoot) and ready("autoshoot", readNumber("ShootCooldown", 15) / 10) then
			combat.ShootMurderer(readOption("ShootTeleport", false) or wantsShoot)
		else
			-- was unreachable before: the branch returned above and the old call required a gun again
			Combat.triggerbotStep(combat, round, readOption, ready)
		end
		return
	end

	if (readOption("AutoGrabGun", false) or quest.Wants("Grab")) and round.GunDrop() and ready("grabgun", 2) then
		local drop = round.GunDrop()
		local murderer = round.Murderer()
		local _, murdererRoot = dependencies.CharacterParts(murderer)
		local dropPosition = dependencies.ObjectPosition(drop)
		if dropPosition and (not murdererRoot or (murdererRoot.Position - dropPosition).Magnitude >= readNumber("GrabSafeRadius", 15)) then
			combat.GrabGun()
			if readOption("AutoReturnGun", false) then
				combat.PendingReturn = true
			end
		end
	end

	-- Auto Return after gun
	if combat.PendingReturn and ready("autoreturn", 0.45) then
		combat.PendingReturn = false
		if combat.DoReturn then combat.DoReturn() end
	end
end

function Config.keybind(option: any, typeOf: (any) -> string, keyCodes: any): any
	if not option then return nil end

	local getBind = option.GetBind
	local binding

	if getBind then
		local ok, result = pcall(getBind, option)
		if ok then binding = result end
	end

	binding = binding or option.Value
	if typeOf(binding) == "EnumItem" then return binding end
	if type(binding) ~= "string" then return nil end

	local ok, key = pcall(function() return keyCodes[binding] end)
	return if ok then key else nil
end

function Config.selection(value: any): { [string]: boolean }
	local selected = {}
	if type(value) ~= "table" then return selected end

	for key, item in pairs(value) do
		if type(key) == "number" then
			selected[tostring(item)] = true
			continue
		end

		if item then selected[tostring(key)] = true end
	end

	return selected
end

function Config.selectionsEqual(first: any, second: any): boolean
	for key in pairs(first) do
		if not second[key] then return false end
	end

	for key in pairs(second) do
		if not first[key] then return false end
	end

	return true
end

function Config.validKeybind(value: any, keyCodes: any): boolean
	if type(value) ~= "string" then return false end
	if value == "MouseLeft" or value == "MouseRight" then return true end

	local ok = pcall(function() return keyCodes[value] end)
	return ok
end

local base64Alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

function Config.encode(data: string): string
	local result = {}

	for index = 1, #data, 3 do
		local first, second, third = string.byte(data, index, index + 2)
		local bits = bit32.bor(bit32.lshift(first, 16), bit32.lshift(second or 0, 8), third or 0)
		table.insert(result, string.sub(base64Alphabet, bit32.rshift(bits, 18) + 1, bit32.rshift(bits, 18) + 1))
		local middle = bit32.band(bit32.rshift(bits, 12), 63) + 1
		table.insert(result, string.sub(base64Alphabet, middle, middle))
		local last = bit32.band(bit32.rshift(bits, 6), 63) + 1
		table.insert(result, if second then string.sub(base64Alphabet, last, last) else "=")
		local final = bit32.band(bits, 63) + 1
		table.insert(result, if third then string.sub(base64Alphabet, final, final) else "=")
	end

	return table.concat(result)
end

function Config.decode(data: string): string
	local clean = data:gsub("[^A-Za-z0-9+/]", "")
	local result = {}
	local bits, count = 0, 0

	for index = 1, #clean do
		local character = string.sub(clean, index, index)
		local value = (string.find(base64Alphabet, character, 1, true) :: number) - 1
		bits = bit32.bor(bit32.lshift(bits, 6), value)
		count += 6

		if count >= 8 then
			count -= 8
			table.insert(result, string.char(bit32.band(bit32.rshift(bits, count), 255)))
		end
	end

	return table.concat(result)
end

function Config.export(paths: any, codec: any, http: any, config: any): string
	local prefix = paths.ExportPrefix
	local encode = codec.Encode
	local jsonEncode = http.JSONEncode
	local collect = config.Collect
	return prefix .. encode(jsonEncode(http, collect()))
end

function Config.import(paths: any, codec: any, http: any, config: any, code: any): (boolean, ...any)
	local text = tostring(code or "")
	if string.sub(text, 1, #paths.ExportPrefix) ~= paths.ExportPrefix then
		return false, "This is not an Apex Hub MM2 code"
	end

	local ok, decoded = pcall(codec.Decode, string.sub(text, #paths.ExportPrefix + 1))
	if not ok then return false, "The code is damaged" end

	local valid, data = pcall(http.JSONDecode, http, decoded)
	if not valid or type(data) ~= "table" then return false, "The code is damaged" end

	local applied, failed = config.Apply(data)
	return true, applied, failed
end

function Config.name(value: any): string?
	local name = tostring(value or "")
	name = string.gsub(name, "[^%w%s%-_]", "")
	name = string.gsub(name, "^%s+", "")
	name = string.gsub(name, "%s+$", "")
	if name == "" then return nil end

	return string.sub(name, 1, 32)
end

function Config.skippedSuffix(count: number): string
	if count > 0 then return ", " .. tostring(count) .. " skipped" end
	return ""
end

function Config.ensureFolder(isFolder: any, makeFolder: any, path: any)
	if not isFolder or not makeFolder then return end
	if not (isFolder :: any)(path) then pcall(makeFolder, path) end
end

function Config.writeJson(ensureFolder: (any) -> (), paths: any, http: any, writeFile: any, path: any, data: any): boolean
	if not writeFile then return false end

	ensureFolder(paths.Root)
	ensureFolder(paths.Game)
	local encoded, json = pcall(http.JSONEncode, http, data)
	if not encoded then return false end

	local ok = pcall(writeFile, path, json)
	return ok
end

function Config.readJson(http: any, isFile: any, readFile: any, path: any): any
	if not isFile or not readFile or not (isFile :: any)(path) then return nil end

	local ok, data = pcall(function()
		local decode = http.JSONDecode
		return decode(http, (readFile :: any)(path))
	end)
	if ok and type(data) == "table" then return data end
	return nil
end

function Config.restore(config: any, paths: any, readJson: (any) -> any, options: any, environment: any)
	local resume = environment.ApexHubResume == true
	environment.ApexHubResume = nil
	config.Loading = true

	local saved = readJson(paths.Autosave)
	if saved and saved.Autosave ~= false then config.Apply(saved, not resume) end

	local private = readJson(paths.Private)
	if private then
		for flag in pairs(config.Private) do
			local value, option = private[flag], options[flag]
			if type(value) == "string" and option then
				pcall(function() option:SetValue(value) end)
			end
		end
	end
	config.Loading = false
end

function Config.autosave(config: any, readOption: (string, boolean) -> any, http: any, writeJson: (any, any) -> any, paths: any, options: any)
	if config.Loading or not readOption("Autosave", true) then return end

	local data = config.Collect()
	local encoded, json = pcall(http.JSONEncode, http, data)

	if encoded and json ~= config.Last then
		config.Last = json
		writeJson(paths.Autosave, data)
	end

	local private = {}
	for flag in pairs(config.Private) do
		if options[flag] then private[flag] = options[flag].Value end
	end

	local privateEncoded, privateJson = pcall(http.JSONEncode, http, private)
	if privateEncoded and privateJson ~= config.LastPrivate then
		config.LastPrivate = privateJson
		writeJson(paths.Private, private)
	end
end

function Config.list(paths: any, listFiles: any, isFolder: any): { string }
	local names = {}
	if not listFiles or not isFolder or not (isFolder :: any)(paths.Configs) then return names end

	for _, path in ipairs((listFiles :: any)(paths.Configs)) do
		local name = string.match(tostring(path), "([^/\\]+)%.json$")
		if name then table.insert(names, name) end
	end

	table.sort(names)
	return names
end

function Config.throttle(state: { LastYield: number }, clock: () -> number, wait: () -> ())
	if clock() - state.LastYield > 0.02 then
		wait()
		state.LastYield = clock()
	end
end

export type ConfigOptionDependencies = {
	Clamp: (number, number, number) -> number,
	ValidKeybind: (any) -> boolean,
	Keybind: (any) -> any,
	Selection: (any) -> { [string]: boolean },
	SelectionsEqual: (any, any) -> boolean,
	FromHex: (string) -> any,
}

function Config.applyOption(dependencies: ConfigOptionDependencies, option: any, value: any): boolean
	local kind = option.Type

	if kind == "Toggle" then
		if type(value) ~= "boolean" then return false end
		if option.Value ~= value then pcall(option.SetValue, option, value) end
		return true
	end

	if kind == "Slider" then
		local number = tonumber(value)
		if number == nil then return false end

		number = dependencies.Clamp(number, option.Min or number, option.Max or number)
		if option.Value ~= number then pcall(option.SetValue, option, number) end
		return true
	end

	if kind == "Input" then
		if type(value) ~= "string" and type(value) ~= "number" then return false end

		local text = tostring(value)
		if option.Value ~= text then pcall(option.SetValue, option, text) end
		return true
	end

	if kind == "Keybind" then
		if not dependencies.ValidKeybind(value) then return false end

		local current = dependencies.Keybind(option)
		if current and current.Name == value then return true end

		pcall(option.SetValue, option, value, option.Mode)
		return true
	end

	if kind == "Dropdown" then
		if option.Multi then
			local selected = dependencies.Selection(value)
			local choices = {}

			for choice in pairs(selected) do
				if not table.find(option.Values or {}, choice) then
					selected[choice] = nil
					continue
				end

				table.insert(choices, choice)
			end

			local current = dependencies.Selection(option.Value)
			if not dependencies.SelectionsEqual(selected, current) then pcall(option.SetValue, option, choices) end
			return true
		end

		if type(value) ~= "string" or not table.find(option.Values or {}, value) then return false end
		if option.Value ~= value then pcall(option.SetValue, option, value) end
		return true
	end

	if kind == "Colorpicker" then
		if type(value) ~= "string" then return false end

		local ok, color = pcall(dependencies.FromHex, value)
		if not ok then return false end

		pcall(option.SetValueRGB, option, color)
		return true
	end

	return false
end

function Config.collect(options: any, keybind: (any) -> any, typeOf: (any) -> string): any
	local allowed = { Toggle = true, Slider = true, Input = true, Keybind = true, Dropdown = true, Colorpicker = true }
	local result = {}

	for flag, option in pairs(options) do
		if string.sub(tostring(flag), 1, 1) == "_" or not allowed[option.Type] then continue end

		if option.Type == "Colorpicker" then
			local color = option.Value
			if typeOf(color) == "Color3" then result[flag] = option.Value:ToHex() end
			continue
		end

		if option.Type == "Keybind" then
			local key = keybind(option)
			if key then result[flag] = key.Name end
			continue
		end

		result[flag] = option.Value
	end

	result._version = 1
	return result
end

function Config.apply(options: any, safeToggles: any, applyOption: (any, any) -> any, throttle: () -> (), data: any, safeMode: any): (number, number)
	if type(data) ~= "table" then return 0, 0 end

	local applied, failed = 0, 0

	for flag, value in pairs(data) do
		local option = options[flag]
		if flag == "_version" then continue end

		if not option or string.sub(tostring(flag), 1, 1) == "_" then
			failed += 1
			continue
		end

		if safeMode and option.Type == "Toggle" and not safeToggles[flag] then continue end

		local success = applyOption(option, value)
		if success then applied += 1 end
		if not success then failed += 1 end

		throttle()
	end

	return applied, failed
end

export type ConfigDependencies = {
	Options: any,
	Http: any,
	Paths: any,
	ReadOption: (string, boolean) -> any,
	TypeOf: (any) -> string,
	KeyCodes: any,
	FromHex: (string) -> any,
	Clamp: (number, number, number) -> number,
	Throttle: () -> (),
	IsFolder: any,
	MakeFolder: any,
	WriteFile: any,
	ListFiles: any,
}

function Config.paths(): any
	return {
		Root = "ApexHub",
		Game = "ApexHub/MM2",
		Configs = "ApexHub/MM2/configs",
		Autosave = "ApexHub/MM2/autosave.json",
		Private = "ApexHub/MM2/private.json",
		ExportPrefix = "APXMM1:",
	}
end

function Config.create(dependencies: ConfigDependencies): any
	local config: any = {
		Loading = false,
		Last = "",
		LastPrivate = "",
		Private = { _WebhookURL = true, _WebhookPing = true, _RejoinScript = true },
	}
	local safeToggles = {
		AnnounceGun = true, AnnounceRoles = true, AntiAFK = true, AutoClaimPopups = true, AutoRejoin = true,
		Autosave = true, AvoidMurderer = true, EspDistance = true, EspGun = true, EspHighlight = true,
		EspNames = true, EspOn = true, EspTracers = true, Fullbright = true, KnifeAimSheriff = true,
		LowGraphics = true, SheriffFirst = true, SkipUpperCoins = true, UIAcrylic = true,
		WebhookEnabled = true, WebhookHideName = true,
	}
	local codec = { Encode = Config.encode, Decode = Config.decode }
	local function keybind(option: any) return Config.keybind(option, dependencies.TypeOf, dependencies.KeyCodes) end
	local optionDependencies = {
		Clamp = dependencies.Clamp,
		ValidKeybind = function(value: any) return Config.validKeybind(value, dependencies.KeyCodes) end,
		Keybind = keybind, Selection = Config.selection, SelectionsEqual = Config.selectionsEqual,
		FromHex = dependencies.FromHex,
	}
	local function ensureFolder(path: any) Config.ensureFolder(dependencies.IsFolder, dependencies.MakeFolder, path) end
	local function writeJson(path: any, data: any)
		return Config.writeJson(ensureFolder, dependencies.Paths, dependencies.Http, dependencies.WriteFile, path, data)
	end

	function config.Collect() return Config.collect(dependencies.Options, keybind, dependencies.TypeOf) end
	function config.Apply(data: any, safeMode: any)
		return Config.apply(dependencies.Options, safeToggles, function(option: any, value: any)
			return Config.applyOption(optionDependencies :: any, option, value)
		end, dependencies.Throttle, data, safeMode)
	end
	function config.Autosave() Config.autosave(config, dependencies.ReadOption, dependencies.Http, writeJson, dependencies.Paths, dependencies.Options) end
	function config.List() return Config.list(dependencies.Paths, dependencies.ListFiles, dependencies.IsFolder) end
	function config.Export() return Config.export(dependencies.Paths, codec, dependencies.Http, config) end
	function config.Import(code: any) return Config.import(dependencies.Paths, codec, dependencies.Http, config, code) end

	return config
end

function Lifecycle.isRunning(state: { Running: boolean? }, getEnvironment: () -> { ApexHubSession: unknown }, session: unknown): boolean?
	return state.Running and getEnvironment().ApexHubSession == session
end

function Lifecycle.resetPrevious(environment: any)
	for _, name in { "ApexHub", "ApexHubMM2" } do
		local previous = environment[name]
		if type(previous) == "table" and previous.Unload then pcall(previous.Unload) end
		environment[name] = nil
	end
end

function Lifecycle.initializeSession(environment: any, http: any): (any, any)
	local state = { Running = true, Log = "Loading...", Connections = {} }
	environment.ApexHub = state
	local session = http:GenerateGUID(false)
	environment.ApexHubSession = session
	return state, session
end

function Lifecycle.startSession(environment: any, http: any): (any, any)
	Lifecycle.resetPrevious(environment)
	return Lifecycle.initializeSession(environment, http)
end

function Lifecycle.createStats(time: () -> number): any
	return { Coins = 0, Rounds = 0, Kills = 0, StartedAt = time() }
end

function Lifecycle.log(state: any, date: (string) -> string, message: any)
	state.Log = date("%H:%M:%S") .. "  " .. tostring(message)
end

function Lifecycle.finishSession(state: any, modules: any, date: (string) -> string)
	state.Modules = {
		Stats = modules.Stats, Combat = modules.Combat, Spectate = modules.Spectate,
		Opti = modules.Opti, ESP = modules.ESP, Round = modules.Round, Quest = modules.Quest,
		Server = modules.Server, Move = modules.Move, SilentAim = modules.SilentAim, Mover = modules.Mover,
		Event = modules.Event, Config = modules.Config, Farm = modules.Farm, Webhook = modules.Webhook,
		Popups = modules.Popups, World = modules.World,
	}
	state.Ready = true
	Lifecycle.log(state, date, "Hub loaded")
end

function Lifecycle.protect(log: (string) -> (), callback: (...any) -> ...any, ...: any): boolean
	local ok, raised = pcall(callback, ...)
	if not ok then log("Error: " .. tostring(raised)) end
	return ok
end

function Lifecycle.schedule(spawn: (...any) -> ...any, protect: (...any) -> ...any, callback: (...any) -> ...any, ...: any): (...any)
	return spawn(protect, callback, ...)
end

function Lifecycle.delay(delay: (...any) -> ...any, protect: (...any) -> ...any, seconds: any, callback: (...any) -> ...any, ...: any): (...any)
	return delay(seconds, protect, callback, ...)
end

function Lifecycle.callback(protect: (...any) -> ...any, callback: (...any) -> ...any): (...any) -> ()
	return function(...: any) protect(callback, ...) end
end

function Lifecycle.ready(timers: any, clock: () -> number, key: any, interval: any): boolean
	local now = clock()
	if now < (timers[key] or 0) then return false end
	timers[key] = now + interval
	return true
end

function Lifecycle.idled(readOption: (string, boolean) -> any, virtualUser: any, zero: any)
	if not readOption("AntiAFK", true) then return end
	pcall(function()
		virtualUser:CaptureController()
		virtualUser:ClickButton2(zero)
	end)
end

export type DisconnectDependencies = {
	Service: any,
	Ready: (string, number) -> any,
	Webhook: any,
	Fields: () -> any,
	State: any,
	ReadOption: (string, any) -> any,
	Delay: (number, () -> ()) -> (),
	Teleport: any,
	Game: any,
	Player: any,
	QueueTeleport: any,
}

function Lifecycle.disconnected(dependencies: DisconnectDependencies)
	local message = dependencies.Service:GetErrorMessage()
	if message == nil or message == "" then return end
	if dependencies.Ready("disconnectHook", 30) then
		local send = dependencies.Webhook.Send
		local embed = dependencies.Webhook.Embed
		send("Disconnected", embed("Disconnected", message, 15158332, dependencies.Fields()))
	end
	if dependencies.State.Rejoining or not dependencies.ReadOption("AutoRejoin", false) then return end
	dependencies.State.Rejoining = true
	local script = tostring(dependencies.ReadOption("_RejoinScript", ""))
	if string.match(script, "%S") and dependencies.QueueTeleport then
		pcall(dependencies.QueueTeleport, "getgenv().ApexHubResume = true\n" .. script)
	end
	dependencies.Delay(3, function()
		pcall(function()
			local teleport = dependencies.Teleport
			local action = teleport.Teleport
			action(teleport, dependencies.Game.PlaceId, dependencies.Player)
		end)
		dependencies.Delay(20, function() dependencies.State.Rejoining = false end)
	end)
end

function Lifecycle.loop(isRunning: () -> any, callback: () -> (), log: (string) -> (), name: any, wait: (any) -> (), delay: any)
	while isRunning() do
		local ok, raised = pcall(callback)
		if not ok then
			local suffix = if name then " in " .. name else ""
			log("Error" .. suffix .. ": " .. tostring(raised))
			Lifecycle.warned = Lifecycle.warned or {}
			local key = tostring(name)
			if not Lifecycle.warned[key] then
				Lifecycle.warned[key] = true
				warn("[Apex] loop error" .. suffix .. ": " .. tostring(raised))
			end
		end

		wait(delay)
	end
end

export type TaskDependencies = {
	Spawn: (...any) -> ...any,
	Protect: (...any) -> ...any,
	IsRunning: () -> any,
	Log: (string) -> (),
	Wait: (any) -> (),
	Farm: () -> (),
	InstallHooks: () -> (),
	Combat: () -> (),
	Esp: () -> (),
	Fullbright: () -> (),
	Movement: () -> (),
	Event: () -> (),
	Popups: () -> (),
	Quests: () -> (),
	Webhook: () -> (),
	PrepareSummary: () -> (),
	Summary: () -> (),
	Stats: () -> (),
	ConnectGameplay: () -> (),
	PrepareInterface: () -> (),
	FinishInterface: () -> (),
	PopulateServers: () -> (),
	Interface: () -> (),
	RestoreConfig: () -> (),
	Autosave: () -> (),
	State: any,
	Players: any,
	RunService: any,
	Input: any,
	Player: any,
	Workspace: any,
	GuiService: any,
	Library: any,
	RemoveEsp: (...any) -> (),
	HasDrawing: boolean,
	Tracers: (...any) -> (),
	NoclipFrame: (...any) -> (),
	JumpRequest: (...any) -> (),
	InputBegan: (...any) -> (),
	CharacterAdded: (...any) -> (),
	WatchMap: (any) -> (),
	ChildAdded: (...any) -> (),
	ChildRemoved: (...any) -> (),
	Disconnected: (...any) -> (),
	Idled: (...any) -> (),
	PlayerAdded: (...any) -> (),
	PlayerRemoving: (...any) -> (),
	Unload: (...any) -> (),
}

function Lifecycle.startRuntime(dependencies: TaskDependencies)
	local function start(name: string, callback: () -> (), delay: number)
		dependencies.Spawn(function()
			Lifecycle.loop(dependencies.IsRunning, callback, dependencies.Log, name, dependencies.Wait, delay)
		end)
	end
	local function connect(signal: any, callback: (...any) -> ())
		local connection = signal:Connect(Lifecycle.callback(dependencies.Protect, callback))
		table.insert(dependencies.State.Connections, connection)
	end

	dependencies.Spawn(dependencies.Farm)
	dependencies.InstallHooks()
	start("combat", dependencies.Combat, 0.12)
	connect(dependencies.Players.PlayerRemoving, dependencies.RemoveEsp)
	if dependencies.HasDrawing then connect(dependencies.RunService.RenderStepped, dependencies.Tracers) end
	start("esp", dependencies.Esp, 0.15)
	start("fullbright", dependencies.Fullbright, 0.5)
	connect(dependencies.RunService.Stepped, dependencies.NoclipFrame)
	start("movement", dependencies.Movement, 0.1)
	connect(dependencies.Input.JumpRequest, dependencies.JumpRequest)
	connect(dependencies.Input.InputBegan, dependencies.InputBegan)
	connect(dependencies.Player.CharacterAdded, dependencies.CharacterAdded)
	start("event", dependencies.Event, 2)
	start("popups", dependencies.Popups, 0.5)
	start("quests", dependencies.Quests, 3)
	start("webhook", dependencies.Webhook, 1)
	dependencies.PrepareSummary()
	start("summary", dependencies.Summary, 30)
	start("stats", dependencies.Stats, 5)
	dependencies.ConnectGameplay()
	for _, child: any in ipairs(dependencies.Workspace:GetChildren()) do
		if child:IsA("Model") then dependencies.WatchMap(child) end
	end
	connect(dependencies.Workspace.ChildAdded, dependencies.ChildAdded)
	connect(dependencies.Workspace.ChildRemoved, dependencies.ChildRemoved)
	connect(dependencies.GuiService.ErrorMessageChanged, dependencies.Disconnected)
	connect(dependencies.Player.Idled, dependencies.Idled)
	dependencies.PrepareInterface()
	Lifecycle.schedule(dependencies.Spawn, dependencies.Protect, dependencies.PopulateServers)
	connect(dependencies.Players.PlayerAdded, dependencies.PlayerAdded)
	connect(dependencies.Players.PlayerRemoving, dependencies.PlayerRemoving)
	dependencies.State.Unload = dependencies.Unload
	connect(dependencies.Library.OnUnload, dependencies.Unload)
	dependencies.FinishInterface()
	start("ui", dependencies.Interface, 0.5)
	dependencies.RestoreConfig()
	start("autosave", dependencies.Autosave, 5)
end

export type UnloadDependencies = {
	State: any,
	Mover: any,
	Farm: any,
	Movement: any,
	Hooks: any,
	Esp: any,
	Visuals: any,
	Settings: any,
	Spectate: any,
	LocalParts: () -> (any, any, ...any),
	Round: any,
	Library: any,
}

function Lifecycle.unload(dependencies: UnloadDependencies)
	local state = dependencies.State
	if not state.Running then return end

	state.Running = false
	if dependencies.Mover.Owner == "farm" then pcall(dependencies.Farm.Surface) end
	pcall(dependencies.Mover.Stop)
	pcall(dependencies.Movement.StopFly)
	pcall(dependencies.Movement.SetNoclip, false)
	pcall(dependencies.Hooks.Remove)
	pcall(dependencies.Esp.Destroy)
	pcall(dependencies.Visuals.Fullbright, false)
	pcall(dependencies.Settings.LowGraphics, false)
	pcall(dependencies.Settings.Set3D, true)
	pcall(dependencies.Spectate.Set, nil)

	pcall(function()
		local _, humanoid = dependencies.LocalParts()
		if not humanoid then return end
		if dependencies.Movement.SpeedSet then humanoid.WalkSpeed = 16 end
		if dependencies.Movement.JumpSet then humanoid.JumpPower = 50 end
	end)

	for _, connection in ipairs(state.Connections) do
		pcall(function() (connection :: any):Disconnect() end)
	end

	for _, connection in pairs(dependencies.Round.Watchers) do
		pcall(function() connection:Disconnect() end)
	end
	table.clear(dependencies.Round.Watchers)

	if not dependencies.Library.Unloaded then
		pcall(function() dependencies.Library:Destroy() end)
	end
end


function Lifecycle.panic(dependencies)
	local options = dependencies.Options
	local kills = {
		"AutoCoins", "AutoKillAll", "AutoKillSheriff", "AutoFlingSheriff", "AutoFlingMurderer", "KillAura", "AutoShoot",
		"AutoGrabGun", "EspOn", "Fly", "Noclip", "SpeedOn", "JumpOn",
		"InfJump", "Godmode", "Invisibility", "AutoEvade", "Triggerbot",
		"HitboxExpand", "KnifeSilentAim", "GunSilentAim", "EspCoins", "EspTraps",
		"EspTracers", "AntiFling", "ClickTp",
	}
	for _, name in ipairs(kills) do
		local opt = options and options[name]
		if opt and opt.SetValue then
			pcall(function() opt:SetValue(false) end)
		end
	end
	if dependencies.Combat and dependencies.Combat.HitboxRestore then pcall(dependencies.Combat.HitboxRestore) end
	if dependencies.Mover then pcall(function() dependencies.Mover.Stop() end) end
	if dependencies.Farm and dependencies.Farm.Surface then pcall(function() dependencies.Farm.Surface() end) end
	if dependencies.Movement then
		pcall(function() if dependencies.Movement.StopFly then dependencies.Movement.StopFly() end end)
		pcall(function() if dependencies.Movement.SetNoclip then dependencies.Movement.SetNoclip(false) end end)
	end
	if dependencies.Player and dependencies.Player.Character then
		for _, part in ipairs(dependencies.Player.Character:GetDescendants()) do
			if part:IsA("BasePart") or part:IsA("Decal") then
				pcall(function() part.LocalTransparencyModifier = 0 end)
			end
		end
	end
	if dependencies.Notify then
		dependencies.Notify("Panic activated — all features off")
	end
end

function Characters.parts(player: LookupPlayer?): (LookupCharacter?, ...unknown)
	local character = player and player.Character

	if not character then
		return nil
	end

	local root = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")

	return character, root, humanoid
end

function Characters.localParts(player: LookupPlayer?): (unknown, unknown)
	local _, root, humanoid = Characters.parts(player)
	return root, humanoid
end

function Network.ping(player: PingPlayer): number
	local getPing = player.GetNetworkPing
	local ok, value = pcall(getPing, player)

	if not ok then
		return 0.1
	end

	return tonumber(value :: string) or 0.1
end

function Event.formatNumber(value: any): string
	local text = tostring(math.floor(tonumber(value) or 0))
	local reversed = string.reverse(text)
	local grouped = string.gsub(reversed, "(%d%d%d)", "%1,")
	return (string.gsub(string.reverse(grouped), "^,", ""))
end

function Event.findModule(getModule: () -> any, requireModule: (any) -> any): any
	local ok, result = pcall(function() return requireModule(getModule()) end)
	if ok then return result end
	return nil
end

function Application.loadGameData(storage: any, requireModule: (any) -> any): (any, any, any)
	local round = Event.findModule(function() return storage.Modules.CurrentRoundClient end, requireModule)
	local weapons = Event.findModule(function() return storage.ClientServices.WeaponService end, requireModule)
	local profile = Event.findModule(function() return storage.Modules.ProfileData end, requireModule)
	return round, weapons, profile
end

function Application.cleanCoreGui(coreGui: any)
	for _, child: any in ipairs(coreGui:GetChildren()) do
		if child.Name == "ApexHub" or child.Name == "ApexMM2Visuals" then
			pcall(function() child:Destroy() end)
		end
	end
end

function Application.waitForGame(gameObject: any)
	if not gameObject:IsLoaded() then gameObject.Loaded:Wait() end
end

function Application.gameplayRemotes(storage: any): any
	local remotes = storage:WaitForChild("Remotes", 30)
	return remotes and remotes:WaitForChild("Gameplay", 30)
end

function Application.createRaycastParameters(newParameters: () -> any, getExclude: () -> any): (any, any)
	local ground = newParameters()
	ground.FilterType = getExclude()
	local exposure = newParameters()
	exposure.FilterType = getExclude()
	exposure.RespectCanCollide = true
	return ground, exposure
end

function Event.main(event: any, find: ((() -> any)) -> any, storage: any): any
	if event.Service == nil then
		event.Service = find(function()
			return storage.SharedServices.EventInfoService
		end) or false
	end

	local service = event.Service
	if not service or not service.Initialized then return nil end
	local ok, main = pcall(service.GetMainEvent, service)
	if not ok or type(main) ~= "table" or main.Status ~= "Started" then return nil end
	if type(main.EventStartInfo) ~= "table" then return nil end
	return main
end

function Event.profile(profiles: any, main: any): any
	if not profiles then return nil end
	if type(profiles[main.Title]) ~= "table" then return nil end
	return profiles[main.Title]
end

function Event.progress(event: any, main: any, name: any): (number?, ...any)
	local profile = event.Profile(main)
	local definition = main.EventStartInfo.Quests and main.EventStartInfo.Quests[name]
	if type(definition) ~= "table" then return nil end

	local quests = definition.Quests
	if type(quests) ~= "table" or not quests[#quests] then return nil end
	local goal = tonumber(quests[#quests].ChallengeAmount)
	if not profile or not goal then return nil end

	local profileQuests = profile.Quests
	local quest = if type(profileQuests) == "table" then profile.Quests[name] else nil
	local progress = tonumber(quest and quest.Progress) or 0
	return progress, goal, definition
end

function Event.remotes(storage: any, main: any): any
	local events = storage:FindFirstChild("Events")
	return events and events:FindFirstChild(tostring(main.Title) .. "Remotes")
end

function Event.owned(inventory: any, category: any, item: any): number
	local group = inventory and inventory[category]
	local owned = if type(group) == "table" then group.Owned else nil
	if type(owned) ~= "table" then return 0 end
	return tonumber(owned[item]) or 0
end

function Event.currency(event: any, main: any): (...any)
	return event.Owned("Materials", main.EventStartInfo.CurrencyName)
end

function Event.context(event: any, name: any): (...any)
	local main = event.Main()
	if not main then return nil end

	local remotes = event.Remotes(main)
	local remote = remotes and remotes:FindFirstChild(name)
	local profile = event.Profile(main)
	local pass = main.EventStartInfo.BattlePass
	if type(pass) ~= "table" then pass = nil end
	if not remote or not profile then return nil end
	return main, remote, profile, pass
end

function Event.claimable(event: any, main: any): { number }
	local profile = event.Profile(main)
	local pass = main.EventStartInfo.BattlePass
	if not profile or type(pass) ~= "table" or type(pass.Rewards) ~= "table" then return {} end

	local claimed = if type(profile.ClaimedRewards) == "table" then profile.ClaimedRewards else {}
	local currentTier = tonumber(profile.CurrentTier) or 0
	local tiers = {}
	for key, reward in pairs(pass.Rewards) do
		local tier = tonumber(key)
		if not tier or not (tier <= currentTier) then continue end
		if claimed[tier] == true or (type(reward) == "table" and reward.Final) then continue end
		table.insert(tiers, tier)
	end

	table.sort(tiers)
	return tiers
end

function Event.craftable(event: any, main: any): { any }
	local profile = event.Profile(main)
	local recipes = main.EventStartInfo.CraftingRecipes
	if not profile or type(recipes) ~= "table" then return {} end

	local crafted = if type(profile.Crafted) == "table" then profile.Crafted else {}
	local available = {}
	for name, recipe in pairs(recipes) do
		local recipeData = recipe :: any
		if crafted[name] or type(recipeData.Input) ~= "table" then continue end

		local enough = #recipeData.Input > 0
		for _, ingredient: any in ipairs(recipeData.Input :: any) do
			if event.Owned(ingredient.ItemType, ingredient.ItemID) < (tonumber(ingredient.Amount) or 1) then
				enough = false
				break
			end
		end
		if enough then table.insert(available, name) end
	end

	return available
end

function Event.questLines(event: any, main: any, formatName: (any) -> any, formatNumber: (any) -> any, minimum: (any, any) -> any): { any }
	local quests = main.EventStartInfo.Quests
	if type(quests) ~= "table" then return {} end

	local lines: { { Text: string, Done: boolean } } = {}
	for name in pairs(quests) do
		local progress, goal, info = event.Progress(main, name)
		if not progress then continue end

		local title = tostring(info.Title or formatName(name))
		local text = string.format("%s %s/%s", title, formatNumber(minimum(progress, goal)), formatNumber(goal))
		table.insert(lines, { Text = text, Done = progress >= goal })
	end

	table.sort(lines, function(first: { Text: string, Done: boolean }, second: { Text: string, Done: boolean })
		if first.Done ~= second.Done then return not first.Done end
		return first.Text < second.Text
	end)
	return lines
end

function Event.claimRewards(event: any, clock: () -> number, wait: (number) -> ()): number
	local main, remote = event.Context("ClaimBattlePassReward")
	if not main then return 0 end

	local count = 0
	for _, tier in ipairs(event.Claimable(main)) do
		if not ((event.Tried[tier] or 0) < clock()) then continue end

		event.Tried[tier] = clock() + 20
		remote:FireServer(tier)
		count += 1
		wait(0.4)
	end
	return count
end

function Event.craft(event: any, clock: () -> number, wait: (number) -> ()): number
	local main, remote = event.Context("CraftRecipe")
	if not main then return 0 end

	local count = 0
	for _, name in ipairs(event.Craftable(main)) do
		local key = "craft" .. tostring(name)
		if not ((event.Tried[key] or 0) < clock()) then continue end

		event.Tried[key] = clock() + 30
		remote:FireServer(name)
		count += 1
		wait(0.5)
	end
	return count
end

function Event.buyTier(event: any, readOption: (string, number) -> any): boolean
	local main, remote, profile, pass = event.Context("BuyBattlePassTiers")
	if not pass then return false end

	local current = tonumber(profile.CurrentTier) or 0
	local cost = tonumber(pass.TierCost) or math.huge
	local total = tonumber(pass.TotalTiers) or 0
	if total <= current then return false end
	if event.Currency(main) - cost < readOption("KeepCandy", 0) then return false end

	remote:FireServer(1)
	return true
end

function Event.buyFinal(event: any, readOption: (string, number) -> any): boolean
	local main, remote, profile, pass = event.Context("BuyBattlePassFinalReward")
	if not pass then return false end

	local current = tonumber(profile.CurrentTier) or 0
	local total = tonumber(pass.TotalTiers) or math.huge
	if current < total then return false end
	if event.Currency(main) - (tonumber(pass.FinalRewardCost) or math.huge) < readOption("KeepCandy", 0) then return false end

	remote:FireServer()
	return true
end

function Event.step(event: any, readOption: (string, boolean) -> any, ready: (string, number) -> any)
	if not event.Main() then return end
	if readOption("AutoClaimPass", false) then event.ClaimRewards() end
	if readOption("AutoBuyTiers", false) and ready("buytier", 1.5) then event.BuyTier() end
	if readOption("AutoBuyFinal", false) and ready("buyfinal", 4) then event.BuyFinal() end
	if readOption("AutoCraft", false) then event.Craft() end
end

export type EventDependencies = {
	Storage: any,
	Require: (any) -> any,
	GetProfiles: () -> any,
	GetInventory: () -> any,
	Clock: () -> number,
	Wait: (number) -> (),
	ReadOption: (string, number) -> any,
}

function Event.create(dependencies: EventDependencies): any
	local event: any = { Tried = {} }
	local function find(getModule: () -> any)
		return Event.findModule(getModule, dependencies.Require)
	end

	function event.Main() return Event.main(event, find, dependencies.Storage) end
	function event.Profile(main: any) return Event.profile(dependencies.GetProfiles(), main) end
	function event.Progress(main: any, name: any) return Event.progress(event, main, name) end
	function event.Remotes(main: any) return Event.remotes(dependencies.Storage, main) end
	function event.Owned(category: any, item: any) return Event.owned(dependencies.GetInventory(), category, item) end
	function event.Currency(main: any) return Event.currency(event, main) end
	function event.Context(name: any) return Event.context(event, name) end
	function event.Claimable(main: any) return Event.claimable(event, main) end
	function event.Craftable(main: any) return Event.craftable(event, main) end
	function event.QuestLines(main: any) return Event.questLines(event, main, Quest.formatName, Event.formatNumber, math.min) end
	function event.ClaimRewards() return Event.claimRewards(event, dependencies.Clock, dependencies.Wait) end
	function event.Craft() return Event.craft(event, dependencies.Clock, dependencies.Wait) end
	function event.BuyTier() return Event.buyTier(event, dependencies.ReadOption) end
	function event.BuyFinal() return Event.buyFinal(event, dependencies.ReadOption) end
	return event
end

function Quest.wants(readOption: (string, boolean) -> boolean?, quest: { Active: { [string]: unknown } }, kind: string): boolean?
	return readOption("AutoQuest", false) and quest.Active[kind] == true
end

function Quest.formatName(value: any): string
	return (string.gsub(tostring(value or ""), "(%l)(%u)", "%1 %2"))
end

function Quest.refresh(quest: any, event: any, kinds: any, format: (any) -> any)
	table.clear(quest.Active)
	table.clear(quest.Names)
	local main = event.Main()
	if not main then return end

	for name, actions in pairs(kinds) do
		local progress, goal, info = event.Progress(main, name)
		if not progress or not (progress < goal) then continue end

		for _, action in ipairs(actions) do
			quest.Active[action] = true
		end
		table.insert(quest.Names, tostring(info.Title or format(name)))
	end

	table.sort(quest.Names)
end

function Quest.create(event: any, readOption: (string, boolean) -> boolean?): any
	local quest: any = { Active = {}, Names = {} }
	local kinds = {}
	local definitions = {
		{ "EventCoins", { "Coins" } },
		{ "DailyCoins", { "Coins" } },
		{ "EventTotal", { "Coins" } },
		{ "Survivor", { "Coins" } },
		{ "Butcher", { "Kill" } },
		{ "Slayer", { "Kill" } },
		{ "BullsEye", { "Throw" } },
		{ "Hero", { "Grab", "Shoot" } },
		{ "Detective", { "Shoot" } },
		{ "Guardian", { "Shoot" } },
		{ "Purifier", { "Zombies" } },
	}
	for _, definition in ipairs(definitions) do
		kinds[definition[1]] = definition[2]
	end

	function quest.Wants(kind: string) return Quest.wants(readOption, quest, kind) end
	function quest.Refresh() Quest.refresh(quest, event, kinds, Quest.formatName) end
	return quest
end

export type GameStateDependencies = {
	Storage: any,
	Require: (any) -> any,
	Players: any,
	Player: any,
	Workspace: any,
	Clock: () -> number,
	Wait: (number) -> (),
	ReadOption: (string, any) -> any,
}

function Application.createGameState(dependencies: GameStateDependencies): any
	local roundData, weapons, profileData = Application.loadGameData(dependencies.Storage, dependencies.Require)
	local round = Round.create({
		Players = dependencies.Players,
		Player = dependencies.Player,
		Workspace = dependencies.Workspace,
		Clock = dependencies.Clock,
		GetPlayerDataState = function() return roundData end,
	})
	local event = Event.create({
		Storage = dependencies.Storage,
		Require = dependencies.Require,
		GetProfiles = function() return profileData end,
		GetInventory = function() return profileData end,
		Clock = dependencies.Clock,
		Wait = dependencies.Wait,
		ReadOption = dependencies.ReadOption,
	})
	local quest = Quest.create(event, dependencies.ReadOption)
	return { Round = round, Event = event, Quest = quest, Weapons = weapons }
end

export type CombatTargetDependencies = {
	LocalParts: () -> (any, ...any),
	Players: any,
	Player: any,
	Round: any,
	CharacterParts: (any) -> (any, ...any),
}

function Combat.targets(dependencies: CombatTargetDependencies): { any }
	local localRoot = dependencies.LocalParts()
	local targets: { any } = {}

	for _, player in ipairs(dependencies.Players:GetPlayers()) do
		if player ~= dependencies.Player and dependencies.Round.IsAlive(player) then
			local _, root = dependencies.CharacterParts(player)
			local distance = if localRoot then (root.Position - localRoot.Position).Magnitude else 0
			table.insert(targets, { Player = player, Root = root, Dist = distance })
		end
	end

	table.sort(targets, function(left: any, right: any) return left.Dist < right.Dist end)
	return targets
end

function Combat.ordered(combat: any, round: any, readOption: (string, boolean) -> any): any
	local targets = combat.Targets()
	local sheriff = round.Sheriff()

	if sheriff and readOption("SheriffFirst", true) then
		for index, target in ipairs(targets) do
			if target.Player == sheriff then
				table.insert(targets, 1, table.remove(targets, index))
				break
			end
		end
	end

	return targets
end

function Combat.nearestRole(combat: any, round: any, role: string): any
	for _, target in ipairs(combat.Targets()) do
		if round.Role(target.Player) == role then return target.Player end
	end

	return nil
end

function Combat.shootMurderer(round: any, combat: any, moveToTarget: any): (...any)
	local murderer = round.Murderer()
	if not murderer then return false, "No murderer found" end

	return combat.ShootAt(murderer, moveToTarget)
end

function Combat.killAll(round: any, combat: any): (boolean, ...string?)
	if round.MyRole() ~= "Murderer" then return false, "You are not the murderer" end

	local targets = combat.Ordered()
	if #targets == 0 then return false, "Nobody left to kill" end

	combat.KillList(targets)
	return true
end

function Combat.killOne(round: any, combat: any, player: any): (boolean, ...string?)
	if round.MyRole() ~= "Murderer" then return false, "You are not the murderer" end
	if not round.IsAlive(player) then return false, "Target is not alive" end

	combat.KillList({ { Player = player } })
	return true
end

function Combat.killList(combat: any, isRunning: () -> any, round: any, targets: { any }): (...any)
	return combat.Run(function()
		for _, target in ipairs(targets) do
			if not isRunning() or not round.InRound() or round.MyRole() ~= "Murderer" then break end

			for _ = 1, 2 do
				if not round.IsAlive(target.Player) then break end
				combat.StabAt(target.Player, true)
			end
		end
	end)
end

export type CombatRunDependencies = {
	Combat: any,
	Mover: any,
	LocalParts: () -> (any, ...any),
	Player: any,
	Log: (string) -> (),
}

function Combat.run(dependencies: CombatRunDependencies, action: () -> ()): boolean
	local combat, mover = dependencies.Combat, dependencies.Mover
	if combat.Busy then return false end

	combat.Busy = true
	local previousOwner = mover.Owner
	local previousTarget = mover.Target
	local root = dependencies.LocalParts()
	local previousFrame = root and root.CFrame
	local character = dependencies.Player.Character
	local ok, failure = pcall(action)

	if not ok then dependencies.Log("Combat: " .. tostring(failure)) end

	if dependencies.Player.Character == character then
		if previousOwner and previousOwner ~= "combat" then
			mover.Hold(previousOwner, previousTarget)
		else
			mover.Release("combat", previousFrame)
		end
	end

	combat.Busy = false
	return ok
end

export type CombatEquipDependencies = {
	Round: any,
	Player: any,
	CharacterParts: (any) -> (any, any, any),
	Clock: () -> number,
	Wait: () -> (),
}

function Combat.equip(dependencies: CombatEquipDependencies, tag: string): any
	local tool = dependencies.Round.Tool(dependencies.Player, tag)
	local character, _, humanoid = dependencies.CharacterParts(dependencies.Player)
	if not tool or not character or not humanoid then return nil end

	if tool.Parent ~= character then
		humanoid:EquipTool(tool)
		local started = dependencies.Clock()

		while tool.Parent ~= character and dependencies.Clock() - started < 0.5 do
			dependencies.Wait()
		end
	end

	return if tool.Parent == character then tool else nil
end

function Combat.waitForDeath(clock: () -> number, round: any, wait: (number) -> (), player: any, timeout: number): boolean
	local started = clock()

	while clock() - started < timeout do
		if not round.IsAlive(player) then return true end
		wait(0.05)
	end

	return not round.IsAlive(player)
end

function Combat.throwCooldown(tool: any): number
	local speed = tonumber(tool:GetAttribute("ThrowSpeed")) or 1
	return speed * 2 + 0.1
end

export type CombatVisibilityDependencies = {
	Player: any,
	Parameters: any,
	Workspace: any,
}

function Combat.visible(dependencies: CombatVisibilityDependencies, origin: any, character: any, target: any): boolean
	local ignored = { dependencies.Player.Character, character }
	dependencies.Parameters.FilterDescendantsInstances = ignored
	local direction = target - origin

	for _ = 1, 6 do
		local hit = dependencies.Workspace:Raycast(origin, direction, dependencies.Parameters)
		if not hit then return true end
		if hit.Instance.Transparency < 1 and hit.Instance.CanCollide then return false end

		table.insert(ignored, hit.Instance)
		dependencies.Parameters.FilterDescendantsInstances = ignored
	end

	return false
end

export type CombatSpotDependencies = {
	Combat: any,
	NewVector: (number, number, number) -> any,
	LookAt: (any, any) -> any,
}

function Combat.shotSpot(dependencies: CombatSpotDependencies, root: any, character: any): any
	for _, radius in ipairs({ 8, 12, 5 }) do
		for index = 0, 11 do
			local angle = math.rad(index * 30)
			local position = root.Position + dependencies.NewVector(math.cos(angle) * radius, 1.5, math.sin(angle) * radius)

			if dependencies.Combat.Visible(position, character, root.Position) then
				return dependencies.LookAt(position, root.Position)
			end
		end
	end

	return nil
end

function Combat.aim(readNumber: (string, number) -> number, ping: () -> number, root: any): any
	return root.Position + root.AssemblyLinearVelocity * (readNumber("GunPrediction", 10) / 100 + ping() / 2)
end

function Combat.fire(localParts: () -> (any, ...any), combat: any, newFrame: (any) -> any, gun: any, targetRoot: any): boolean
	local root = localParts()
	local shoot = gun and gun:FindFirstChild("Shoot")
	if not root or not shoot or not targetRoot then return false end

	local attachment = root:FindFirstChild("GunRaycastAttachment")
	local fireServer = shoot.FireServer
	fireServer(shoot, attachment and attachment.WorldCFrame or nil, newFrame(combat.Aim(targetRoot)))
	return true
end

export type CombatShootDependencies = {
	CharacterParts: (any) -> (any, any, ...any),
	Round: any,
	Player: any,
	Combat: any,
	ReadNumber: (string, number) -> number,
	WaitForDeath: (any, number) -> any,
	Stats: any,
	Mover: any,
	LookAt: (any, any) -> any,
	Wait: (number) -> (),
}

function Combat.shootAt(dependencies: CombatShootDependencies, player: any, moveToTarget: any): (boolean, ...string?)
	local character, root = dependencies.CharacterParts(player)
	if not root then return false, "No target found" end

	local gun = dependencies.Round.Tool(dependencies.Player, "Weapon_Gun")
	if not gun then return false, "You have no gun" end

	local localCharacter = dependencies.Player.Character
	local head = localCharacter and localCharacter:FindFirstChild("Head")
	local combat = dependencies.Combat
	local visible = head and combat.Visible(head.Position, character, root.Position)
		and (root.Position - head.Position).Magnitude <= dependencies.ReadNumber("ShootRange", 120)

	if not visible then
		if not moveToTarget then return false, "Target is not visible" end

		local spot = combat.ShotSpot(root, character)
		if not spot then return false, "No clear shot" end

		combat.Run(function()
			local equipped = combat.Equip("Weapon_Gun")
			if not equipped then return end

			dependencies.Mover.Hold("combat", function()
				local _, currentRoot = dependencies.CharacterParts(player)
				return dependencies.LookAt(spot.Position, (currentRoot or root).Position)
			end)
			dependencies.Wait(combat.Settle())
			combat.Fire(equipped, root)
			if dependencies.WaitForDeath(player, 0.5) then dependencies.Stats.Kills += 1 end
		end)

		return true
	end

	local equipped = combat.Equip("Weapon_Gun")
	if not equipped then return false, "Could not equip the gun" end

	combat.Fire(equipped, root)
	if dependencies.WaitForDeath(player, 0.5) then dependencies.Stats.Kills += 1 end
	return true
end

export type CombatThrowDependencies = {
	Combat: any,
	CharacterParts: (any) -> (any, any, ...any),
	Ping: () -> number,
	NewFrame: (any) -> any,
}

function Combat.throw(dependencies: CombatThrowDependencies, player: any): boolean
	local knife = dependencies.Combat.Equip("Weapon_Knife")
	local events = knife and knife:FindFirstChild("Events")
	local thrown = events and events:FindFirstChild("KnifeThrown")
	local handle = knife and knife:FindFirstChild("Handle")
	local _, root = dependencies.CharacterParts(player)
	if not thrown or not handle or not root then return false end

	local distance = (root.Position - handle.Position).Magnitude
	local predicted = root.Position + root.AssemblyLinearVelocity * (distance / 96 + dependencies.Ping())
	local fireServer = thrown.FireServer
	fireServer(thrown, handle.CFrame, dependencies.NewFrame(predicted))
	return true
end

export type CombatThrowKillDependencies = {
	Combat: any,
	CharacterParts: (any) -> (any, any, ...any),
	Mover: any,
	Maximum: (number, number) -> number,
	Clock: () -> number,
	Round: any,
	WaitForDeath: (any, number) -> any,
	Stats: any,
	LookAt: (any, any) -> any,
	Wait: (number) -> (),
}

function Combat.throwKill(dependencies: CombatThrowKillDependencies, player: any): any
	local combat = dependencies.Combat
	local knife = combat.Equip("Weapon_Knife")
	local character, root = dependencies.CharacterParts(player)
	if not knife or not root then return false end

	local spot = combat.ShotSpot(root, character)
	if not spot then return false end

	dependencies.Mover.Hold("combat", function()
		local _, currentRoot = dependencies.CharacterParts(player)
		return dependencies.LookAt(spot.Position, (currentRoot or root).Position)
	end)

	local delay = dependencies.Maximum(combat.Settle(), combat.LastThrow + combat.ThrowCooldown(knife) - dependencies.Clock())
	dependencies.Wait(delay)
	if not dependencies.Round.IsAlive(player) then return true end
	if not combat.Throw(player) then return false end

	combat.LastThrow = dependencies.Clock()
	local killed = dependencies.WaitForDeath(player, 1.2)
	if killed then dependencies.Stats.Kills += 1 end

	return killed
end

function Combat.throwAll(round: any, combat: any, isRunning: () -> any): (boolean, ...string?)
	if round.MyRole() ~= "Murderer" then return false, "You are not the murderer" end

	local targets = combat.Ordered()
	if #targets == 0 then return false, "Nobody left to kill" end

	combat.Run(function()
		for _, target in ipairs(targets) do
			if not isRunning() or not round.InRound() or round.MyRole() ~= "Murderer" then break end
			if not round.IsAlive(target.Player) then continue end
			if combat.ThrowKill(target.Player) then continue end

			if round.IsAlive(target.Player) then
				combat.StabAt(target.Player, true)
			end
		end
	end)

	return true
end

export type CombatGrabDependencies = {
	Round: any,
	Player: any,
	Combat: any,
	Clock: () -> number,
	Mover: any,
	Position: (any) -> any,
	NewVector: () -> any,
	NewFrame: (any) -> any,
	Wait: (number) -> (),
}

function Combat.grabGun(dependencies: CombatGrabDependencies): (boolean, ...string?)
	local round, player = dependencies.Round, dependencies.Player
	local drop = round.GunDrop()
	if not drop then return false, "No dropped gun" end
	if round.MyRole() == "Murderer" then return false, "The murderer cannot pick up the gun" end
	if not round.InRound() then return false, "You are not in the round" end
	if round.Tool(player, "Weapon_Gun") then return false, "You already have the gun" end

	dependencies.Combat.Run(function()
		local started = dependencies.Clock()
		dependencies.Mover.Hold("combat", function()
			return dependencies.NewFrame(dependencies.Position(drop) or dependencies.NewVector())
		end)

		while dependencies.Clock() - started < 2 and drop.Parent and not round.Tool(player, "Weapon_Gun") do
			dependencies.Wait(0.05)
		end
	end)

	return round.Tool(player, "Weapon_Gun") ~= nil
end

export type CombatStabDependencies = {
	Combat: any,
	CharacterParts: (any) -> (any, any, ...any),
	Mover: any,
	WaitForDeath: (any, number) -> any,
	Stats: any,
	NewFrame: (number, number, number) -> any,
	Wait: (number) -> (),
}

function Combat.stabFrame(characterParts: (any) -> (any, any, ...any), player: any, originalRoot: any, newFrame: (number, number, number) -> any): any
	local _, root = characterParts(player)
	return (root or originalRoot).CFrame * newFrame(0, 0, 2.2)
end

function Combat.stabAt(dependencies: CombatStabDependencies, player: any, moveToTarget: any): any
	local combat = dependencies.Combat
	local knife = combat.Equip("Weapon_Knife")
	local events = knife and knife:FindFirstChild("Events")
	local stab = events and events:FindFirstChild("KnifeStabbed")
	local touch = events and events:FindFirstChild("HandleTouched")
	local _, root = dependencies.CharacterParts(player)
	if not stab or not touch or not root then return false end

	if moveToTarget then
		dependencies.Mover.Hold("combat", function()
			return Combat.stabFrame(dependencies.CharacterParts, player, root, dependencies.NewFrame)
		end)
		dependencies.Wait(combat.Settle())
	end

	stab:FireServer()
	touch:FireServer(root)

	local killed = dependencies.WaitForDeath(player, if moveToTarget then 0.6 else 0.25)
	if not killed then return killed end

	dependencies.Stats.Kills += 1
	return killed
end

export type CombatDependencies = {
	Round: any,
	Players: any,
	Player: any,
	CharacterParts: (any) -> (any, any, any),
	LocalParts: () -> (any, ...any),
	Mover: any,
	ReadOption: (string, boolean) -> any,
	ReadNumber: (string, number) -> number,
	IsRunning: () -> any,
	Clock: () -> number,
	Ping: () -> number,
	Maximum: (number, number) -> number,
	Wait: (number?) -> (),
	Sample: () -> number,
	Stats: any,
	NewFrame: (number, number, number) -> any,
	NewFrameAt: (any) -> any,
	NewVector: (number, number, number) -> any,
	NewZeroVector: () -> any,
	LookAt: (any, any) -> any,
	Workspace: any,
	VisibilityParameters: any,
	Log: (string) -> (),
}

function Combat.create(dependencies: CombatDependencies): any
	local combat: any = { Busy = false, LastThrow = 0, Mover = dependencies.Mover }
	local equip = {
		Round = dependencies.Round, Player = dependencies.Player, CharacterParts = dependencies.CharacterParts,
		Clock = dependencies.Clock, Wait = dependencies.Wait,
	}
	local run = {
		Combat = combat, Mover = dependencies.Mover, LocalParts = dependencies.LocalParts,
		Player = dependencies.Player, Log = dependencies.Log,
	}
	local targets = {
		LocalParts = dependencies.LocalParts, Players = dependencies.Players, Player = dependencies.Player,
		Round = dependencies.Round, CharacterParts = dependencies.CharacterParts,
	}
	local function waitForDeath(player: any, timeout: number)
		return Combat.waitForDeath(dependencies.Clock, dependencies.Round, dependencies.Wait, player, timeout)
	end
	local stab = {
		Combat = combat, CharacterParts = dependencies.CharacterParts, Mover = dependencies.Mover,
		Stats = dependencies.Stats, NewFrame = dependencies.NewFrame, Wait = dependencies.Wait,
		WaitForDeath = waitForDeath,
	}
	local visibility = {
		Player = dependencies.Player, Parameters = dependencies.VisibilityParameters, Workspace = dependencies.Workspace,
	}
	local spot = { Combat = combat, NewVector = dependencies.NewVector, LookAt = dependencies.LookAt }
	local throw = {
		Combat = combat, CharacterParts = dependencies.CharacterParts, Ping = dependencies.Ping,
		NewFrame = dependencies.NewFrameAt,
	}
	local throwKill = {
		Combat = combat, CharacterParts = dependencies.CharacterParts, Mover = dependencies.Mover,
		Maximum = dependencies.Maximum, Clock = dependencies.Clock, Round = dependencies.Round,
		WaitForDeath = waitForDeath, Stats = dependencies.Stats, LookAt = dependencies.LookAt, Wait = dependencies.Wait,
	}
	local shoot = {
		CharacterParts = dependencies.CharacterParts, Round = dependencies.Round, Player = dependencies.Player,
		Combat = combat, ReadNumber = dependencies.ReadNumber, WaitForDeath = waitForDeath,
		Stats = dependencies.Stats, Mover = dependencies.Mover, LookAt = dependencies.LookAt, Wait = dependencies.Wait,
	}
	local grab = {
		Round = dependencies.Round, Player = dependencies.Player, Combat = combat, Clock = dependencies.Clock,
		Mover = dependencies.Mover, Position = Inventory.position, NewVector = dependencies.NewZeroVector,
		NewFrame = dependencies.NewFrameAt, Wait = dependencies.Wait,
	}

	function combat.Equip(tag: string) return Combat.equip(equip :: any, tag) end
	function combat.Settle() return 0.15 + dependencies.Sample() * 1.5 end
	function combat.Run(action: () -> ()) return Combat.run(run, action) end
	function combat.Targets() return Combat.targets(targets) end
	function combat.StabAt(player: any, moveToTarget: any) return Combat.stabAt(stab :: any, player, moveToTarget) end
	function combat.KillList(list: { any }) return Combat.killList(combat, dependencies.IsRunning, dependencies.Round, list) end
	function combat.Ordered() return Combat.ordered(combat, dependencies.Round, dependencies.ReadOption) end
	function combat.NearestRole(role: string) return Combat.nearestRole(combat, dependencies.Round, role) end
	function combat.KillAll() return Combat.killAll(dependencies.Round, combat) end
	function combat.KillOne(player: any) return Combat.killOne(dependencies.Round, combat, player) end
	function combat.Visible(origin: any, character: any, target: any) return Combat.visible(visibility, origin, character, target) end
	function combat.ShotSpot(root: any, character: any) return Combat.shotSpot(spot, root, character) end
	function combat.Aim(root: any) return Combat.aim(dependencies.ReadNumber, dependencies.Ping, root) end
	function combat.Fire(gun: any, root: any) return Combat.fire(dependencies.LocalParts, combat, dependencies.NewFrameAt, gun, root) end
	function combat.ThrowCooldown(tool: any) return Combat.throwCooldown(tool) end
	function combat.Throw(player: any) return Combat.throw(throw :: any, player) end
	function combat.ThrowKill(player: any) return Combat.throwKill(throwKill :: any, player) end
	function combat.ThrowAll() return Combat.throwAll(dependencies.Round, combat, dependencies.IsRunning) end
	function combat.GrabGun() return Combat.grabGun(grab :: any) end
	function combat.ShootAt(player: any, moveToTarget: any) return Combat.shootAt(shoot :: any, player, moveToTarget) end
	function combat.ShootMurderer(moveToTarget: any) return Combat.shootMurderer(dependencies.Round, combat, moveToTarget) end
	combat.PendingReturn = false
	function combat.Fling(player, power)
		return Combat.flingTarget(combat, player, power or 180)
	end
	function combat.FlingMurderer(power)
		local m = dependencies.Round.Murderer()
		if not m then
			return false, "No murderer"
		end
		return combat.Fling(m, power)
	end
	function combat.FlingSheriff(power)
		local s = dependencies.Round.Sheriff()
		if not s then
			return false, "No sheriff"
		end
		return combat.Fling(s, power)
	end
	function combat.FlingAll(power)
		if combat.FlingAllRunning then return false, "Fling all is already running" end
		combat.FlingAllRunning = true
		local flung, total = 0, 0
		local okAll, failure = pcall(function()
			-- own target list from the character state: PlayerData is not reliable outside a round
			local localRoot = dependencies.LocalParts()
			local list = {}
			for _, candidate in ipairs(dependencies.Players:GetPlayers()) do
				if candidate ~= dependencies.Player then
					local character = candidate.Character
					local root = character and character:FindFirstChild("HumanoidRootPart")
					local humanoid = character and character:FindFirstChildOfClass("Humanoid")
					if root and humanoid and humanoid.Health > 0 then
						table.insert(list, {
							Player = candidate,
							Dist = if localRoot then (root.Position - localRoot.Position).Magnitude else 0,
						})
					end
				end
			end
			table.sort(list, function(left, right) return left.Dist < right.Dist end)
			total = #list

			local waited = os.clock()
			while combat.Busy and os.clock() - waited < 5 do task.wait(0.1) end

			local done = {}
			for _ = 1, 2 do
				for _, entry in ipairs(list) do
					if not done[entry.Player] and dependencies.IsRunning() then
						local ok = combat.Fling(entry.Player, power or 180)
						if ok then
							done[entry.Player] = true
							flung += 1
						end
						task.wait(0.1)
					end
				end
				if flung >= total then break end
			end
		end)
		combat.FlingAllRunning = false
		if not okAll then return false, "Fling all errored: " .. tostring(failure) end
		if total == 0 then return false, "Nobody to fling" end
		return flung > 0, "Flung " .. tostring(flung) .. "/" .. tostring(total)
	end

	function combat.HitboxExpand(size)
		Combat.hitboxExpand(combat, size or 6)
	end
	function combat.HitboxRestore()
		Combat.hitboxRestore(combat)
	end
	function combat.DoReturn()
		combat.PendingReturn = false
	end
	function combat.LocalParts()
		return dependencies.LocalParts()
	end
	function combat.CharacterParts(player)
		return dependencies.CharacterParts(player)
	end

	return combat
end

function Round.map(dependencies: MapDependencies): MapCandidate?
	local state, workspace = dependencies.State, dependencies.Workspace
	local cached = state.MapCache

	if cached and cached.Parent == workspace and cached:FindFirstChild("CoinContainer") then
		return cached
	end

	state.MapCache = nil
	local now = dependencies.Clock()

	if now < state.NextScan then
		return nil
	end

	state.NextScan = now + 0.5

	for _, candidate in ipairs(workspace:GetChildren()) do
		if candidate:IsA("Model") and candidate:FindFirstChild("CoinContainer") then
			state.MapCache = candidate
			state.NextScan = 0
			return candidate
		end
	end

	return nil
end

function Round.data(state: { PlayerData: unknown }?): { [string]: unknown }
	local data = state and state.PlayerData

	if type(data) == "table" then
		return data :: { [string]: unknown }
	end

	return {}
end

function Round.info(round: { Data: () -> { [string]: unknown } }, player: RoundPlayer?): unknown
	if not player then return nil end
	local data = round.Data()
	local info = data[player.Name]
	if info then return info end

	-- PlayerData missing (module path changed / not loaded yet): derive the role from tools
	-- while a map is loaded, so ESP, fling targeting and kill logic keep working.
	local covered = false
	for _, other in ipairs(game:GetService("Players"):GetPlayers()) do
		if data[other.Name] then covered = true break end
	end
	if not covered and round.Map() then
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			local backpack = player:FindFirstChildOfClass("Backpack")
			local role = "Innocent"
			if Inventory.findTool(character, "Weapon_Knife") or Inventory.findTool(backpack, "Weapon_Knife") then
				role = "Murderer"
			elseif Inventory.findTool(character, "Weapon_Gun") or Inventory.findTool(backpack, "Weapon_Gun") then
				role = "Sheriff"
			end
			return { Role = role, Dead = humanoid.Health <= 0, Fallback = true }
		end
	end
	return nil
end

function Round.role(round: RoleRound, player: unknown): unknown
	local info = round.Info(player)
	if not info then return nil end
	if info.Dead then return "Dead" end

	local role = tostring(info.Role or "Innocent")

	if role == "Innocent" and round.Tool(player, "Weapon_Gun") then
		return "Hero"
	end

	return role
end

function Round.isAlive(round: AliveRound, characterParts: (unknown) -> (unknown, unknown, HealthHumanoid?), player: unknown): boolean
	local info = round.Info(player)
	if info and info.Dead then return false end

	local _, root, humanoid = characterParts(player)
	if root == nil or humanoid == nil then return false end

	return humanoid.Health > 0
end

function Round.tool(findTool: (ToolContainer?, string) -> Tool?, player: ToolPlayer?, tag: string): Tool?
	if not player then return nil end

	return findTool(player.Character, tag) or findTool(player:FindFirstChildOfClass("Backpack"), tag)
end

function Round.findRole(players: { GetPlayers: (unknown) -> { unknown } }, round: { Role: (unknown) -> unknown, IsAlive: (unknown) -> unknown }, role: unknown): unknown
	for _, player in ipairs(players:GetPlayers()) do
		if round.Role(player) == role and round.IsAlive(player) then
			return player
		end
	end

	return nil
end

function Round.sheriff(players: { GetPlayers: (unknown) -> { unknown } }, round: { IsAlive: (unknown) -> unknown, Tool: (unknown, string) -> unknown, Role: (unknown) -> unknown, FindRole: (string) -> unknown }): unknown
	for _, player in ipairs(players:GetPlayers()) do
		if round.IsAlive(player) and round.Tool(player, "Weapon_Gun") then
			local role = round.Role(player)
			if role == "Sheriff" or role == "Hero" then return player end
		end
	end

	return round.FindRole("Sheriff")
end

function Round.gunDrop(round: { Gun: { Parent: unknown }?, Map: () -> { FindFirstChild: (unknown, string) -> unknown }? }, workspace: { FindFirstChild: (unknown, string) -> unknown }): unknown
	local gun = round.Gun
	if gun and gun.Parent then return gun end

	round.Gun = nil
	local map = round.Map()
	local found = (map and map:FindFirstChild("GunDrop")) or workspace:FindFirstChild("GunDrop")

	if found then round.Gun = found :: { Parent: unknown } end
	return found
end

function Round.myRole(round: { Role: (unknown) -> ...unknown }, player: unknown): (...unknown)
	return round.Role(player)
end

function Round.inRound(round: { IsAlive: (unknown) -> ...unknown }, player: unknown): (...unknown)
	return round.IsAlive(player)
end

function Round.murderer(round: { FindRole: (string) -> ...unknown }): (...unknown)
	return round.FindRole("Murderer")
end

function Round.childAdded(gunAdded: (any) -> (), mapAdded: (any) -> (), child: any)
	if child.Name == "GunDrop" then
		gunAdded(child)
		return
	end
	if child:IsA("Model") then mapAdded(child) end
end

function Round.coinsStarted(round: any, farm: any, data: any)
	table.clear(round.Bags)
	if type(data) == "table" then
		for id, bag: any in pairs(data) do
			if type(bag) == "table" then
				round.Bags[tostring(id)] = {
					Limit = tonumber(bag.CollectionLimit) or 0,
					Amount = tonumber(bag.CollectedAmount) or 0,
				}
			end
		end
	end
	farm.Reset()
end

function Round.coinCollected(round: any, stats: any, farm: any, notify: (string) -> (), webhook: any, fields: () -> any, coinId: any, amount: any, limit: any)
	local id = tostring(coinId)
	local bag = round.Bags[id]
	if not bag then
		bag = { Amount = 0, Limit = 0 }
		round.Bags[id] = bag
	end
	local current = tonumber(amount) or 0
	if current > bag.Amount then
		stats.Coins += current - bag.Amount
		round.CollectedThisRound += current - bag.Amount
	end
	bag.Amount = current
	bag.Limit = tonumber(limit) or bag.Limit
	farm.Count += 1
	if bag.Limit > 0 and bag.Amount >= bag.Limit then
		if farm.Enabled() then notify("Coin bag full") end
		local embed = webhook.Embed("Coin bag full", tostring(bag.Amount) .. "/" .. tostring(bag.Limit) .. " collected", 15844367, fields())
		webhook.Send("Bag Full", embed)
	end
end

function Round.playerDataChanged(round: any, data: any)
	if type(data) == "table" then round.RemoteData = data end
	if type(data) == "table" and next(data) == nil then
		table.clear(round.Bags)
		round.Gun = nil
	end
end

function Round.roleDetails(round: any): string?
	local murderer = round.FindRole("Murderer")
	local sheriff = round.FindRole("Sheriff")
	local roles = {}
	if murderer then table.insert(roles, "Murderer: " .. murderer.DisplayName) end
	if sheriff then table.insert(roles, "Sheriff: " .. sheriff.DisplayName) end
	if #roles == 0 then return nil end
	return table.concat(roles, " | ")
end

function Round.roleSelected(round: any, stats: any, farm: any, delay: (number, () -> ()) -> (), details: () -> any, readOption: (string, boolean) -> any, notify: (string) -> (), webhook: any, formatName: (any) -> any, role: any)
	round.MyRoleName = tostring(role)
	round.Mode = "Classic"
	round.CollectedThisRound = 0
	round.Gun = nil
	stats.Rounds += 1
	farm.Reset()
	delay(0.6, function()
		local roles = details()
		if readOption("AnnounceRoles", true) and roles then notify(roles) end
		local map = round.Map()
		local description = "You are " .. tostring(role) .. " | " .. formatName(round.Mode)
		if map then description ..= " | " .. map.Name end
		local embed = webhook.Embed("Round started", description, 5763719, { { name = "Roles", value = roles or "Unknown", inline = false } })
		webhook.Send("Round Start", embed)
	end)
end

function Round.victory(round: any, webhook: any, fields: () -> any, formatName: (any) -> any, _: any, message: any, title: any)
	local name = formatName(title or message or "Round over")
	local description = "You were " .. tostring(round.MyRoleName or "?") .. " | " .. tostring(round.CollectedThisRound) .. " coins this round"
	local embed = webhook.Embed("Round over | " .. name, description, 4891615, fields())
	webhook.Send("Round End", embed)
end

function Round.connectGameplay(gameplay: any, state: any, protect: (...any) -> ...any, handlers: any)
	if not gameplay then return end
	for _, name in { "RoleSelect", "CoinsStarted", "CoinCollected", "VictoryScreen", "PlayerDataChanged" } do
		local remote = gameplay:FindFirstChild(name)
		if remote and remote:IsA("RemoteEvent") then
			local connection = remote.OnClientEvent:Connect(Lifecycle.callback(protect, handlers[name]))
			table.insert(state.Connections, connection)
		end
	end
end

function Round.gunAdded(round: any, readOption: (string, boolean) -> any, notify: (string) -> (), gun: any)
	round.Gun = gun
	if readOption("AnnounceGun", true) then notify("The gun was dropped") end
end

function Round.watchMap(round: any, protect: (...any) -> ...any, gunAdded: (any) -> (), map: any)
	if round.Watchers[map] then return end
	local watchers = round.Watchers
	watchers[map] = map.ChildAdded:Connect(function(child: any)
		if child.Name == "GunDrop" then protect(gunAdded, child) end
	end)
end

function Round.childRemoved(round: any, child: any)
	local watcher = round.Watchers[child]
	if watcher then
		watcher:Disconnect()
		round.Watchers[child] = nil
	end
	if round.MapCache == child then round.MapCache = nil end
end

function Inventory.findTool(container: ToolContainer?, tag: string): Tool?
	if not container then return nil end

	for _, tool in ipairs(container:GetChildren()) do
		if tool:IsA("Tool") and (tool:HasTag(tag) or (tag == "Weapon_Gun" and tool.Name == "Gun") or (tag == "Weapon_Knife" and tool.Name == "Knife")) then
			return tool
		end
	end

	return nil
end

function Inventory.position(instance: any): any
	if not instance then return nil end
	if instance:IsA("BasePart") then return instance.Position end

	local ok, pivot = pcall(function() return instance:GetPivot() end)
	if not ok then return nil end

	return pivot.Position
end

function Movement.playerFrame(parts: (any) -> (any, any, ...any), newFrame: (number, number, number) -> any, player: any): any
	local _, root = parts(player)
	if not root then return nil end
	return root.CFrame * newFrame(0, 0, 3)
end

function Movement.teleport(localParts: () -> (any, ...any), mover: any, zero: any, destination: any): boolean
	if not destination then return false end
	local root = localParts()
	if not root then return false end
	if mover.Conn then mover.Stop() end
	root.CFrame = destination
	root.AssemblyLinearVelocity = zero
	return true
end

function Farm.create(dependencies: FarmDependencies): FarmController
	local farm = {
		Done = {}, Fails = {}, Avoid = {}, BagHandled = false,
		LastCollect = 0, Count = 0, Status = "Off",
	} :: FarmController
	local geometry: FarmGeometry = {
		ReadOption = dependencies.ReadNumber,
		NewVector = dependencies.NewVector,
		NewFrame = dependencies.NewFrameAt,
	}
	local exposure: ExposureDependencies = {
		Cache = setmetatable({}, { __mode = "k" }), Players = dependencies.Players, Parameters = dependencies.Parameters,
		Farm = farm :: { Hidden: (Vector) -> Frame }, Workspace = dependencies.Workspace,
		RayDirection = dependencies.RayDirection,
	}
	local selection: CoinSelectionDependencies = {
		Round = dependencies.Round :: CoinRound, Farm = farm :: CoinFarm,
		ReadNumber = dependencies.ReadNumber, ReadBoolean = dependencies.ReadBoolean,
		Clock = dependencies.Clock, IsCoin = dependencies.IsCoin,
	}
	local safeSpot: SafeSpotDependencies = {
		Farm = farm :: SafeFarm, GroundAt = dependencies.GroundAt,
		SpawnPoint = dependencies.SpawnPoint, Fallback = dependencies.Fallback,
	}
	local hide: HideDependencies = {
		Mover = dependencies.Mover :: HideMover, Farm = farm :: HideFarm,
		CharacterParts = dependencies.CharacterParts :: () -> Part?, NewVector = dependencies.NewVector,
		NewFrame = dependencies.NewFrameAt,
	}
	local step: FarmStepDependencies = {
		Round = dependencies.Round :: FarmRound, Farm = farm :: ActiveFarm,
		Player = dependencies.Player, Mover = dependencies.Mover :: FarmMover,
		CharacterParts = dependencies.CharacterParts :: () -> Part?, SpawnPoint = dependencies.SpawnPoint :: () -> Part?,
		NewVector = dependencies.NewVector, NewFrame = dependencies.NewFrame,
		ReadOption = dependencies.ReadNumber, IsAlive = dependencies.IsAlive, IsCoin = dependencies.IsCoin,
		Minimum = dependencies.Minimum, Maximum = dependencies.Maximum, Clock = dependencies.Clock,
		BaseDelay = dependencies.BaseDelay, Jitter = dependencies.Jitter, Touch = dependencies.Touch,
		Heartbeat = dependencies.Heartbeat, Wait = dependencies.Wait,
	}

	function farm.Enabled() return Farm.wantsCoins(dependencies.ReadBoolean, dependencies.QuestWants) end
	function farm.BagOf(coin)
		local coinId = (coin :: AttributeCoin):GetAttribute("CoinID")
		if not coinId then return nil end
		return dependencies.Round.Bags[tostring(coinId)] or nil
	end
	function farm.BagFull(coin) return Farm.isBagFull(farm.BagOf(coin)) end
	function farm.AllFull() return Farm.areAllBagsFull(dependencies.Round.Bags) end
	function farm.BagText() return Farm.describeBags(dependencies.Round.Bags) end
	function farm.Hidden(position) return Farm.hidden(geometry, position) end
	function farm.Deep(position) return Farm.deep(geometry, position) end
	function farm.TouchCF(coin) return Farm.touchFrame(geometry, coin) end
	function farm.Threat()
		return Farm.threat(dependencies.ReadBoolean, dependencies.Round, dependencies.PlayerCharacterParts) :: Coin?
	end
	function farm.Exposed(coin) return Farm.isExposed(exposure, coin) end
	function farm.Pick(origin) return Farm.pick(selection, origin) end
	function farm.SafeSpot() return Farm.safeSpot(safeSpot) end
	function farm.Surface() Farm.surface(dependencies.Mover :: SurfaceMover, farm :: SurfaceFarm) end
	function farm.HideHere() Farm.hideHere(hide) end
	function farm.OnBagFull()
		Farm.handleBagFull(farm :: FullBagFarm, dependencies.ReadString, dependencies.CharacterParts)
	end
	function farm.Step() Farm.step(step) end
	function farm.Reset() Farm.reset(farm :: FarmState) end

	return farm
end

function Farm.wantsCoins(readOption: (string, boolean) -> boolean, wantsQuest: (string) -> boolean): boolean
	local isEnabled = readOption("AutoCoins", false)

	if isEnabled then
		return isEnabled
	end

	return wantsQuest("Coins")
end

function Farm.isBagFull(bag: Bag?): boolean
	if bag == nil then
		return false
	end

	if not (bag.Limit > 0) then
		return false
	end

	return bag.Amount >= bag.Limit
end

function Farm.isCoin(coin: CoinCandidate?): boolean?
	return coin and coin.Parent ~= nil and coin:IsA("BasePart") and coin:FindFirstChild("TouchInterest") ~= nil
end

function Farm.bagOf(coin: AttributeCoin, bags: { [string]: Bag }): Bag?
	local coinId = coin:GetAttribute("CoinID")

	if not coinId then
		return nil
	end

	return bags[tostring(coinId)] or nil
end

function Farm.areAllBagsFull(bags: { [string]: Bag }): boolean
	local hasLimitedBag = false

	for _, bag in pairs(bags) do
		if bag.Limit <= 0 then
			continue
		end

		local amount, limit = bag.Amount, bag.Limit
		hasLimitedBag = true

		if amount < limit then
			return false
		end
	end

	return hasLimitedBag
end

function Farm.describeBags(bags: { [string]: Bag }): string
	local labels = {}

	for name, bag in pairs(bags) do
		table.insert(labels, ("%s %d/%d"):format(name, bag.Amount, bag.Limit))
	end

	table.sort(labels)

	if #labels == 0 then
		return "No bag yet"
	end

	return table.concat(labels, " | ")
end

function Farm.handleBagFull(
	farm: FullBagFarm,
	readOption: (string, string) -> string,
	characterParts: () -> (unknown, Humanoid?)
)
	local action = readOption("BagFullAction", "Stay Hidden")

	if action == "Stay Hidden" then
		farm.Status = "Bag full | hiding under the map"
		farm.HideHere()
	end

	if action == "Surface" then
		farm.Status = "Bag full"
		if not farm.BagHandled then farm.Surface() end
	end

	if action == "Reset Character" then
		farm.Status = "Bag full | reset"

		if not farm.BagHandled then
			farm.Surface()
			local _, humanoid = characterParts()
			if humanoid then humanoid.Health = 0 end
		end
	end

	farm.BagHandled = true
end

function Farm.surface(mover: SurfaceMover, farm: SurfaceFarm)
	if mover.Owner ~= "farm" then
		return
	end

	mover.Release("farm", farm.SafeSpot())
end

function Farm.hidden(geometry: FarmGeometry, position: Vector): Frame
	local newFrame = geometry.NewFrame
	local depth = geometry.ReadOption("HideDepth", 8)

	return newFrame(position - geometry.NewVector(0, depth, 0))
end

function Farm.deep(geometry: FarmGeometry, position: Vector): Frame
	local newFrame = geometry.NewFrame
	local depth = geometry.ReadOption("HideDepth", 8) + 15

	return newFrame(position - geometry.NewVector(0, depth, 0))
end

function Farm.touchFrame(geometry: FarmGeometry, coin: Coin): Frame
	local newFrame = geometry.NewFrame
	local position = coin.Position

	return newFrame(position - geometry.NewVector(0, 2.8, 0))
end

function Farm.threat(
	readOption: (string, boolean) -> boolean,
	round: { MyRole: () -> string, Murderer: () -> unknown },
	characterParts: (unknown) -> (unknown, unknown)
): unknown
	if not readOption("AvoidMurderer", true) then return nil end
	if round.MyRole() == "Murderer" then return nil end

	local murderer = round.Murderer()
	local _, root = characterParts(murderer)
	return root
end

function Farm.safeSpot(dependencies: SafeSpotDependencies): Frame?
	local farm = dependencies.Farm
	local last = farm.Last
	local destination = last and last.Parent and dependencies.GroundAt(last.Position)

	if destination then return destination end

	if farm.LastPos then
		destination = dependencies.GroundAt(farm.LastPos)
		if destination then return destination end
	end

	destination = dependencies.SpawnPoint()
	if destination then return destination end
	return (dependencies.Fallback())
end

function Farm.spawnPoint(dependencies: SpawnDependencies): Frame?
	local map = dependencies.Round.Map()
	if not map then return nil end

	return Farm._spawnIn(map, dependencies)
end

function Farm.lobbySpawn(dependencies: LobbySpawnDependencies): Frame?
	local lobby = dependencies.Workspace:FindFirstChild("Lobby")
	if not lobby then return nil end

	return Farm._spawnIn(lobby, dependencies)
end

function Farm.groundAt(dependencies: GroundDependencies, position: Vector): Frame?
	local ground = dependencies.GroundPosition(position)
	if not ground then return nil end

	return dependencies.NewFrame(ground + dependencies.Offset) or nil
end

function Farm.groundPosition(dependencies: GroundRayDependencies, position: Vector, extra: unknown?): Vector?
	local ignored = { dependencies.Player.Character }
	local map = dependencies.Round.Map()

	if map and map:FindFirstChild("CoinContainer") then
		table.insert(ignored, map.CoinContainer)
	end

	if extra then
		table.insert(ignored, extra)
	end

	dependencies.Parameters.FilterDescendantsInstances = ignored
	local workspace = dependencies.Workspace
	local raycast = workspace.Raycast
	local hit = raycast(workspace, position + dependencies.OriginOffset, dependencies.Direction, dependencies.Parameters)

	return hit and hit.Position or nil
end

function Farm.createLocations(dependencies: any): any
	local offset = dependencies.NewVector(0, 3.200000047683716, 0)
	local spawn = { Round = dependencies.Round, Workspace = dependencies.Workspace, NewFrame = dependencies.NewFrame, Offset = offset }
	local ray = {
		Player = dependencies.Player,
		Round = dependencies.Round,
		Workspace = dependencies.Workspace,
		Parameters = dependencies.Parameters,
		OriginOffset = dependencies.NewVector(0, 4, 0),
		Direction = dependencies.NewVector(0, -40, 0),
	}
	local function groundPosition(position: any, extra: any?) return Farm.groundPosition(ray, position, extra) end
	return {
		SpawnPoint = function() return Farm.spawnPoint(spawn) end,
		LobbySpawn = function() return Farm.lobbySpawn(spawn) end,
		GroundPosition = groundPosition,
		GroundAt = function(position: any)
			return Farm.groundAt({ GroundPosition = groundPosition, NewFrame = dependencies.NewFrame, Offset = offset }, position)
		end,
	}
end

function Farm._spawnIn(map: SpawnMap, dependencies: { NewFrame: (VectorFields) -> Frame?, Offset: Vector }): Frame?
	local spawns = map:FindFirstChild("Spawns")
	if not spawns then return nil end

	local part = spawns:FindFirstChildWhichIsA("BasePart", true)
	if not part then return nil end

	return dependencies.NewFrame(part.Position + dependencies.Offset) or nil
end

function Farm.hideHere(dependencies: HideDependencies)
	local mover, farm = dependencies.Mover, dependencies.Farm

	if mover.Owner == "farm" then
		if farm.BagHandled then return end
		mover.Target = dependencies.NewFrame(mover.Current().Position - dependencies.NewVector(0, 15, 0))
		return
	end

	local root = dependencies.CharacterParts()
	if not root then return end
	mover.Hold("farm", farm.Deep(root.Position))
end

function Farm.run(dependencies: FarmLoopDependencies)
	while dependencies.IsRunning() do
		local farm = dependencies.Farm

		if not farm.Enabled() then
			if dependencies.Mover.Owner == "farm" then farm.Surface() end
			farm.Status = "Off"
			dependencies.Wait(0.3)
			continue
		end

		local ok, raised = pcall(farm.Step)

		if not ok then
			dependencies.Log("Farm: " .. tostring(raised))
			dependencies.Wait(0.5)
		end

		dependencies.Wait()
	end
end

function Farm.pick(dependencies: CoinSelectionDependencies, origin: Vector): Coin?
	local map = dependencies.Round.Map()

	if not map then
		return nil
	end

	local container = map:FindFirstChild("CoinContainer")

	if not container then
		return nil
	end

	local farm = dependencies.Farm
	local threat = farm.Threat()
	local avoidRadius = dependencies.ReadNumber("AvoidRadius", 20)
	local skipUpperCoins = dependencies.ReadBoolean("SkipUpperCoins", true)
	local now = dependencies.Clock()
	local nearest: Coin? = nil
	local nearestDistance: number? = nil

	for _, coin in ipairs(container:GetChildren()) do
		if not dependencies.IsCoin(coin) then continue end
		if farm.Done[coin] then continue end
		if not ((farm.Fails[coin] or 0) < 2) then continue end
		if not ((farm.Avoid[coin] or 0) < now) then continue end
		if farm.BagFull(coin) then continue end

		if threat and (threat.Position - coin.Position).Magnitude < avoidRadius then
			continue
		end

		if skipUpperCoins and farm.Exposed(coin) then
			continue
		end

		local distance = (coin.Position - origin).Magnitude

		if not nearestDistance or distance < nearestDistance then
			nearest, nearestDistance = coin, distance
		end
	end

	return nearest
end

function Farm.isExposed(dependencies: ExposureDependencies, coin: ExposedCoin): boolean
	local cached = dependencies.Cache[coin]

	if cached ~= nil then
		return cached
	end

	local ignored = { coin.Parent }

	for _, player in ipairs(dependencies.Players:GetPlayers()) do
		if player.Character then
			table.insert(ignored, player.Character)
		end
	end

	dependencies.Parameters.FilterDescendantsInstances = ignored
	local workspace = dependencies.Workspace
	local raycast = workspace.Raycast
	local origin = dependencies.Farm.Hidden(coin.Position).Position
	local hit = raycast(workspace, origin, dependencies.RayDirection, dependencies.Parameters)
	local isExposed = hit ~= nil

	dependencies.Cache[coin] = isExposed
	return isExposed
end

function Farm.reset(state: FarmState)
	table.clear(state.Done)
	table.clear(state.Fails)
	table.clear(state.Avoid)
	state.BagHandled = false
	state.Last, state.LastPos = nil, nil
end

function Farm.step(dependencies: FarmStepDependencies)
	local round, farm = dependencies.Round, dependencies.Farm
	local player, mover = dependencies.Player, dependencies.Mover

	if not round.InRound() then
		farm.Status = if round.Info(player) then "You are dead | waiting for next round" else "Waiting for a round"
		dependencies.Wait(0.4)
		return
	end

	if mover.Owner and mover.Owner ~= "farm" then
		farm.Status = "Paused while another action runs"
		dependencies.Wait(0.15)
		return
	end

	if farm.AllFull() then
		farm.OnBagFull()
		dependencies.Wait(0.4)
		return
	end

	local root = dependencies.CharacterParts()

	if not root then
		dependencies.Wait(0.3)
		return
	end

	local origin = mover.Owner == "farm" and mover.Current() or root.CFrame

	if mover.Owner ~= "farm" then
		local spawn = dependencies.SpawnPoint()

		if spawn and (root.Position - spawn.Position).Magnitude > 800 then
			farm.Status = "Waiting to spawn on the map"
			dependencies.Wait(0.3)
			return
		end

		mover.Hold("farm", farm.Deep(root.Position))
		origin = mover.Current()
	end

	local coin = farm.Pick(origin.Position + dependencies.NewVector(0, dependencies.ReadOption("HideDepth", 8), 0))

	if not coin then
		farm.Status = "Hidden | waiting for coins"
		dependencies.Wait(0.3)
		return
	end

	Farm._collect(dependencies, coin)
end

function Farm._collect(dependencies: FarmStepDependencies, coin: Coin)
	local round, farm, mover = dependencies.Round, dependencies.Farm, dependencies.Mover
	local readOption, clock = dependencies.ReadOption, dependencies.Clock

	local function canContinue()
		return dependencies.IsAlive() and farm.Enabled() and dependencies.IsCoin(coin) and round.InRound()
	end

	farm.Status = "Moving under a coin"
	local hidden = farm.Hidden(coin.Position)
	local speed = readOption("TravelSpeed", 30)
	local current = mover.Current().Position
	local travelY = dependencies.Minimum(current.Y, hidden.Position.Y)

	if current.Y - travelY > 1 then
		local down = dependencies.NewFrame(current.X, travelY, current.Z)
		if not mover.Glide("farm", down, speed, canContinue) then return end
	end

	local startFlat = dependencies.NewVector(current.X, 0, current.Z)
	local finishFlat = dependencies.NewVector(hidden.Position.X, 0, hidden.Position.Z)

	if (startFlat - finishFlat).Magnitude > 1 then
		local across = dependencies.NewFrame(hidden.Position.X, travelY, hidden.Position.Z)
		if not mover.Glide("farm", across, speed, canContinue) then return end
	end

	if not mover.Glide("farm", hidden, speed, canContinue) then return end

	farm.LastPos = coin.Position
	local readyAt = dependencies.Maximum(clock() + dependencies.BaseDelay + dependencies.Jitter(), farm.LastCollect + readOption("CoinDelay", 1))
	farm.Status = "Waiting under a coin"

	while clock() < readyAt do
		if not canContinue() then return end
		if mover.Owner ~= "farm" then return end
		dependencies.Wait(0.05)
	end

	local threat = farm.Threat()

	if threat and (threat.Position - coin.Position).Magnitude < readOption("AvoidRadius", 20) then
		farm.Avoid[coin] = clock() + 4
		farm.Status = "Murderer close | skipping coin"
		return
	end

	Farm._touchCoin(dependencies, coin)
end

function Farm._touchCoin(dependencies: FarmStepDependencies, coin: Coin)
	local farm, mover = dependencies.Farm, dependencies.Mover
	local heartbeat = dependencies.Heartbeat
	local countBefore = farm.Count
	farm.Status = "Collecting"

	Farm._beginTouch(dependencies, coin, countBefore)

	local started = dependencies.Clock()
	local collected = false

	while dependencies.Clock() - started < 1 and mover.Owner == "farm" do
		heartbeat:Wait()

		if farm.Count > countBefore then
			collected = true
			break
		end

		if not dependencies.IsCoin(coin) then break end
	end

	if mover.Owner == "farm" then mover.Target = farm.Hidden(coin.Position) end
	farm.Last = coin

	if collected then
		farm.Done[coin] = true
		farm.LastCollect = dependencies.Clock()
		return
	end

	farm.Fails[coin] = (farm.Fails[coin] or 0) + 1
end

function Farm._beginTouch(dependencies: FarmStepDependencies, coin: Coin, countBefore: number)
	local touch = dependencies.Touch

	if not touch then
		dependencies.Mover.Target = dependencies.Farm.TouchCF(coin)
		return
	end

	local farm, character = dependencies.Farm, dependencies.Player.Character

	for _, name in ipairs({ "Head", "HumanoidRootPart" }) do
		local part = character and character:FindFirstChild(name)
		if not part or farm.Count ~= countBefore or not dependencies.IsCoin(coin) then continue end

		pcall(touch, part, coin, 0)
		dependencies.Heartbeat:Wait()
		pcall(touch, part, coin, 1)
	end
end

function Appearance.setBackgroundBlur(library: AcrylicLibrary, isEnabled: boolean)
	library:ToggleAcrylic(isEnabled)
end

function Appearance.fullbright(visuals: any, lighting: any, enabled: any)
	if enabled then
		if visuals.Saved then return end
		local properties = {
			Brightness = lighting.Brightness,
			ClockTime = lighting.ClockTime,
			FogEnd = lighting.FogEnd,
			FogStart = lighting.FogStart,
			GlobalShadows = lighting.GlobalShadows,
			Ambient = lighting.Ambient,
			OutdoorAmbient = lighting.OutdoorAmbient,
		}
		local atmospheres = {}
		for _, child: any in ipairs(lighting:GetChildren() :: any) do
			if child:IsA("Atmosphere") then atmospheres[child] = child.Density end
		end
		visuals.Saved = { Props = properties, Atmos = atmospheres }
		return
	end

	if not visuals.Saved then return end
	for key, value in pairs(visuals.Saved.Props) do
		pcall(function() lighting[key] = value end)
	end
	for atmosphere: any, density in pairs(visuals.Saved.Atmos) do
		pcall(function() atmosphere.Density = density end)
	end
	visuals.Saved = nil
end

function Appearance.updateFullbright(visuals: any, lighting: any, ambient: any)
	if not visuals.Saved then return end
	lighting.Brightness = 2
	lighting.ClockTime = 14
	lighting.FogEnd = 1000000
	lighting.FogStart = 1000000
	lighting.GlobalShadows = false
	lighting.Ambient = ambient
	lighting.OutdoorAmbient = ambient
	for atmosphere: any in pairs(visuals.Saved.Atmos) do
		pcall(function() atmosphere.Density = 0 end)
	end
end

function Appearance.create(lighting: any, ambient: any): (any, () -> ())
	local visuals: any = {}
	function visuals.Fullbright(enabled: any) Appearance.fullbright(visuals, lighting, enabled) end
	return visuals, function() Appearance.updateFullbright(visuals, lighting, ambient) end
end


function Movement.applyGodmode(player, enabled)
	local character = player and player.Character
	if not character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end
	if enabled then
		pcall(function()
			humanoid.MaxHealth = math.huge
			humanoid.Health = math.huge
		end)
	end
end

function Movement.applyInvisibility(player, enabled)
	local character = player and player.Character
	if not character then return end
	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA("BasePart") or part:IsA("Decal") or part:IsA("Texture") then
			pcall(function()
				part.LocalTransparencyModifier = enabled and 1 or 0
			end)
		end
	end
end

function Movement.antiFlingTick(player)
	local character = player and player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	if root.AssemblyLinearVelocity.Magnitude > 250 or root.AssemblyAngularVelocity.Magnitude > 60 then
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
	-- the actual cause of a fling is a collision with someone else's body: make them intangible to us
	for _, other in ipairs(game:GetService("Players"):GetPlayers()) do
		if other ~= player and other.Character then
			for _, part in ipairs(other.Character:GetChildren()) do
				if part:IsA("BasePart") and part.CanCollide then
					part.CanCollide = false
				end
			end
		end
	end
end

function Movement.autoEvadeTick(dependencies)
	local readOption = dependencies.ReadOption
	local readNumber = dependencies.ReadNumber
	if not readOption("AutoEvade", false) then return end
	local murderer = dependencies.Round.Murderer()
	if not murderer then return end
	local _, mRoot = Characters.parts(murderer)
	local localRoot = Characters.localParts(dependencies.Player)
	if not mRoot or not localRoot then return end
	local dist = (mRoot.Position - localRoot.Position).Magnitude
	local radius = readNumber("EvadeRadius", 18)
	if dist < radius then
		local dir = (localRoot.Position - mRoot.Position)
		if dir.Magnitude > 0.1 then
			local escape = localRoot.Position + dir.Unit * 28 + Vector3.new(0, 5, 0)
			localRoot.CFrame = CFrame.new(escape)
		end
	end
end

function Movement.jumpRequest(readOption: (string, boolean) -> any, localParts: () -> (any, any), jumping: () -> any)
	if not readOption("InfJump", false) then return end
	local _, humanoid = localParts()
	if not humanoid then return end
	local changeState = humanoid.ChangeState
	changeState(humanoid, jumping())
end

function Movement.characterAdded(movement: any)
	movement.StopFly()
	movement.NoclipSaved = nil
	movement.NoclipChar = nil
	movement.SpeedSet = false
	movement.JumpSet = false
end

export type ClickTeleportDependencies = {
	ReadOption: (string, boolean) -> any,
	GetBind: (any) -> any,
	Options: any,
	Input: any,
	Player: any,
	LocalParts: () -> (any, ...any),
	MouseButton: () -> any,
	KeyCodes: () -> any,
	NewFrame: (any) -> any,
	Offset: any,
	Zero: any,
}

function Movement.clickTeleport(dependencies: ClickTeleportDependencies, input: any, processed: any)
	if processed or input.UserInputType ~= dependencies.MouseButton() or not dependencies.ReadOption("ClickTp", false) then return end
	local bind = dependencies.GetBind(dependencies.Options.ClickTpKey)
	if not bind or bind.EnumType ~= dependencies.KeyCodes() or not dependencies.Input:IsKeyDown(bind) then return end
	local mouse = dependencies.Player:GetMouse()
	local root = dependencies.LocalParts()
	if root and mouse.Hit then
		root.CFrame = dependencies.NewFrame(mouse.Hit.Position + dependencies.Offset)
		root.AssemblyLinearVelocity = dependencies.Zero
	end
end

function Movement.updateCharacter(localParts: () -> (any, any), readOption: (string, boolean) -> any, readNumber: (string, number) -> any, movement: any)
	local _, humanoid = localParts()
	if not humanoid then return end

	local speedEnabled = readOption("SpeedOn", false)
	if speedEnabled then
		humanoid.WalkSpeed = readNumber("SpeedValue", 24)
		movement.SpeedSet = true
	end
	if not speedEnabled and movement.SpeedSet then
		humanoid.WalkSpeed = 16
		movement.SpeedSet = false
	end

	local jumpEnabled = readOption("JumpOn", false)
	if jumpEnabled then
		humanoid.UseJumpPower = true
		humanoid.JumpPower = readNumber("JumpValue", 70)
		movement.JumpSet = true
	end
	if not jumpEnabled and movement.JumpSet then
		humanoid.JumpPower = 50
		movement.JumpSet = false
	end

	if readOption("Fly", false) and (not movement.Fly or not movement.Fly.Velocity.Parent) then movement.StartFly() end
	if not readOption("Fly", false) and movement.Fly then movement.StopFly() end
end

function Movement.setNoclip(player: any, movement: any, mover: any, enabled: any)
	if enabled then
		local character = player.Character
		if not character then return end
		if movement.NoclipChar ~= character then
			movement.NoclipChar = character
			movement.NoclipSaved = {}
			for _, part: any in ipairs(character:GetDescendants() :: any) do
				if part:IsA("BasePart") then movement.NoclipSaved[part] = part.CanCollide end
			end
		end

		for part: any in pairs(movement.NoclipSaved :: any) do
			if part.Parent then part.CanCollide = false end
		end
		return
	end

	if not movement.NoclipSaved then return end
	if movement.NoclipChar == player.Character and not mover.Conn then
		for part: any, canCollide in pairs(movement.NoclipSaved :: any) do
			if part.Parent then part.CanCollide = canCollide end
		end
	end
	movement.NoclipSaved = nil
	movement.NoclipChar = nil
end

function Movement.noclipFrame(readOption: (string, boolean) -> any, movement: any)
	if readOption("Noclip", false) then movement.SetNoclip(true) end
end

function Movement.cleanFly(movement: any, fly: any)
	if fly.Conn then fly.Conn:Disconnect() end
	pcall(function() fly.Velocity:Destroy() end)
	pcall(function() fly.Gyro:Destroy() end)
	if fly.Humanoid and fly.Humanoid.Parent then fly.Humanoid.PlatformStand = false end
	if movement.Fly == fly then movement.Fly = nil end
end

function Movement.stopFly(movement: any, clean: (any) -> ())
	if movement.Fly then clean(movement.Fly) end
end

export type FlightFrameDependencies = {
	Movement: any,
	Fly: any,
	Root: any,
	Velocity: any,
	Humanoid: any,
	Gyro: any,
	Workspace: any,
	Input: any,
	KeyCodes: any,
	NewVector: (number, number, number) -> any,
	Zero: any,
	Up: any,
	ReadNumber: (string, number) -> any,
	Clean: (any) -> (),
}

function Movement.flyFrame(dependencies: FlightFrameDependencies)
	local movement, fly = dependencies.Movement, dependencies.Fly
	local root, velocity = dependencies.Root, dependencies.Velocity
	if movement.Fly ~= fly or not root.Parent or not velocity.Parent then
		dependencies.Clean(fly)
		return
	end

	local camera = dependencies.Workspace.CurrentCamera
	local look = camera.CFrame.LookVector
	local right = camera.CFrame.RightVector
	local flatLook = dependencies.NewVector(look.X, 0, look.Z)
	local flatRight = dependencies.NewVector(right.X, 0, right.Z)
	local forward = if flatLook.Magnitude > 0 then flatLook.Unit else dependencies.Zero
	local side = if flatRight.Magnitude > 0 then flatRight.Unit else dependencies.Zero
	local move = dependencies.Humanoid.MoveDirection
	local direction = look * move:Dot(forward) + right * move:Dot(side)

	local input, keys = dependencies.Input, dependencies.KeyCodes
	if not input:GetFocusedTextBox() then
		if input:IsKeyDown(keys.Space) or input:IsKeyDown(keys.E) then direction += dependencies.Up end
		if input:IsKeyDown(keys.Q) then direction -= dependencies.Up end
	end
	if direction.Magnitude > 1 then direction = direction.Unit end

	velocity.Velocity = direction * dependencies.ReadNumber("FlySpeed", 60)
	dependencies.Gyro.CFrame = camera.CFrame
	dependencies.Humanoid.PlatformStand = true
end

function Movement.startFly(movement: any, localParts: () -> (any, any), newInstance: (string) -> any, runService: any, force: any, zero: any, onFrame: (any, any, any, any, any) -> ())
	movement.StopFly()
	local root, humanoid = localParts()
	if not root or not humanoid then return end

	local velocity = newInstance("BodyVelocity")
	velocity.MaxForce = force
	velocity.Velocity = zero
	velocity.Parent = root

	local gyro = newInstance("BodyGyro")
	gyro.MaxTorque = force
	gyro.P = 90000
	gyro.CFrame = root.CFrame
	gyro.Parent = root

	local fly: any = { Velocity = velocity, Gyro = gyro, Humanoid = humanoid }
	movement.Fly = fly
	humanoid.PlatformStand = true
	fly.Conn = runService.RenderStepped:Connect(function() onFrame(fly, root, velocity, humanoid, gyro) end)
end

export type CharacterMovementDependencies = {
	Player: any,
	Mover: any,
	LocalParts: () -> (any, any),
	NewInstance: (string) -> any,
	RunService: any,
	Workspace: any,
	Input: any,
	KeyCodes: any,
	NewVector: (number, number, number) -> any,
	Force: any,
	Zero: any,
	Up: any,
	ReadOption: (string, boolean) -> any,
	ReadNumber: (string, number) -> any,
}

function Movement.createCharacter(dependencies: CharacterMovementDependencies): (any, () -> ())
	local movement: any = { SpeedSet = false, JumpSet = false }
	local function clean(fly: any) Movement.cleanFly(movement, fly) end

	function movement.StopFly() Movement.stopFly(movement, clean) end
	function movement.SetNoclip(enabled: any) Movement.setNoclip(dependencies.Player, movement, dependencies.Mover, enabled) end
	function movement.StartFly()
		Movement.startFly(movement, dependencies.LocalParts, dependencies.NewInstance, dependencies.RunService, dependencies.Force, dependencies.Zero, function(fly, root, velocity, humanoid, gyro)
			Movement.flyFrame({
				Movement = movement, Fly = fly, Root = root, Velocity = velocity, Humanoid = humanoid, Gyro = gyro,
				Workspace = dependencies.Workspace, Input = dependencies.Input, KeyCodes = dependencies.KeyCodes,
				NewVector = dependencies.NewVector, Zero = dependencies.Zero, Up = dependencies.Up,
				ReadNumber = dependencies.ReadNumber, Clean = clean,
			})
		end)
	end


	return movement, function()
		if dependencies.Mover and dependencies.Mover.Flinging then return end
		Movement.updateCharacter(dependencies.LocalParts, dependencies.ReadOption, dependencies.ReadNumber, movement)
	end
end

function Movement.create(dependencies: MoverDependencies): Mover
	local mover = {} :: Mover
	local heldMover = mover :: HeldMover
	local movementMover = mover :: MovementState
	local currentMover = mover :: { Target: unknown }
	local frame: FrameDependencies = { Player = dependencies.Player, Mover = heldMover, TypeOf = dependencies.TypeOf, ZeroVelocity = dependencies.ZeroVelocity }
	local stop: StopDependencies = { Player = dependencies.Player, Mover = heldMover, ZeroVelocity = dependencies.ZeroVelocity }
	local current: CurrentDependencies = { Mover = currentMover, CharacterParts = dependencies.CharacterParts, TypeOf = dependencies.TypeOf }
	local hold: HoldDependencies = {
		Player = dependencies.Player,
		Mover = heldMover,
		Heartbeat = dependencies.Heartbeat :: HoldSignal,
		OnFrame = function() Movement.onFrame(frame) end,
	}
	local movement: MovementDependencies = {
		Mover = movementMover,
		CharacterParts = dependencies.CharacterParts,
		Maximum = dependencies.Maximum,
		Clock = dependencies.Clock,
		IsAlive = dependencies.IsAlive,
		Minimum = dependencies.Minimum,
		Heartbeat = dependencies.Heartbeat :: Heartbeat,
	}

	function mover.Stop(destination) Movement.stop(stop, destination) end
	function mover.Hold(owner, target) return Movement.hold(hold, owner, target) end
	function mover.Current() return Movement.current(current) end
	function mover.Release(owner, destination) Movement.release(mover, owner, destination) end
	function mover.Glide(owner, goal, speed, canContinue)
		return Movement.glide(movement, owner, goal, speed, canContinue)
	end

	return mover
end

function Application.createAutomation(dependencies: any): any
	local function localParts() return Characters.localParts(dependencies.Player) end
	local mover = Movement.create({
		Player = dependencies.Player,
		Heartbeat = dependencies.Heartbeat,
		CharacterParts = localParts :: any,
		Maximum = math.max,
		Clock = dependencies.Clock,
		IsAlive = dependencies.IsRunning,
		Minimum = math.min,
		TypeOf = dependencies.TypeOf,
		ZeroVelocity = dependencies.Zero,
	})
	local locations = Farm.createLocations({
		Round = dependencies.Round,
		Workspace = dependencies.Workspace,
		Player = dependencies.Player,
		Parameters = dependencies.GroundParameters,
		NewVector = dependencies.NewVector,
		NewFrame = dependencies.NewFrame,
	})
	local farm = Farm.create({
		Round = dependencies.Round,
		Player = dependencies.Player,
		Mover = mover,
		QuestWants = dependencies.Quest.Wants,
		CharacterParts = localParts :: any,
		PlayerCharacterParts = Characters.parts :: any,
		GroundAt = locations.GroundAt,
		SpawnPoint = locations.SpawnPoint,
		Fallback = locations.LobbySpawn,
		NewVector = dependencies.NewVector,
		NewFrameAt = dependencies.NewFrame,
		NewFrame = dependencies.NewFrame,
		ReadNumber = dependencies.ReadNumber,
		ReadBoolean = dependencies.ReadOption,
		ReadString = dependencies.ReadOption,
		IsAlive = dependencies.IsRunning,
		IsCoin = Farm.isCoin :: any,
		Minimum = math.min,
		Maximum = math.max,
		Clock = dependencies.Clock,
		BaseDelay = 0.35,
		Jitter = dependencies.Ping,
		Touch = dependencies.Touch,
		Heartbeat = dependencies.Heartbeat,
		Wait = dependencies.Wait,
		Players = dependencies.Players,
		Parameters = dependencies.ExposureParameters,
		Workspace = dependencies.Workspace,
		RayDirection = dependencies.NewVector(0, -7, 0),
	})
	return { Mover = mover, Farm = farm, Locations = locations }
end

function Application.createControllers(dependencies: any): any
	local function localParts() return Characters.localParts(dependencies.Player) end
	local movement, movementStep = Movement.createCharacter({
		Player = dependencies.Player,
		Mover = dependencies.Mover,
		LocalParts = localParts,
		NewInstance = dependencies.NewInstance,
		RunService = dependencies.RunService,
		Workspace = dependencies.Workspace,
		Input = dependencies.Input,
		KeyCodes = dependencies.KeyCodes,
		NewVector = dependencies.NewVector,
		Force = dependencies.NewVector(8999999488, 8999999488, 8999999488),
		Zero = dependencies.Zero,
		Up = dependencies.NewVector(0, 1, 0),
		ReadOption = dependencies.ReadOption,
		ReadNumber = dependencies.ReadNumber,
	})
	local combat = Combat.create({
		Round = dependencies.Round,
		Players = dependencies.Players,
		Player = dependencies.Player,
		CharacterParts = Characters.parts :: any,
		LocalParts = localParts,
		Mover = dependencies.Mover,
		ReadOption = dependencies.ReadOption,
		ReadNumber = dependencies.ReadNumber,
		IsRunning = dependencies.IsRunning,
		Clock = dependencies.Clock,
		Ping = dependencies.Ping,
		Maximum = math.max,
		Wait = dependencies.Wait,
		Sample = dependencies.Ping,
		Stats = dependencies.Stats,
		NewFrame = dependencies.NewFrame,
		NewFrameAt = dependencies.NewFrame,
		NewVector = dependencies.NewVector,
		NewZeroVector = function() return dependencies.NewVector() end,
		LookAt = dependencies.LookAt,
		Workspace = dependencies.Workspace,
		VisibilityParameters = dependencies.GroundParameters,
		Log = dependencies.Log,
	})
	local hooks = Hooks.create({
		Service = dependencies.Weapons,
		Cache = dependencies.HookCache,
		Player = dependencies.Player,
		ReadOption = dependencies.ReadOption,
		CharacterParts = Characters.parts :: any,
		Round = dependencies.Round,
		Combat = combat,
		Ping = dependencies.Ping,
		NewFrame = dependencies.NewFrame,
	})
	return { Movement = movement, MovementStep = movementStep, Combat = combat, Hooks = hooks }
end

function Application.createVisuals(dependencies: any): any
	local function localParts() return Characters.localParts(dependencies.Player) end
	local palette = Esp.palette(dependencies.NewColor)
	local folder = Esp.createFolder(dependencies.NewInstance, dependencies.CoreGui)
	local hasDrawing = Esp.hasDrawing(dependencies.Drawing)
	local white = dependencies.NewColor(1, 1, 1)
	local esp = Esp.create({
		Folder = folder,
		Entry = {
			NewInstance = dependencies.NewInstance,
			NewDrawing = if hasDrawing then dependencies.Drawing.new else nil,
			HasDrawing = hasDrawing,
			DepthMode = dependencies.DepthMode,
			BillboardSize = dependencies.NewUDim2(0, 200, 0, 40),
			Offset = dependencies.NewVector(0, 2.5999999046325684, 0),
			LabelSize = dependencies.NewUDim2(1, 0, 1, 0),
			Font = dependencies.Font,
			White = white,
		},
		Options = dependencies.Options,
		Palette = palette,
		White = white,
		TypeOf = dependencies.TypeOf,
		ReadOption = dependencies.ReadOption,
		ReadNumber = dependencies.ReadNumber,
		Select = Config.selection,
		LocalParts = localParts,
		Players = dependencies.Players,
		Player = dependencies.Player,
		Round = dependencies.Round,
		CharacterParts = Characters.parts :: any,
		Floor = math.floor,
		ObjectPosition = Inventory.position,
		Workspace = dependencies.Workspace,
		NewVector2 = dependencies.NewVector2,
	})
	local visuals, visualsStep = Appearance.create(dependencies.Lighting, dependencies.NewColor(0.6980392336845398, 0.6980392336845398, 0.6980392336845398))
	local settings = Settings.create({
		Lighting = dependencies.Lighting,
		Workspace = dependencies.Workspace,
		Visuals = visuals,
		RunService = dependencies.RunService,
		SetFpsCap = dependencies.SetFpsCap,
		Throttle = dependencies.Throttle,
		GetSettings = dependencies.GetSettings,
		LowestQuality = dependencies.LowestQuality,
	})
	return { Esp = esp, Visuals = visuals, VisualsStep = visualsStep, Settings = settings }
end

function Application.createSupport(dependencies: any): any
	local function localParts() return Characters.localParts(dependencies.Player) end
	local popups = Popups.create(dependencies.Player, dependencies.GetConnections, dependencies.FireSignal)
	local spectate = Spectate.create(dependencies.Workspace, Characters.parts :: any, localParts)
	local server = Server.create({
		Game = dependencies.Game,
		Http = dependencies.Http,
		Players = dependencies.Players,
		Teleport = dependencies.Teleport,
		Player = dependencies.Player,
		Minimum = math.min,
		Random = dependencies.Random,
	})
	local webhook, webhookStep = Webhook.create({
		ReadOption = dependencies.ReadOption,
		Player = dependencies.Player,
		DateTime = dependencies.DateTime,
		Http = dependencies.Http,
		Request = dependencies.Request,
		Clock = dependencies.Clock,
		Log = dependencies.Log,
	})
	local paths = Config.paths()
	local config = Config.create({
		Options = dependencies.Options,
		Http = dependencies.Http,
		Paths = paths,
		ReadOption = dependencies.ReadOption,
		TypeOf = dependencies.TypeOf,
		KeyCodes = dependencies.KeyCodes,
		FromHex = dependencies.FromHex,
		Clamp = math.clamp,
		Throttle = dependencies.Throttle,
		IsFolder = dependencies.IsFolder,
		MakeFolder = dependencies.MakeFolder,
		WriteFile = dependencies.WriteFile,
		ListFiles = dependencies.ListFiles,
	})
	local function candy() return Webhook.candy(dependencies.Event) end
	local function fields()
		return Webhook.summaryFields(Event.formatNumber, dependencies.Stats, candy, math.max, function(seconds)
			return Webhook.duration(seconds, math.max, math.floor)
		end, dependencies.Time)
	end
	local function decorate(embed: any) return Webhook.decorate(dependencies.ReadOption, dependencies.Player, webhook, embed) end
	local function summary(forced: any) return Webhook.summary(webhook, fields, decorate, forced) end
	return {
		Popups = popups, Spectate = spectate, Server = server, Webhook = webhook, WebhookStep = webhookStep,
		Paths = paths, Config = config, Candy = candy, Fields = fields, Decorate = decorate, Summary = summary,
	}
end

function Movement.hold(dependencies: HoldDependencies, owner: string, target: unknown): boolean
	local character = dependencies.Player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")

	if not root then
		return false
	end

	local mover = dependencies.Mover

	if mover.Conn and mover.Char ~= character then
		mover.Stop()
	end

	mover.Owner = owner
	mover.Target = target

	if not mover.Conn then
		mover.Char = character
		mover.Saved = {}

		for _, part in ipairs((character :: HeldCharacter):GetDescendants()) do
			if part:IsA("BasePart") then
				(mover.Saved :: { [CollisionPart]: boolean })[part] = part.CanCollide
			end
		end

		mover.Conn = dependencies.Heartbeat:Connect(dependencies.OnFrame)
	end

	dependencies.OnFrame()
	return true
end

function Movement.onFrame(dependencies: FrameDependencies)
	local mover = dependencies.Mover
	local character = mover.Char
	local root = character and character:FindFirstChild("HumanoidRootPart")

	if not root or character ~= dependencies.Player.Character then
		mover.Stop()
		return
	end

	local target = mover.Target

	if type(target) == "function" then
		local ok, value = pcall(target :: () -> unknown)
		target = if ok then value else nil
	end

	if dependencies.TypeOf(target) ~= "CFrame" then
		return
	end

	for part in pairs(mover.Saved :: { [CollisionPart]: boolean }) do
		if part.Parent then
			part.CanCollide = false
		end
	end

	root.CFrame = target
	root.AssemblyLinearVelocity = dependencies.ZeroVelocity
	root.AssemblyAngularVelocity = dependencies.ZeroVelocity
end

function Movement.stop(dependencies: StopDependencies, destination: unknown?)
	local mover = dependencies.Mover

	if mover.Conn then
		(mover.Conn :: HoldConnection):Disconnect()
		mover.Conn = nil
	end

	local character = mover.Char
	local root = character and character:FindFirstChild("HumanoidRootPart")

	if root and destination and dependencies.Player.Character == character then
		root.CFrame = destination
		root.AssemblyLinearVelocity = dependencies.ZeroVelocity
	end

	if mover.Saved then
		for part, canCollide in pairs(mover.Saved :: { [CollisionPart]: boolean }) do
			if part.Parent then
				part.CanCollide = canCollide
			end
		end
	end

	mover.Saved = nil
	mover.Char = nil
	mover.Owner = nil
	mover.Target = nil
end

function Movement.release(mover: { Owner: string?, Stop: (unknown?) -> () }, owner: string, destination: unknown?)
	if mover.Owner ~= owner then
		return
	end

	mover.Stop(destination)
end

function Movement.current(dependencies: CurrentDependencies): MoveFrame?
	local target = dependencies.Mover.Target

	if type(target) == "function" then
		local ok, value = pcall(target :: () -> unknown)
		target = if ok then value else nil
	end

	if dependencies.TypeOf(target) == "CFrame" then
		return target :: MoveFrame
	end

	local root = dependencies.CharacterParts()
	return root and root.CFrame or nil
end

function Movement.glide(
	dependencies: MovementDependencies,
	owner: string,
	goal: MoveFrame,
	speed: number,
	canContinue: (() -> boolean)?
): boolean
	local mover = dependencies.Mover
	local start = mover.Owner == owner and mover.Current()

	if not start then
		local root = dependencies.CharacterParts()
		if not root then return false end
		start = root.CFrame
	end

	local startFrame = start :: MoveFrame
	local distance = (goal.Position - startFrame.Position).Magnitude
	local duration = distance / dependencies.Maximum(speed, 1)

	if not mover.Hold(owner, startFrame) then
		return false
	end

	local started = dependencies.Clock()

	while true do
		if not dependencies.IsAlive() then return false end
		if mover.Owner ~= owner then return false end
		if not mover.Conn then return false end
		if canContinue and not canContinue() then return false end

		local alpha = 1

		if duration > 0 then
			alpha = dependencies.Minimum((dependencies.Clock() - started) / duration, 1)
		end

		mover.Target = startFrame:Lerp(goal, alpha)

		if alpha >= 1 then
			return true
		end

		dependencies.Heartbeat:Wait()
	end
end

export type InterfaceDependencies = {
	Library: any,
	Callbacks: { [string]: (...any) -> ...any },
	OnWindow: ((any) -> ())?,
	PlayerOptions: (() -> { any })?,
	ConfigOptions: (() -> { string })?,
	Throttle: (() -> ())?,
	DeferSettings: boolean?,
	NewColor3: (number, number, number) -> any,
	NewVector2: (number, number) -> any,
	NewUDim2: (number, number, number, number) -> any,
	MenuKey: any,
}

local function buildOverviewInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Overview"]:Left("Session")
	controls["_CoinsCard"] = section:CreateStat("_CoinsCard", { Icon = "coins", Title = "Coins", Value = "0" })
	controls["_CandyCard"] = section:CreateStat("_CandyCard", { Icon = "candy", Title = "Candy", Value = "..." })
	controls["_RoundsCard"] = section:CreateStat("_RoundsCard", { Icon = "repeat", Title = "Rounds", Value = "0" })
	controls["_KillsCard"] = section:CreateStat("_KillsCard", { Icon = "swords", Title = "Kills", Value = "0" })
	controls["Overview/Session/Welcome"] = section:CreateCallout({
		Content = "Apex Hub is ready. Farm, combat, visuals and movement live in the side tabs. Use search at the top to jump to any setting.",
		Style = "Info",
		Title = "Welcome",
	})

	section = tabs["Overview"]:Right("Live status")
	controls["Overview/Round/Current round"] = section:CreateParagraph({ Content = "Loading...", Title = "Round" })
	controls["Overview/Round/Coin farm"] = section:CreateParagraph({ Content = "Off", Title = "Coin farm" })
	controls["Overview/Round/Quick actions"] = section:CreateCallout({
		Content = "Jump straight into the tools you use most.",
		Style = "Info",
		Title = "Quick actions",
	})
	controls["Overview/Round/Open Coin Farm"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Open Coin Farm"]), Title = "Open Coin Farm" })
	controls["Overview/Round/Open Combat"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Open Combat"]), Title = "Open Combat" })
end

local function buildCoinFarmInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Coin Farm"]:Left("Auto Collect")
	controls["Coin Farm/Auto Collect/Status"] = section:CreateParagraph({ Content = "Loading...", Title = "Status" })
	controls["AutoCoins"] = section:CreateToggle("AutoCoins", {
		Default = false,
		Description = "Stays hidden under the map and grabs coins from below",
		Title = "Auto Collect Coins",
	})
	controls["CoinDelay"] = section:CreateSlider("CoinDelay", {
		Default = 1,
		Description = "Going faster than 1 coin per second can get you kicked",
		Max = 5,
		Min = 1,
		Rounding = 1,
		Title = "Seconds Per Coin",
	})
	controls["TravelSpeed"] = section:CreateSlider("TravelSpeed", {
		Default = 30,
		Description = "Studs per second while moving under the map",
		Max = 60,
		Min = 15,
		Rounding = 0,
		Title = "Travel Speed",
	})
	controls["HideDepth"] = section:CreateSlider("HideDepth", {
		Default = 8,
		Description = "How far under the floor you stay",
		Max = 15,
		Min = 6,
		Rounding = 0,
		Title = "Hide Depth",
	})
	controls["BagFullAction"] = section:CreateDropdown("BagFullAction", {
		AllowNull = false,
		Default = "Stay Hidden",
		Searchable = true,
		Title = "When Bag Is Full",
		Values = { "Stay Hidden", "Surface", "Reset Character" },
	})

	section = tabs["Coin Farm"]:Right("Safety")
	controls["AvoidMurderer"] = section:CreateToggle("AvoidMurderer", { Default = true, Description = "Skips coins close to the murderer", Title = "Avoid Murderer" })
	controls["AvoidRadius"] = section:CreateSlider("AvoidRadius", { Default = 20, Max = 60, Min = 8, Rounding = 0, Title = "Avoid Radius" })
	controls["SkipUpperCoins"] = section:CreateToggle("SkipUpperCoins", {
		Default = true,
		Description = "Skips coins where the hiding spot would be inside a room below",
		Title = "Skip Upper Floor Coins",
	})
	controls["Coin Farm/Safety/How it works"] = section:CreateCallout({
		Content = "Stays under the map, collects from below, then surfaces when you turn it off. Safer than walking on top of the map.",
		Style = "Info",
		Title = "How it works",
	})
end

local function buildCombatInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Combat"]:Left("Murderer tools")
	controls["Combat/Murderer/Round"] = section:CreateParagraph({ Content = "Loading...", Title = "Round" })
	controls["Combat/Murderer/Kill Everyone"] = section:CreateButton({
		Callback = assert(dependencies.Callbacks["Kill Everyone"]),
		Description = "Teleports to each player and stabs them",
		Title = "Kill Everyone",
	})
	controls["AutoKillAll"] = section:CreateToggle("AutoKillAll", { Default = false, Title = "Auto Kill Everyone" })
	controls["KillAllDelay"] = section:CreateSlider("KillAllDelay", {
		Default = 3,
		Description = "Seconds between kill rounds",
		Max = 15,
		Min = 1,
		Rounding = 0,
		Title = "Auto Kill Interval",
	})
	controls["SheriffFirst"] = section:CreateToggle("SheriffFirst", { Default = true, Description = "Kill the gun holder before anyone else", Title = "Sheriff First" })
	controls["AutoKillSheriff"] = section:CreateToggle("AutoKillSheriff", {
		Default = false,
		Description = "Goes for the sheriff or hero as soon as they have the gun",
		Title = "Auto Kill Sheriff",
	})
	controls["KillAura"] = section:CreateToggle("KillAura", { Default = false, Description = "Stabs players that come close, no teleport", Title = "Kill Aura" })
	controls["KillAuraRange"] = section:CreateSlider("KillAuraRange", { Default = 12, Max = 20, Min = 5, Rounding = 0, Title = "Kill Aura Range" })
	controls["Combat/Murderer/Throw Knife At Sheriff"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Throw Knife At Sheriff"]), Title = "Throw Knife At Sheriff" })
	controls["KnifeSilentAim"] = section:CreateToggle("KnifeSilentAim", { Default = false, Description = "Your knife throws go to the target", Title = "Knife Silent Aim" })
	controls["KnifeAimSheriff"] = section:CreateToggle("KnifeAimSheriff", { Default = true, Title = "Aim At Sheriff First" })

	section = tabs["Combat"]:Right("Sheriff tools")
	controls["Combat/Sheriff/Shoot Murderer"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Shoot Murderer"]), Title = "Shoot Murderer" })
	controls["AutoShoot"] = section:CreateToggle("AutoShoot", {
		Default = false,
		Description = "Fires when you hold the gun and have a clear shot",
		Title = "Auto Shoot Murderer",
	})
	controls["ShootTeleport"] = section:CreateToggle("ShootTeleport", {
		Default = false,
		Description = "Auto shoot moves you next to the murderer when a wall is in the way",
		Title = "Teleport For A Clear Shot",
	})
	controls["ShootCooldown"] = section:CreateSlider("ShootCooldown", {
		Default = 15,
		Description = "In tenths of a second",
		Max = 40,
		Min = 5,
		Rounding = 0,
		Title = "Auto Shoot Cooldown",
	})
	controls["ShootRange"] = section:CreateSlider("ShootRange", { Default = 120, Max = 300, Min = 30, Rounding = 0, Title = "Max Shot Distance" })
	controls["GunSilentAim"] = section:CreateToggle("GunSilentAim", { Default = false, Description = "Your shots go to the murderer", Title = "Gun Silent Aim" })
	controls["GunPrediction"] = section:CreateSlider("GunPrediction", {
		Default = 10,
		Description = "Leads moving targets, in hundredths of a second",
		Max = 40,
		Min = 0,
		Rounding = 0,
		Title = "Shot Prediction",
	})

	section = tabs["Combat"]:Right("Gun pickup")
	controls["Combat/Dropped Gun/Grab Gun"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Grab Gun"]), Title = "Grab Gun" })
	controls["AutoGrabGun"] = section:CreateToggle("AutoGrabGun", { Default = false, Description = "Picks up the gun when the sheriff dies", Title = "Auto Grab Gun" })
	controls["GrabSafeRadius"] = section:CreateSlider("GrabSafeRadius", {
		Default = 15,
		Description = "Waits if the murderer is this close to the gun",
		Max = 50,
		Min = 0,
		Rounding = 0,
		Title = "Grab Safe Radius",
	})
	controls["AutoReturnGun"] = section:CreateToggle("AutoReturnGun", {
		Default = false,
		Description = "Returns to a safe spot after grabbing the gun",
		Title = "Auto Return After Grab",
	})

	section = tabs["Combat"]:Right("Fling & hitbox")
	controls["Combat/Fling/Fling Murderer"] = section:CreateButton({
		Callback = (dependencies.Callbacks["Fling Murderer"] or function() end),
		Title = "Fling Murderer",
	})

	controls["Combat/Fling/Fling Sheriff"] = section:CreateButton({
		Callback = (dependencies.Callbacks["Fling Sheriff"] or function() end),
		Title = "Fling Sheriff",
	})
	controls["Combat/Fling/Fling All"] = section:CreateButton({
		Callback = (dependencies.Callbacks["Fling All"] or function() end),
		Title = "Fling All",
	})
	controls["Combat/Fling/Fling Selected"] = section:CreateButton({
		Callback = (dependencies.Callbacks["Fling Selected"] or function() end),
		Title = "Fling Selected Player",
	})
	controls["FlingPower"] = section:CreateSlider("FlingPower", {
		Default = 180,
		Max = 400,
		Min = 80,
		Rounding = 0,
		Title = "Fling Power",
	})
	controls["AutoFlingSheriff"] = section:CreateToggle("AutoFlingSheriff", {
		Default = false,
		Description = "Keeps flinging the sheriff or hero until they are gone",
		Title = "Auto Fling Sheriff",
	})
	controls["AutoFlingMurderer"] = section:CreateToggle("AutoFlingMurderer", {
		Default = false,
		Description = "Keeps flinging the murderer until they are gone",
		Title = "Auto Fling Murderer",
	})
	controls["HitboxExpand"] = section:CreateToggle("HitboxExpand", {
		Default = false,
		Title = "Hitbox Expander",
	})
	controls["HitboxSize"] = section:CreateSlider("HitboxSize", {
		Default = 6,
		Max = 15,
		Min = 2,
		Rounding = 0,
		Title = "Hitbox Size",
	})
	controls["Triggerbot"] = section:CreateToggle("Triggerbot", {
		Default = false,
		Description = "Fires as soon as the murderer is on screen",
		Title = "Triggerbot",
	})
end

local function buildVisualsInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Visuals"]:Left("Players")
	controls["EspOn"] = section:CreateToggle("EspOn", { Default = false, Title = "Player ESP" })
	controls["EspRoles"] = section:CreateDropdown("EspRoles", {
		Default = { "Murderer", "Sheriff", "Hero", "Innocent" },
		Multi = true,
		Searchable = true,
		Title = "Show Roles",
		Values = { "Murderer", "Sheriff", "Hero", "Innocent" },
	})
	controls["EspHighlight"] = section:CreateToggle("EspHighlight", { Default = true, Title = "Highlights" })
	controls["EspNames"] = section:CreateToggle("EspNames", { Default = true, Title = "Names And Roles" })
	controls["EspDistance"] = section:CreateToggle("EspDistance", { Default = true, Title = "Show Distance" })
	controls["EspFill"] = section:CreateSlider("EspFill", {
		Default = 6,
		Description = "0 is solid, 10 is outline only",
		Max = 10,
		Min = 0,
		Rounding = 0,
		Title = "Highlight Fill",
	})
	controls["EspGun"] = section:CreateToggle("EspGun", { Default = true, Title = "Dropped Gun ESP" })
	controls["EspTracers"] = section:CreateToggle("EspTracers", { Default = false, Title = "Tracers" })
	controls["MurdererTracerStrong"] = section:CreateToggle("MurdererTracerStrong", {
		Default = true,
		Title = "Strong Murderer Tracer",
	})
	controls["EspCoins"] = section:CreateToggle("EspCoins", { Default = false, Title = "Coin ESP" })
	controls["EspTraps"] = section:CreateToggle("EspTraps", {
		Default = false,
		Description = "Best-effort map traps",
		Title = "Trap ESP",
	})

	section = tabs["Visuals"]:Right("Role colors")
	controls["ColorMurderer"] = section:CreateColorpicker("ColorMurderer", { Default = dependencies.NewColor3(1, 0.23529411852359772, 0.23529411852359772), Title = "Murderer" })
	controls["ColorSheriff"] = section:CreateColorpicker("ColorSheriff", { Default = dependencies.NewColor3(0.23529411852359772, 0.5490196347236633, 1), Title = "Sheriff" })
	controls["ColorHero"] = section:CreateColorpicker("ColorHero", { Default = dependencies.NewColor3(1, 0.8039215803146362, 0.23529411852359772), Title = "Hero And Gun" })
	controls["ColorInnocent"] = section:CreateColorpicker("ColorInnocent", {
		Default = dependencies.NewColor3(0.3137255012989044, 0.9019607901573181, 0.47058823704719543),
		Title = "Innocent",
	})

	section = tabs["Visuals"]:Right("Alerts")
	controls["AnnounceRoles"] = section:CreateToggle("AnnounceRoles", { Default = true, Title = "Show Roles At Round Start" })
	controls["AnnounceGun"] = section:CreateToggle("AnnounceGun", { Default = true, Title = "Alert When Gun Drops" })

	section = tabs["Visuals"]:Right("World & light")
	controls["Fullbright"] = section:CreateToggle("Fullbright", {
		Callback = assert(dependencies.Callbacks["Fullbright"]),
		Default = false,
		Description = "Bright map with no fog",
		Title = "Fullbright",
	})
end

local function buildMovementInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Movement"]:Left("Speed & jump")
	controls["SpeedOn"] = section:CreateToggle("SpeedOn", { Default = false, Title = "Custom Walk Speed" })
	controls["SpeedValue"] = section:CreateSlider("SpeedValue", { Default = 24, Max = 100, Min = 16, Rounding = 0, Title = "Walk Speed" })
	controls["JumpOn"] = section:CreateToggle("JumpOn", { Default = false, Title = "Custom Jump Power" })
	controls["JumpValue"] = section:CreateSlider("JumpValue", { Default = 70, Max = 200, Min = 50, Rounding = 0, Title = "Jump Power" })
	controls["InfJump"] = section:CreateToggle("InfJump", { Default = false, Title = "Infinite Jump" })

	section = tabs["Movement"]:Left("Protection")
	controls["Godmode"] = section:CreateToggle("Godmode", {
		Default = false,
		Description = "Client health lock (mitigation, not absolute)",
		Title = "Godmode / Anti-Kill",
	})
	controls["AntiFling"] = section:CreateToggle("AntiFling", { Default = false, Title = "Anti-Fling" })
	controls["Invisibility"] = section:CreateToggle("Invisibility", {
		Default = false,
		Description = "Client-side only",
		Title = "Invisibility",
	})
	controls["AutoEvade"] = section:CreateToggle("AutoEvade", { Default = false, Title = "Auto Evade Murderer" })
	controls["EvadeRadius"] = section:CreateSlider("EvadeRadius", {
		Default = 18,
		Max = 40,
		Min = 8,
		Rounding = 0,
		Title = "Evade Radius",
	})

	section = tabs["Movement"]:Left("Fly & noclip")
	controls["Fly"] = section:CreateToggle("Fly", {
		Default = false,
		Description = "Move with your normal controls, Space or E to go up, Q to go down",
		Title = "Fly",
	})
	controls["FlySpeed"] = section:CreateSlider("FlySpeed", { Default = 60, Max = 200, Min = 10, Rounding = 0, Title = "Fly Speed" })
	controls["FlyKey"] = section:CreateKeybind("FlyKey", { Callback = assert(dependencies.Callbacks["FlyKey"]), Default = "F", Mode = "Toggle", Title = "Fly Key" })
	controls["Noclip"] = section:CreateToggle("Noclip", { Callback = assert(dependencies.Callbacks["Noclip"]), Default = false, Title = "Noclip" })
	controls["NoclipKey"] = section:CreateKeybind("NoclipKey", {
		Callback = assert(dependencies.Callbacks["NoclipKey"]),
		Default = "N",
		Mode = "Toggle",
		Title = "Noclip Key",
	})
	controls["ClickTp"] = section:CreateToggle("ClickTp", { Default = false, Description = "Hold the key below and click to teleport", Title = "Click Teleport" })
	controls["ClickTpKey"] = section:CreateKeybind("ClickTpKey", { Default = "LeftAlt", Mode = "Hold", Title = "Click Teleport Key" })

	section = tabs["Movement"]:Right("Teleports")
	controls["Movement/Teleport/To Lobby"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["To Lobby"]), Title = "To Lobby" })
	controls["Movement/Teleport/To Map"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["To Map"]), Title = "To Map" })
	controls["Movement/Teleport/To Murderer"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["To Murderer"]), Title = "To Murderer" })
	controls["Movement/Teleport/To Sheriff"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["To Sheriff"]), Title = "To Sheriff" })
	controls["Movement/Teleport/To Dropped Gun"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["To Dropped Gun"]), Title = "To Dropped Gun" })
	controls["_TpPlayer"] = section:CreateDropdown("_TpPlayer", { Searchable = true, Title = "Player", Values = if dependencies.PlayerOptions then dependencies.PlayerOptions() else {} })
	controls["Movement/Teleport/Teleport To Player"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Teleport To Player"]), Title = "Teleport To Player" })
end

local function buildEventInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Event"]:Left("Status")
	controls["Event/Status/Event"] = section:CreateParagraph({ Content = "Loading...", Title = "Event" })
	controls["Event/Status/Candy"] = section:CreateCallout({
		Content = "Candy drops in rounds are picked up by Auto Collect Coins in the Coin Farm tab.",
		Style = "Info",
		Title = "Candy",
	})

	section = tabs["Event"]:Left("Battle Pass")
	controls["AutoClaimPass"] = section:CreateToggle("AutoClaimPass", { Default = false, Description = "Claims every unlocked battle pass tier", Title = "Auto Claim Rewards" })
	controls["Event/Battle Pass/Claim Rewards Now"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Claim Rewards Now"]), Title = "Claim Rewards Now" })
	controls["AutoBuyTiers"] = section:CreateToggle("AutoBuyTiers", { Default = false, Description = "Spends candy on battle pass tiers", Title = "Auto Buy Tiers" })
	controls["AutoBuyFinal"] = section:CreateToggle("AutoBuyFinal", {
		Default = false,
		Description = "Buys the final reward again whenever you can afford it",
		Title = "Auto Buy Final Reward",
	})
	controls["KeepCandy"] = section:CreateSlider("KeepCandy", {
		Default = 0,
		Description = "Never spend below this amount",
		Max = 100000,
		Min = 0,
		Rounding = 0,
		Title = "Keep Candy",
	})

	section = tabs["Event"]:Right("Pop Ups")
	controls["AutoClaimPopups"] = section:CreateToggle("AutoClaimPopups", {
		Default = false,
		Description = "Closes reward pop ups like Candies x110 by pressing Claim for you",
		Title = "Auto Claim Pop Ups",
	})
	controls["Event/Pop Ups/Claim Pop Ups Now"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Claim Pop Ups Now"]), Title = "Claim Pop Ups Now" })

	section = tabs["Event"]:Right("Crafting")
	controls["AutoCraft"] = section:CreateToggle("AutoCraft", { Default = false, Description = "Crafts event recipes once you own every ingredient", Title = "Auto Craft" })

	section = tabs["Event"]:Right("Quests")
	controls["AutoQuest"] = section:CreateToggle("AutoQuest", {
		Default = false,
		Description = "Turns on the farm, kills, shots and gun pick up needed by every unfinished quest",
		Title = "Auto Quest",
	})
	controls["Event/Quests/Progress"] = section:CreateParagraph({ Content = "Loading...", Title = "Progress" })
end

local function buildNotificationsInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Notifications"]:Left("Discord Webhook")
	controls["_WebhookURL"] = section:CreateInput("_WebhookURL", {
		Default = "",
		Description = "Stays on this PC, never exported",
		Finished = true,
		Placeholder = "https://discord.com/api/webhooks/...",
		Title = "Webhook URL",
	})
	controls["_WebhookPing"] = section:CreateInput("_WebhookPing", {
		Default = "",
		Finished = true,
		Numeric = true,
		Placeholder = "Optional",
		Title = "Discord User ID To Ping",
	})
	controls["WebhookEnabled"] = section:CreateToggle("WebhookEnabled", { Default = false, Title = "Send Notifications" })
	controls["WebhookHideName"] = section:CreateToggle("WebhookHideName", { Default = false, Title = "Hide Username" })

	section = tabs["Notifications"]:Right("Events")
	controls["WebhookEvents"] = section:CreateDropdown("WebhookEvents", {
		Default = { "Round End", "Bag Full", "Disconnected", "Session Summary" },
		Multi = true,
		Searchable = true,
		Title = "Events",
		Values = { "Round Start", "Round End", "Bag Full", "Battle Pass Tier", "Disconnected", "Session Summary" },
	})
	controls["WebhookSummaryEvery"] = section:CreateDropdown("WebhookSummaryEvery", {
		AllowNull = false,
		Default = "30 min",
		Searchable = true,
		Title = "Summary Interval",
		Values = { "15 min", "30 min", "60 min" },
	})
	controls["Notifications/Events/Send Test Message"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Send Test Message"]), Title = "Send Test Message" })
	controls["Notifications/Events/Send Summary Now"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Send Summary Now"]), Title = "Send Summary Now" })
end

local function buildMiscInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local section

	section = tabs["Misc"]:Left("Spectate")
	controls["_SpecPlayer"] = section:CreateDropdown("_SpecPlayer", { Searchable = true, Title = "Player", Values = if dependencies.PlayerOptions then dependencies.PlayerOptions() else {} })
	controls["Misc/Spectate/Spectate Player"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Spectate Player"]), Title = "Spectate Player" })
	controls["Misc/Spectate/Spectate Murderer"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Spectate Murderer"]), Title = "Spectate Murderer" })
	controls["Misc/Spectate/Stop Spectating"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Stop Spectating"]), Title = "Stop Spectating" })

	section = tabs["Misc"]:Left("Server")
	controls["Misc/Server/Join Fuller Server"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Join Fuller Server"]), Title = "Join Fuller Server" })
	controls["Misc/Server/Join Emptier Server"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Join Emptier Server"]), Title = "Join Emptier Server" })
	controls["Misc/Server/Rejoin"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Rejoin"]), Title = "Rejoin" })
	controls["AntiAFK"] = section:CreateToggle("AntiAFK", { Default = true, Title = "Anti AFK" })
	controls["AutoRejoin"] = section:CreateToggle("AutoRejoin", { Default = false, Description = "Joins back when you get kicked or disconnected", Title = "Auto Rejoin" })
	controls["_RejoinScript"] = section:CreateInput("_RejoinScript", {
		Default = "",
		Description = "Optional, your loader line. Stays on this PC",
		Finished = true,
		Placeholder = "loadstring(game:HttpGet(...))()",
		Title = "Script To Run After Rejoin",
	})

	section = tabs["Misc"]:Right("Performance")
	controls["FpsCap"] = section:CreateDropdown("FpsCap", {
		AllowNull = false,
		Callback = assert(dependencies.Callbacks["FpsCap"]),
		Default = "Off",
		Searchable = true,
		Title = "FPS Cap",
		Values = { "Off", "15", "30", "60", "90", "120", "144", "240", "Unlimited" },
	})
	controls["No3D"] = section:CreateToggle("No3D", { Callback = assert(dependencies.Callbacks["No3D"]), Default = false, Title = "Disable 3D Rendering" })
	controls["LowGraphics"] = section:CreateToggle("LowGraphics", {
		Callback = assert(dependencies.Callbacks["LowGraphics"]),
		Default = false,
		Description = "No shadows or particles",
		Title = "Low Graphics",
	})
end

local function buildSettingsInterface(tabs: any, controls: any, dependencies: InterfaceDependencies)
	local library = dependencies.Library
	local section

	section = tabs["Settings"]:Left("Configs")
	controls["Autosave"] = section:CreateToggle("Autosave", {
		Default = true,
		Description = "Saves your settings and loads them on the next run",
		Title = "Autosave Settings",
	})
	controls["_ConfigName"] = section:CreateInput("_ConfigName", { Default = "", Finished = false, Placeholder = "Farm", Title = "Config Name" })
	controls["_ConfigSelect"] = section:CreateDropdown("_ConfigSelect", { Searchable = true, Title = "Saved Configs", Values = if dependencies.ConfigOptions then dependencies.ConfigOptions() else {} })
	controls["Settings/Configs/Save Config"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Save Config"]), Title = "Save Config" })
	controls["Settings/Configs/Load Config"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Load Config"]), Title = "Load Config" })
	controls["Settings/Configs/Delete Config"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Delete Config"]), Title = "Delete Config" })

	section = tabs["Settings"]:Right("Share")
	controls["Settings/Share/Export Config"] = section:CreateButton({
		Callback = assert(dependencies.Callbacks["Export Config"]),
		Description = "Copies a share code. Your webhook is never included",
		Title = "Export Config",
	})
	controls["_ConfigImport"] = section:CreateInput("_ConfigImport", { Default = "", Finished = false, Placeholder = "Paste an APXMM1: code", Title = "Config Code" })
	controls["Settings/Share/Import Config"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Import Config"]), Title = "Import Config" })

	section = tabs["Settings"]:Right("Interface")
	controls["Theme"] = section:CreateDropdown("Theme", {
		AllowNull = false,
		Callback = assert(dependencies.Callbacks["Theme"]),
		Default = "Cobalt",
		Searchable = true,
		Title = "Theme",
		Values = library.Themes,
	})
	controls["UIAcrylic"] = section:CreateToggle("UIAcrylic", { Callback = assert(dependencies.Callbacks["UIAcrylic"]), Default = true, Title = "Acrylic blur" })
	controls["MenuKeybind"] = section:CreateKeybind("MenuKeybind", { Default = "RightShift", Title = "Menu key" })
	controls["PanicKey"] = section:CreateKeybind("PanicKey", {
		Callback = (dependencies.Callbacks["Panic"] or function() end),
		Default = "P",
		Mode = "Toggle",
		Title = "Panic Key (Disable All)",
	})
	controls["Settings/Interface/Unload Hub"] = section:CreateButton({ Callback = assert(dependencies.Callbacks["Unload Hub"]), Title = "Unload Hub" })
end

export type CombatInterfaceDependencies = {
	Round: any,
	Combat: any,
	Spawn: (() -> ()) -> (),
	ShowMessage: (string) -> (),
	ShowResult: (...any) -> (),
}

function Interface.combatCallbacks(dependencies: CombatInterfaceDependencies): { [string]: () -> () }
	local round, combat = dependencies.Round, dependencies.Combat
	local function flingPower()
		return tonumber(dependencies.ReadOption and dependencies.ReadOption("FlingPower", 180)) or 180
	end

	return {
		["Kill Everyone"] = function()
			dependencies.Spawn(function() dependencies.ShowResult(combat.KillAll()) end)
		end,
		["Shoot Murderer"] = function()
			dependencies.Spawn(function() dependencies.ShowResult(combat.ShootMurderer(true)) end)
		end,
		["Grab Gun"] = function()
			dependencies.Spawn(function() dependencies.ShowResult(combat.GrabGun()) end)
		end,
		["Throw Knife At Sheriff"] = function()
			local sheriff = round.Sheriff()
			if round.MyRole() ~= "Murderer" then
				dependencies.ShowMessage("You are not the murderer")
				return
			end
			if not sheriff then
				dependencies.ShowMessage("No sheriff found")
				return
			end

			dependencies.ShowResult(combat.Throw(sheriff), "Could not throw the knife")
		end,
		["Fling Murderer"] = function()
			dependencies.Spawn(function()
				if not combat.FlingMurderer then
					dependencies.ShowMessage("Fling not available")
					return
				end
				local ok, err = combat.FlingMurderer(flingPower())
				dependencies.ShowResult(ok, err or "Fling failed", "Target flung")
			end)
		end,
		["Fling Sheriff"] = function()
			dependencies.Spawn(function()
				local sheriff = round.Sheriff()
				if not sheriff then
					dependencies.ShowMessage("No sheriff found")
					return
				end
				if not combat.Fling then
					dependencies.ShowMessage("Fling not available")
					return
				end
				local ok, err = combat.Fling(sheriff, flingPower())
				dependencies.ShowResult(ok, err or "Fling failed", "Target flung")
			end)
		end,
		["Fling All"] = function()
			dependencies.Spawn(function()
				if not combat.FlingAll then
					dependencies.ShowMessage("Fling not available")
					return
				end
				local ok, message = combat.FlingAll(flingPower())
				dependencies.ShowMessage(message or (ok and "Fling all done" or "Fling all failed"))
			end)
		end,
		["Fling Selected"] = function()
			dependencies.Spawn(function()
				local name = dependencies.ReadOption and dependencies.ReadOption("_TpPlayer", nil)
				if not name then
					dependencies.ShowMessage("Select a player in Movement > Teleport first")
					return
				end
				local target = game:GetService("Players"):FindFirstChild(tostring(name))
				if not target then
					dependencies.ShowMessage("Player not found")
					return
				end
				if not combat.Fling then
					dependencies.ShowMessage("Fling not available")
					return
				end
				local ok, err = combat.Fling(target, flingPower())
				dependencies.ShowResult(ok, err or "Fling failed", "Target flung")
			end)
		end,
		["Panic"] = function()
			if dependencies.Panic then
				dependencies.Panic()
			end
		end,
	}
end

export type TeleportInterfaceDependencies = {
	Round: any,
	Lobby: () -> any,
	Map: () -> any,
	PlayerPosition: (any) -> any,
	ObjectPosition: (any) -> any,
	Offset: any,
	NewFrame: (any) -> any,
	ReadOption: (string) -> any,
	Teleport: (any) -> any,
	ShowMessage: (string) -> ...any,
	ShowResult: (any, string) -> (),
}

function Interface.teleportCallbacks(dependencies: TeleportInterfaceDependencies): { [string]: () -> ...any }
	local round = dependencies.Round

	return {
		["To Lobby"] = function()
			dependencies.ShowResult(dependencies.Teleport(dependencies.Lobby()), "Lobby not found")
		end,
		["To Map"] = function()
			dependencies.ShowResult(dependencies.Teleport(dependencies.Map()), "No map loaded")
		end,
		["To Murderer"] = function()
			dependencies.ShowResult(dependencies.Teleport(dependencies.PlayerPosition(round.Murderer())), "No murderer found")
		end,
		["To Sheriff"] = function()
			dependencies.ShowResult(dependencies.Teleport(dependencies.PlayerPosition(round.Sheriff())), "No sheriff found")
		end,
		["To Dropped Gun"] = function()
			local position = dependencies.ObjectPosition(round.GunDrop())
			local frame = if position then dependencies.NewFrame(position + dependencies.Offset) else nil
			dependencies.ShowResult(dependencies.Teleport(frame), "No dropped gun")
		end,
		["Teleport To Player"] = function()
			local player = dependencies.ReadOption("_TpPlayer")
			if not player then
				return dependencies.ShowMessage("Select a player")
			end

			dependencies.ShowResult(dependencies.Teleport(dependencies.PlayerPosition(player)), "Player has no character")
		end,
	}
end

export type EventInterfaceDependencies = {
	Event: any,
	Schedule: (() -> ()) -> (),
	ShowMessage: (string) -> (),
}

function Interface.eventCallbacks(dependencies: EventInterfaceDependencies): { [string]: () -> () }
	return {
		["Claim Rewards Now"] = function()
			dependencies.Schedule(function()
				local count = dependencies.Event.ClaimRewards()
				local message = if count > 0 then "Claimed " .. count .. " rewards" else "Nothing to claim"
				dependencies.ShowMessage(message)
			end)
		end,
	}
end

export type MiscInterfaceDependencies = {
	Popups: any,
	Round: any,
	Spectate: any,
	Schedule: (() -> ()) -> (),
	ReadOption: (string) -> any,
	ShowMessage: (string) -> (),
	ShowResult: (any, string, string?) -> (),
}

function Interface.miscCallbacks(dependencies: MiscInterfaceDependencies): { [string]: () -> () }
	return {
		["Claim Pop Ups Now"] = function()
			dependencies.Schedule(function()
				local count = dependencies.Popups.ClaimAll()
				local message = if count > 0 then "Claimed " .. count .. " pop ups" else "No pop up open"
				dependencies.ShowMessage(message)
			end)
		end,
		["Spectate Player"] = function()
			local player = dependencies.ReadOption("_SpecPlayer")
			if not player then
				dependencies.ShowMessage("Select a player")
				return
			end
			dependencies.ShowResult(dependencies.Spectate.Set(player), "Player has no character", "Spectating " .. player.DisplayName)
		end,
		["Spectate Murderer"] = function()
			local player = dependencies.Round.Murderer()
			local ok = if player then dependencies.Spectate.Set(player) else nil
			dependencies.ShowResult(ok, "No murderer found", if player then "Spectating " .. player.DisplayName else nil)
		end,
	}
end

function Interface.serverCallbacks(server: any, schedule: (() -> ()) -> (), showResult: (...any) -> ()): { [string]: () -> () }
	return {
		["Join Fuller Server"] = function()
			schedule(function() showResult(server.Hop("Most")) end)
		end,
		["Join Emptier Server"] = function()
			schedule(function() showResult(server.Hop("Fewest")) end)
		end,
	}
end

function Interface.notify(library: any, message: any)
	pcall(function() library:Notify({ Title = "Apex Hub", Content = message, Duration = 4 }) end)
end

function Interface.showResult(notify: (any) -> (), success: any, failure: any, message: any)
	if success then
		if message then notify(message) end
		return
	end
	notify(failure or "Failed")
end

function Interface.playerAdded(delay: (number, () -> ()) -> (), refresh: () -> ())
	delay(0.5, refresh)
end

function Interface.playerOptions(players: any, localPlayer: any): { any }
	local values = {}
	for _, player in ipairs(players:GetPlayers()) do
		if player ~= localPlayer then table.insert(values, player.Name) end
	end
	table.sort(values, function(a: string, b: string) return string.lower(a) < string.lower(b) end)
	return values
end

function Interface.selectedPlayer(readOption: (string, any) -> any, players: any, name: string): any
	local selected = readOption(name, nil)
	if type(selected) ~= "string" then return nil end
	return players:FindFirstChild(selected)
end

function Interface.setContent(cache: any, control: any, value: any)
	if not control or cache[control] == value then return end
	cache[control] = value
	if control.SetContent then
		control:SetContent(value)
	else
		control:SetDesc(value)
	end
end

function Interface.setValue(cache: any, control: any, value: any)
	if not control or cache[control] == value then return end
	cache[control] = value
	local setValue = control.SetValue
	pcall(setValue, control, value)
end

function Interface.syncMenuKey(keybind: (any) -> any, options: any, ui: any, library: any)
	local key = keybind(options.MenuKeybind)
	if not key or key == ui.LastMenuKey then return end

	library.MinimizeKey = key
	if library._waveWindow then
		pcall(function() library._waveWindow:SetKeybind(key) end)
	end
	ui.LastMenuKey = key
end

function Interface.createState(controls: any, keybind: (any) -> any, options: any, library: any): any
	local ui: any = {
		FarmStatus = controls["Coin Farm/Auto Collect/Status"],
		HomeFarm = controls["Overview/Round/Coin farm"],
		HomeRound = controls["Overview/Round/Current round"],
		CombatInfo = controls["Combat/Murderer/Round"],
		EventStatus = controls["Event/Status/Event"],
		Quests = controls["Event/Quests/Progress"],
		CoinsCard = controls._CoinsCard,
		CandyCard = controls._CandyCard,
		RoundsCard = controls._RoundsCard,
		KillsCard = controls._KillsCard,
		TpPlayer = controls._TpPlayer,
		SpecPlayer = controls._SpecPlayer,
		ConfigList = controls._ConfigSelect,
	}
	function ui.SyncMenuKey() Interface.syncMenuKey(keybind, options, ui, library) end
	return ui
end

export type InterfaceUpdateDependencies = {
	Farm: any,
	FormatNumber: (any) -> any,
	Stats: any,
	SetContent: (any, any) -> (),
	Ui: any,
	SetValue: (any, any) -> (),
	Candy: () -> any,
	Round: any,
	Player: any,
	Event: any,
	FormatName: (any) -> any,
	Minimum: (number, number) -> number,
	ReadOption: (string, any) -> any,
	Quest: any,
}

function Interface.update(dependencies: InterfaceUpdateDependencies)
	local farm, stats, ui = dependencies.Farm, dependencies.Stats, dependencies.Ui
	local format, setContent, setValue = dependencies.FormatNumber, dependencies.SetContent, dependencies.SetValue
	local farmText = string.format("%s\nBags: %s\nCoins this session: %s", farm.Status, farm.BagText(), format(stats.Coins))
	setContent(ui.FarmStatus, farmText)
	setContent(ui.HomeFarm, if farm.Enabled() then farmText else "Off")
	setValue(ui.CoinsCard, format(stats.Coins))
	setValue(ui.RoundsCard, format(stats.Rounds))
	setValue(ui.KillsCard, format(stats.Kills))
	local candy = dependencies.Candy()
	setValue(ui.CandyCard, if candy then format(candy) else "No event")
	if ui.SyncMenuKey then (ui.SyncMenuKey :: any)() end

	local round = dependencies.Round
	local map, info = round.Map(), round.Info(dependencies.Player)
	local roundText
	if info then
		local role, murderer, sheriff = round.MyRole(), round.Murderer(), round.Sheriff()
		local sheriffRole = if sheriff and round.Role(sheriff) == "Hero" then "Hero" else "Sheriff"
		local gun = if round.GunDrop() then "The gun is on the ground" else "Gun is not dropped"
		roundText = string.format("Map: %s | You: %s\nMurderer: %s\n%s: %s\n%s", (if map then map.Name else "Loading") :: any, role, (if murderer then murderer.DisplayName else "None alive") :: any, sheriffRole, (if sheriff then sheriff.DisplayName else "None alive") :: any, gun)
	elseif map then
		roundText = "Round in progress | you are not in it"
	else
		roundText = "Waiting for the next round"
	end
	setContent(ui.HomeRound, roundText)
	setContent(ui.CombatInfo, roundText)

	local event = dependencies.Event
	local main = event.Main()
	if not main then
		setContent(ui.EventStatus, "No event running right now")
		setContent(ui.Quests, "No event quests")
		return
	end
	local profile = event.Profile(main)
	local pass = main.EventStartInfo.BattlePass or {}
	local currency = event.Currency(main)
	local claimable = event.Claimable(main)
	local eventControl = ui.EventStatus
	local title = dependencies.FormatName(main.Title)
	local currencyText = format(currency)
	local keysText = format(event.Owned("Materials", main.EventStartInfo.KeyName))
	local tier = if profile then tonumber(profile.CurrentTier) or 0 else 0
	local cost = format(pass.TierCost or 0)
	local craftable = event.Craftable(main)
	local eventText = string.format("%s\nCandy: %s | Keys: %s\nTier %s/%s | Next tier costs %s\nRewards to claim: %d | Recipes ready: %d", title :: any, currencyText :: any, keysText :: any, tier :: any, (pass.TotalTiers or "?") :: any, cost :: any, #claimable, #craftable)
	setContent(eventControl, eventText)

	local lines = event.QuestLines(main)
	local count = dependencies.Minimum(#lines, 12)
	local questLines = {}
	for index = 1, count do
		local line = lines[index]
		table.insert(questLines, (if line.Done then "Done | " else "") .. line.Text)
	end
	if dependencies.ReadOption("AutoQuest", false) then
		local names = dependencies.Quest.Names
		local active = if #names > 0 then table.concat(names, ", ") else "every quest is done"
		table.insert(questLines, 1, "Auto Quest | " .. active)
	end
	setContent(ui.Quests, if #questLines > 0 then table.concat(questLines, "\n") else "No quests found")
end

function Interface.refreshPlayers(list: () -> any, ui: any)
	local values = list()
	local teleport, spectate = ui.TpPlayer, ui.SpecPlayer
	if teleport then
		teleport:SetValues(values)
		if spectate then spectate:SetValues(values) end
	end
end

function Interface.playerRemoving(spectate: any, delay: (number, () -> ()) -> (), refresh: () -> (), player: any)
	if spectate.Target == player then spectate.Set(nil) end
	delay(0.5, refresh)
end

export type WebhookInterfaceDependencies = {
	Webhook: any,
	Notify: (string) -> (),
	Schedule: (() -> ()) -> (),
	Decorate: (any) -> any,
	Summary: (boolean) -> (any, any),
}

function Interface.webhookCallbacks(dependencies: WebhookInterfaceDependencies): { [string]: () -> () }
	local webhook = dependencies.Webhook
	local function ready(): boolean
		if webhook.Url() then return true end
		dependencies.Notify("Enter a valid Discord webhook URL first")
		return false
	end
	return {
		["Send Test Message"] = function()
			if not ready() then return end
			dependencies.Schedule(function()
				local post = webhook.Post
				local embed = webhook.Embed("Webhook connected", "Notifications from Apex Hub | Murder Mystery 2 will appear here.", 5763719)
				local ok, failure = post({ username = "Apex Hub", embeds = { dependencies.Decorate(embed) } })
				dependencies.Notify(if ok then "Test message sent" else "Webhook failed: " .. tostring(failure))
			end)
		end,
		["Send Summary Now"] = function()
			if not ready() then return end
			dependencies.Schedule(function()
				local ok, failure = dependencies.Summary(true)
				dependencies.Notify(if ok then "Summary sent" else "Webhook failed: " .. tostring(failure))
			end)
		end,
	}
end

export type MovementInterfaceDependencies = {
	Movement: any,
	Input: any,
	Options: any,
}

export type SimpleInterfaceDependencies = {
	Window: any,
	Library: any,
	Visuals: any,
	Settings: any,
	Spectate: any,
	Server: any,
	Unload: () -> (),
}

function Interface.simpleCallbacks(dependencies: SimpleInterfaceDependencies): { [string]: (...any) -> () }
	local window, settings = dependencies.Window, dependencies.Settings
	return {
		["Open Coin Farm"] = function() window:SelectTab("Coin Farm") end,
		["Open Combat"] = function() window:SelectTab("Combat") end,
		Fullbright = function(enabled: any) dependencies.Visuals.Fullbright(enabled) end,
		FpsCap = function(value: any) settings.SetFps(value) end,
		No3D = function(enabled: any) settings.Set3D(not enabled) end,
		LowGraphics = function(enabled: any) settings.LowGraphics(enabled) end,
		["Stop Spectating"] = function() dependencies.Spectate.Set(nil) end,
		Rejoin = function() dependencies.Server.Rejoin() end,
		Theme = function(theme: any) dependencies.Library:SetTheme(theme) end,
		UIAcrylic = function(enabled: any) Appearance.setBackgroundBlur(dependencies.Library, enabled) end,
		["Unload Hub"] = dependencies.Unload,
		["Panic"] = function()
			Lifecycle.panic({
				Options = dependencies.Options or (dependencies.Library and dependencies.Library.Options),
				Notify = function(m) Interface.notify(dependencies.Library, m) end,
			})
		end,
	}
end

function Interface.movementCallbacks(dependencies: MovementInterfaceDependencies): { [string]: (...any) -> () }
	local movement, input, options = dependencies.Movement, dependencies.Input, dependencies.Options
	return {
		Noclip = function(enabled: any)
			if not enabled then movement.SetNoclip(false) end
		end,
		FlyKey = function()
			if input:GetFocusedTextBox() or not options.Fly then return end
			local option = options.Fly
			local setValue = option.SetValue
			setValue(option, not options.Fly.Value)
		end,
		NoclipKey = function()
			if input:GetFocusedTextBox() or not options.Noclip then return end
			local option = options.Noclip
			local setValue = option.SetValue
			setValue(option, not options.Noclip.Value)
		end,
	}
end

export type ConfigInterfaceDependencies = {
	ReadOption: (string, any) -> any,
	Notify: (string) -> (),
	EnsureFolder: (any) -> (),
	Paths: any,
	WriteJson: (any, any) -> any,
	ReadJson: (any) -> any,
	Config: any,
	Ui: any,
	DeleteFile: any,
	Clipboard: any,
	Print: (...any) -> (),
}

function Interface.configCallbacks(dependencies: ConfigInterfaceDependencies): { [string]: () -> () }
	local config, paths = dependencies.Config, dependencies.Paths

	return {
		["Save Config"] = function()
			local name = Config.name(dependencies.ReadOption("_ConfigName", ""))
			if not name then
				dependencies.Notify("Enter a config name")
				return
			end

			dependencies.EnsureFolder(paths.Root)
			dependencies.EnsureFolder(paths.Game)
			dependencies.EnsureFolder(paths.Configs)
			if not dependencies.WriteJson(paths.Configs .. "/" .. name .. ".json", config.Collect()) then
				dependencies.Notify("Saving is not supported by your executor")
				return
			end

			dependencies.Notify("Config saved: " .. name)
			local list = dependencies.Ui.ConfigList
			local setValues = list.SetValues
			setValues(list, config.List())
		end,
		["Load Config"] = function()
			local name = dependencies.ReadOption("_ConfigSelect", nil)
			if not name then
				dependencies.Notify("Select a config")
				return
			end

			local data = dependencies.ReadJson(paths.Configs .. "/" .. name .. ".json")
			if not data then
				dependencies.Notify("Could not read " .. name)
				return
			end

			local applied, skipped = config.Apply(data)
			dependencies.Notify(string.format("Loaded %s (%d settings%s)", name, applied, Config.skippedSuffix(skipped)))
		end,
		["Delete Config"] = function()
			local name = dependencies.ReadOption("_ConfigSelect", nil)
			if not name or not dependencies.DeleteFile then
				dependencies.Notify("Select a config")
				return
			end

			pcall(dependencies.DeleteFile, paths.Configs .. "/" .. name .. ".json")
			local list = dependencies.Ui.ConfigList
			local setValues = list.SetValues
			setValues(list, config.List())
			dependencies.Notify("Deleted " .. name)
		end,
		["Export Config"] = function()
			local code = config.Export()
			if dependencies.Clipboard then
				(dependencies.Clipboard :: any)(code)
				dependencies.Notify("Config code copied")
				return
			end

			dependencies.Print(code)
			dependencies.Notify("Clipboard not supported | code printed in console")
		end,
		["Import Config"] = function()
			local ok, applied, skipped = config.Import(dependencies.ReadOption("_ConfigImport", ""))
			if not ok then
				dependencies.Notify("Import failed: " .. tostring(applied))
				return
			end

			dependencies.Notify(string.format("Config imported (%d settings%s)", applied, Config.skippedSuffix(skipped)))
		end,
	}
end

function Interface.create(dependencies: InterfaceDependencies): any
	local library = dependencies.Library
	local tabs = {}
	local controls = {}
	local window = library:CreateWindow({
		Acrylic = true,
		MinSize = dependencies.NewVector2(760, 520),
		MinimizeKey = dependencies.MenuKey,
		Resize = true,
		Size = dependencies.NewUDim2(0, 1080, 0, 740),
		StatusBar = true,
		SubTitle = "MM2  ·  Apex",
		TabWidth = 168,
		Theme = "Cobalt",
		Title = "Apex Hub",
		ToggleButton = true,
	})
	if dependencies.OnWindow then dependencies.OnWindow(window) end
	window:Divider("HOME")
	tabs["Overview"] = window:CreateTab({ Icon = "layout-dashboard", Title = "Overview" })
	window:Divider("GAME")
	tabs["Coin Farm"] = window:CreateTab({ Icon = "coins", Title = "Coin Farm" })
	tabs["Combat"] = window:CreateTab({ Icon = "swords", Title = "Combat" })
	tabs["Visuals"] = window:CreateTab({ Icon = "eye", Title = "Visuals" })
	tabs["Movement"] = window:CreateTab({ Icon = "move", Title = "Movement" })
	window:Divider("EVENT")
	tabs["Event"] = window:CreateTab({ Icon = "ghost", Title = "Event" })
	window:Divider("SYSTEM")
	tabs["Notifications"] = window:CreateTab({ Icon = "bell", Title = "Notifications" })
	tabs["Misc"] = window:CreateTab({ Icon = "wrench", Title = "Misc" })
	tabs["Settings"] = window:CreateTab({ Icon = "settings", Title = "Settings" })

	local layoutTabs = tabs
	local throttle = dependencies.Throttle
	if throttle then
		layoutTabs = {}
		for name, tab: any in pairs(tabs) do
			layoutTabs[name] = setmetatable({}, { __index = function(_, side)
				return function(_, ...)
					throttle()
					local section = tab[side](tab, ...)
					throttle()
					return setmetatable({}, { __index = function(_, method)
						return function(_, ...)
							throttle()
							local result = section[method](section, ...)
							throttle()
							return result
						end
					end })
				end
			end })
		end
	end
	buildOverviewInterface(layoutTabs, controls, dependencies)
	buildCoinFarmInterface(layoutTabs, controls, dependencies)
	buildCombatInterface(layoutTabs, controls, dependencies)
	buildVisualsInterface(layoutTabs, controls, dependencies)
	buildMovementInterface(layoutTabs, controls, dependencies)
	buildEventInterface(layoutTabs, controls, dependencies)
	buildNotificationsInterface(layoutTabs, controls, dependencies)
	buildMiscInterface(layoutTabs, controls, dependencies)
	local function finishSettings() buildSettingsInterface(layoutTabs, controls, dependencies) end
	if not dependencies.DeferSettings then finishSettings() end

	return { Window = window, Tabs = tabs, Controls = controls, FinishSettings = finishSettings }
end

function Application.createInterface(dependencies: any): any
	local window: any, ui: any
	local windowProxy = {
		SelectTab = function(_, name) return window:SelectTab(name) end,
	}
	local uiProxy = setmetatable({}, { __index = function(_, name) return ui[name] end })
	local function notify(message: any) Interface.notify(dependencies.Library, message) end
	local function showResult(success: any, failure: any, message: any)
		Interface.showResult(notify, success, failure, message)
	end
	local function schedule(callback: () -> ())
		Lifecycle.schedule(dependencies.Spawn, dependencies.Protect, callback)
	end
	local function localParts() return Characters.localParts(dependencies.Player) end
	local function selected(name: string) return Interface.selectedPlayer(dependencies.ReadOption, dependencies.Players, name) end
	local function ensureFolder(path: any) Config.ensureFolder(dependencies.IsFolder, dependencies.MakeFolder, path) end
	local function writeJson(path: any, data: any)
		return Config.writeJson(ensureFolder, dependencies.Support.Paths, dependencies.Http, dependencies.WriteFile, path, data)
	end
	local function readJson(path: any) return Config.readJson(dependencies.Http, dependencies.IsFile, dependencies.ReadFile, path) end
	local callbacks: any = {}
	for _, group in {
		Interface.simpleCallbacks({
			Window = windowProxy, Library = dependencies.Library, Visuals = dependencies.Visuals,
			Settings = dependencies.Settings, Spectate = dependencies.Support.Spectate, Server = dependencies.Support.Server,
			Unload = function() dependencies.State.Unload() end,
		}),
		Interface.movementCallbacks({ Movement = dependencies.Movement, Input = dependencies.Input, Options = dependencies.Options }),
		Interface.combatCallbacks({
			Round = dependencies.Round, Combat = dependencies.Combat, Spawn = dependencies.Spawn,
			ShowMessage = notify, ShowResult = showResult,
			ReadOption = dependencies.ReadOption,
			Panic = function()
				Lifecycle.panic({
					Options = dependencies.Options,
					Mover = dependencies.Mover,
					Farm = dependencies.Farm,
					Movement = dependencies.Movement,
					Combat = dependencies.Combat,
					Player = dependencies.Player,
					Notify = notify,
				})
			end,
		}),
		Interface.teleportCallbacks({
			Round = dependencies.Round, Lobby = dependencies.Locations.LobbySpawn, Map = dependencies.Locations.SpawnPoint,
			PlayerPosition = function(player) return Movement.playerFrame(Characters.parts :: any, dependencies.NewFrame, player) end,
			ObjectPosition = Inventory.position, Offset = dependencies.NewVector(0, 3.200000047683716, 0),
			NewFrame = dependencies.NewFrame, ReadOption = selected,
			Teleport = function(frame) return Movement.teleport(localParts, dependencies.Mover, dependencies.Zero, frame) end,
			ShowMessage = notify, ShowResult = showResult,
		}),
		Interface.eventCallbacks({ Event = dependencies.Event, Schedule = schedule, ShowMessage = notify }),
		Interface.miscCallbacks({
			Popups = dependencies.Support.Popups, Round = dependencies.Round, Spectate = dependencies.Support.Spectate,
			Schedule = schedule, ReadOption = selected, ShowMessage = notify, ShowResult = showResult,
		}),
		Interface.serverCallbacks(dependencies.Support.Server, schedule, showResult),
		Interface.webhookCallbacks({
			Webhook = dependencies.Support.Webhook, Notify = notify, Schedule = schedule,
			Decorate = dependencies.Support.Decorate, Summary = dependencies.Support.Summary,
		}),
		Interface.configCallbacks({
			ReadOption = dependencies.ReadOption, Notify = notify, EnsureFolder = ensureFolder,
			Paths = dependencies.Support.Paths, WriteJson = writeJson, ReadJson = readJson,
			Config = dependencies.Support.Config, Ui = uiProxy, DeleteFile = dependencies.DeleteFile,
			Clipboard = dependencies.Clipboard, Print = dependencies.Print,
		}),
	} do
		for name, callback in pairs(group) do callbacks[name] = callback end
	end
	local result = Interface.create({
		Library = dependencies.Library,
		Callbacks = callbacks,
		OnWindow = function(value) window = value end,
		PlayerOptions = function() return Interface.playerOptions(dependencies.Players, dependencies.Player) end,
		ConfigOptions = dependencies.Support.Config.List,
		Throttle = dependencies.Throttle,
		DeferSettings = dependencies.DeferSettings,
		NewColor3 = dependencies.NewColor,
		NewVector2 = dependencies.NewVector2,
		NewUDim2 = dependencies.NewUDim2,
		MenuKey = dependencies.MenuKey,
	})
	ui = Interface.createState(result.Controls, dependencies.Keybind, dependencies.Options, dependencies.Library)
	local function finish()
		if not dependencies.DeferSettings then return end
		result.FinishSettings()
		ui.ConfigList = result.Controls._ConfigSelect
	end
	return { Window = result.Window, Tabs = result.Tabs, Controls = result.Controls, Ui = ui, Finish = finish, Notify = notify, ShowResult = showResult }
end

function Application.runRuntime(dependencies: any)
	local round, farm, combat = dependencies.Round, dependencies.Farm, dependencies.Combat
	local esp, movement, support = dependencies.Esp, dependencies.Movement, dependencies.Support
	local readOption, readNumber, ready = dependencies.ReadOption, dependencies.ReadNumber, dependencies.Ready
	local function localParts() return Characters.localParts(dependencies.Player) end
	local function gunAdded(gun: any) Round.gunAdded(round, readOption, dependencies.Notify, gun) end
	local function watchMap(map: any) Round.watchMap(round, dependencies.Protect, gunAdded, map) end
	local function refreshPlayers()
		Interface.refreshPlayers(function() return Interface.playerOptions(dependencies.Players, dependencies.Player) end, dependencies.Ui)
	end
	local cache = {}
	local activeInterface: any
	local function setContent(control: any, value: any) Interface.setContent(cache, control, value) end
	local function setValue(control: any, value: any) Interface.setValue(cache, control, value) end
	local function populateServers()
		Server.populate(support.Server, dependencies.Window, math.min, dependencies.Teleport, dependencies.Game, dependencies.Player)
	end
	Lifecycle.startRuntime({
		Spawn = dependencies.Spawn,
		Protect = dependencies.Protect,
		IsRunning = dependencies.IsRunning,
		Log = dependencies.Log,
		Wait = dependencies.Wait,
		Farm = function()
			Farm.run({ IsRunning = dependencies.IsRunning, Farm = farm, Mover = dependencies.Mover, Wait = dependencies.Wait, Log = dependencies.Log })
		end,
		InstallHooks = dependencies.Hooks.Install,
		Combat = function()
			Combat.step({
				Combat = combat, Round = round, Player = dependencies.Player, Quest = dependencies.Quest,
				ReadOption = readOption, Ready = ready, ReadNumber = readNumber,
				CharacterParts = Characters.parts :: any, ObjectPosition = Inventory.position,
			})
		end,
		Esp = esp.Update,
		Fullbright = dependencies.VisualsStep,
		Movement = dependencies.MovementStep,
		Event = function() Event.step(dependencies.Event, readOption, ready) end,
		Popups = function() Popups.step(readOption, support.Popups) end,
		Quests = dependencies.Quest.Refresh,
		Webhook = support.WebhookStep,
		PrepareSummary = function() dependencies.SummaryTimer.LastSummary = dependencies.Clock() end,
		Summary = function() Webhook.summaryStep(dependencies.SummaryTimer, readOption, dependencies.Clock, support.Summary) end,
		Stats = function() Webhook.statsStep(support.Candy, dependencies.Stats, dependencies.Event, support.Webhook, support.Fields) end,
		ConnectGameplay = function()
			Round.connectGameplay(dependencies.Gameplay, dependencies.State, dependencies.Protect, {
				RoleSelect = function(role)
					Round.roleSelected(round, dependencies.Stats, farm, function(seconds, callback)
						Lifecycle.delay(dependencies.Delay, dependencies.Protect, seconds, callback)
					end, function() return Round.roleDetails(round) end, readOption, dependencies.Notify, support.Webhook, Quest.formatName, role)
				end,
				CoinsStarted = function(data) Round.coinsStarted(round, farm, data) end,
				CoinCollected = function(id, amount, limit)
					Round.coinCollected(round, dependencies.Stats, farm, dependencies.Notify, support.Webhook, support.Fields, id, amount, limit)
				end,
				VictoryScreen = function(first, message, title)
					Round.victory(round, support.Webhook, support.Fields, Quest.formatName, first, message, title)
				end,
				PlayerDataChanged = function(data) Round.playerDataChanged(round, data) end,
			})
		end,
		PrepareInterface = function()
			activeInterface = dependencies.PrepareInterface()
			dependencies.Ui, dependencies.Window = activeInterface.Ui, activeInterface.Window
			activeInterface.Window:SetServerTitle("Murder Mystery 2 servers")
			activeInterface.Window:OnServerRefresh(function() Lifecycle.schedule(dependencies.Spawn, dependencies.Protect, populateServers) end)
		end,
		FinishInterface = function() activeInterface.Finish() end,
		PopulateServers = populateServers,
		Interface = function()
			Interface.update({
				Farm = farm, FormatNumber = Event.formatNumber, Stats = dependencies.Stats, SetContent = setContent,
				Ui = dependencies.Ui, SetValue = setValue, Candy = support.Candy, Round = round, Player = dependencies.Player,
				Event = dependencies.Event, FormatName = Quest.formatName, Minimum = math.min, ReadOption = readOption, Quest = dependencies.Quest,
			})
		end,
		Autosave = support.Config.Autosave,
		RestoreConfig = dependencies.RestoreConfig,
		State = dependencies.State,
		Players = dependencies.Players,
		RunService = dependencies.RunService,
		Input = dependencies.Input,
		Player = dependencies.Player,
		Workspace = dependencies.Workspace,
		GuiService = dependencies.GuiService,
		Library = dependencies.Library,
		RemoveEsp = esp.Remove,
		HasDrawing = esp.HasDrawing,
		Tracers = esp.Tracers,
		NoclipFrame = function() if not combat.Flinging then Movement.noclipFrame(readOption, movement) end end,
		JumpRequest = function() Movement.jumpRequest(readOption, localParts, dependencies.Jumping) end,
		InputBegan = function(input, processed)
			Movement.clickTeleport({
				ReadOption = readOption, GetBind = dependencies.Keybind, Options = dependencies.Options, Input = dependencies.Input,
				Player = dependencies.Player, LocalParts = localParts, MouseButton = dependencies.MouseButton, KeyCodes = dependencies.KeyCodes,
				NewFrame = dependencies.NewFrame, Offset = dependencies.NewVector(0, 3.200000047683716, 0), Zero = dependencies.Zero,
			}, input, processed)
		end,
		CharacterAdded = function() Movement.characterAdded(movement) end,
		WatchMap = watchMap,
		ChildAdded = function(child) Round.childAdded(gunAdded, watchMap, child) end,
		ChildRemoved = function(child) Round.childRemoved(round, child) end,
		Disconnected = function()
			Lifecycle.disconnected({
				Service = dependencies.GuiService, Ready = ready, Webhook = support.Webhook, Fields = support.Fields,
				State = dependencies.State, ReadOption = readOption, Delay = dependencies.Delay, Teleport = dependencies.Teleport,
				Game = dependencies.Game, Player = dependencies.Player, QueueTeleport = dependencies.QueueTeleport,
			})
		end,
		Idled = function() Lifecycle.idled(readOption, dependencies.VirtualUser, dependencies.Zero2) end,
		PlayerAdded = function() Interface.playerAdded(dependencies.Delay, refreshPlayers) end,
		PlayerRemoving = function(player) Interface.playerRemoving(support.Spectate, dependencies.Delay, refreshPlayers, player) end,
		Unload = dependencies.Unload,
	})
end

function Application.start(host: any, uiSource: string?, loadLibrary: ((any) -> any)?): any
	local environment, diagnostics = Application.createEnvironment(host, uiSource)
	local gameObject = environment.game
	local function service(name: string) return environment.cloneref(gameObject:GetService(name)) end
	-- the sandbox environment is rebuilt on every execution, so the previous run lives in the REAL genv
	local realEnv: any = if type(host.getgenv) == "function" then (host.getgenv :: any)() else host
	pcall(Lifecycle.resetPrevious, realEnv)
	Lifecycle.resetPrevious(environment)
	local coreGui = service("CoreGui")
	Application.cleanCoreGui(coreGui)
	Application.waitForGame(gameObject)
	local players = service("Players")
	local player = players.LocalPlayer
	local workspace = environment.workspace
	local runService = service("RunService")
	local storage = service("ReplicatedStorage")
	local input = service("UserInputService")
	local teleport = service("TeleportService")
	local guiService = service("GuiService")
	local lighting = service("Lighting")
	local virtualUser = service("VirtualUser")
	local http = service("HttpService")
	local state, session = Lifecycle.initializeSession(environment, http)
	pcall(function() realEnv.ApexHub = state end)
	local clock, wait = environment.os.clock, environment.task.wait
	local function isRunning() return Lifecycle.isRunning(state, environment.getgenv, session) end
	local function log(message: any) Lifecycle.log(state, environment.os.date, message) end
	local function protect(callback: (...any) -> ...any, ...: any) return Lifecycle.protect(log, callback, ...) end
	local timers: any = {}
	local function ready(key: string, interval: number) return Lifecycle.ready(timers, clock, key, interval) end
	local throttleState = { LastYield = clock() }
	local function throttle() Config.throttle(throttleState, clock, wait) end
	local library = if loadLibrary then loadLibrary(environment) else host.setfenv(Interface.loadLibrary, environment)()
	local options = library.Options
	state.Options = options
	throttle()
	local gameplay = Application.gameplayRemotes(storage)
	throttle()
	local function readOption(name: string, default: any) return Options.read(options, name, default) end
	local function readNumber(name: string, default: number) return Options.readNumber(readOption, name, default) end
	local function keybind(option: any) return Config.keybind(option, environment.typeof, environment.Enum.KeyCode) end
	local function ping() return Network.ping(player) end
	local vector, frame = environment.Vector3.new, environment.CFrame.new
	local zero = vector(0, 0, 0)
	local groundParameters, exposureParameters = Application.createRaycastParameters(environment.RaycastParams.new, function()
		return environment.Enum.RaycastFilterType.Exclude
	end)
	local stats = Lifecycle.createStats(environment.os.time)
	local gameState = Application.createGameState({
		Storage = storage, Require = environment.require, Players = players, Player = player,
		Workspace = workspace, Clock = clock, Wait = wait, ReadOption = readOption,
	})
	local automation = Application.createAutomation({
		Player = player, Players = players, Round = gameState.Round, Quest = gameState.Quest,
		Workspace = workspace, Heartbeat = runService.Heartbeat, GroundParameters = groundParameters,
		ExposureParameters = exposureParameters, Clock = clock, Wait = wait, NewVector = vector,
		NewFrame = frame, Zero = zero, TypeOf = environment.typeof, ReadOption = readOption,
		ReadNumber = readNumber, IsRunning = isRunning, Ping = ping, Touch = environment.firetouchinterest,
	})
	local controllers = Application.createControllers({
		Player = player, Players = players, Round = gameState.Round, Mover = automation.Mover,
		NewInstance = environment.Instance.new, RunService = runService, Workspace = workspace, Input = input,
		KeyCodes = environment.Enum.KeyCode, NewVector = vector, Zero = zero, ReadOption = readOption,
		ReadNumber = readNumber, IsRunning = isRunning, Clock = clock, Ping = ping, Wait = wait, Stats = stats,
		NewFrame = frame, LookAt = environment.CFrame.lookAt, GroundParameters = groundParameters, Log = log,
		Weapons = gameState.Weapons, HookCache = Hooks.cache(environment),
	})
	local visual = Application.createVisuals({
		Player = player, Players = players, Round = gameState.Round, Options = options, CoreGui = coreGui,
		Lighting = lighting, NewColor = environment.Color3.new, NewInstance = environment.Instance.new,
		NewUDim2 = environment.UDim2.new, NewVector = vector, NewVector2 = environment.Vector2.new,
		DepthMode = function() return environment.Enum.HighlightDepthMode.AlwaysOnTop end,
		Font = function() return environment.Enum.Font.GothamBold end,
		Drawing = environment.Drawing, TypeOf = environment.typeof, ReadOption = readOption, ReadNumber = readNumber,
		Workspace = workspace, RunService = runService, SetFpsCap = environment.setfpscap, Throttle = throttle,
		GetSettings = function() return environment.settings() end,
		LowestQuality = function() return environment.Enum.QualityLevel.Level01 end,
	})
	visual.Esp.Notify = function(message) Interface.notify(library, message) end
	local support = Application.createSupport({
		Player = player, Players = players, Game = gameObject, Workspace = workspace, Event = gameState.Event,
		Stats = stats, Teleport = teleport, Http = http, DateTime = environment.DateTime, ReadOption = readOption,
		Request = environment.request, Clock = clock, Time = environment.os.time, Log = log, Random = environment.math.random,
		Options = options, TypeOf = environment.typeof, KeyCodes = environment.Enum.KeyCode,
		FromHex = environment.Color3.fromHex, Throttle = throttle, IsFolder = environment.isfolder,
		MakeFolder = environment.makefolder, WriteFile = environment.writefile, ListFiles = environment.listfiles,
		GetConnections = environment.getconnections, FireSignal = environment.firesignal,
	})
	local interface: any
	local function prepareInterface()
		throttle()
		interface = Application.createInterface({
			Library = library, Options = options, State = state, Player = player, Players = players,
			ReadOption = readOption, Input = input, Movement = controllers.Movement, Round = gameState.Round,
			Combat = controllers.Combat, Mover = automation.Mover, Farm = automation.Farm, Event = gameState.Event, Visuals = visual.Visuals,
			Settings = visual.Settings, Support = support, Locations = automation.Locations,
			Spawn = environment.task.spawn, Protect = protect, Http = http, IsFolder = environment.isfolder,
			MakeFolder = environment.makefolder, IsFile = environment.isfile, ReadFile = environment.readfile,
			WriteFile = environment.writefile, DeleteFile = environment.delfile, Clipboard = environment.setclipboard,
			NewFrame = frame, NewVector = vector, Zero = zero, NewColor = environment.Color3.new,
			NewVector2 = environment.Vector2.new, NewUDim2 = environment.UDim2.new,
			MenuKey = environment.Enum.KeyCode.RightShift, Keybind = keybind, Print = environment.print,
			Throttle = throttle, DeferSettings = true,
		})
		return interface
	end
	local mobileHandle: any
	local function unload()
		pcall(function() controllers.Combat.HitboxRestore() end)
		if mobileHandle then
			pcall(mobileHandle.Destroy)
			mobileHandle = nil
		end
		Lifecycle.unload({
			State = state, Mover = automation.Mover, Farm = automation.Farm, Movement = controllers.Movement,
			Hooks = controllers.Hooks, Esp = visual.Esp, Visuals = visual.Visuals, Settings = visual.Settings,
			Spectate = support.Spectate, LocalParts = function() return Characters.localParts(player) end,
			Round = gameState.Round, Library = library,
		})
	end
	local function restoreConfig()
		Config.restore(support.Config, support.Paths, function(path)
			return Config.readJson(http, environment.isfile, environment.readfile, path)
		end, options, environment)
	end
	Application.runRuntime({
		State = state, Round = gameState.Round, Farm = automation.Farm, Combat = controllers.Combat, Gameplay = gameplay,
		Mover = automation.Mover, Movement = controllers.Movement, Support = support, Esp = visual.Esp,
		Player = player, Players = players, Workspace = workspace, RunService = runService, Input = input,
		GuiService = guiService, Library = library, Quest = gameState.Quest, Event = gameState.Event,
		ReadOption = readOption, ReadNumber = readNumber, Ready = ready, Options = options, Keybind = keybind,
		Jumping = function() return environment.Enum.HumanoidStateType.Jumping end,
		MouseButton = function() return environment.Enum.UserInputType.MouseButton1 end,
		KeyCodes = function() return environment.Enum.KeyCode end, NewFrame = frame, NewVector = vector,
		Zero = zero, Zero2 = environment.Vector2.new(0, 0), VirtualUser = virtualUser, Game = gameObject, Teleport = teleport, Stats = stats,
		SummaryTimer = {}, Hooks = controllers.Hooks, VisualsStep = visual.VisualsStep,
		MovementStep = controllers.MovementStep, IsRunning = isRunning, Clock = clock, Log = log, Wait = wait,
		Spawn = environment.task.spawn, Protect = protect, Delay = environment.task.delay,
		Notify = function(message) Interface.notify(library, message) end, PrepareInterface = prepareInterface,
		QueueTeleport = environment.queue_on_teleport, Unload = unload, RestoreConfig = restoreConfig,
	})
	Lifecycle.finishSession(state, {
		Stats = stats, Combat = controllers.Combat, Spectate = support.Spectate, Opti = visual.Settings,
		ESP = visual.Esp, Round = gameState.Round, Quest = gameState.Quest, Server = support.Server,
		Move = controllers.Movement, SilentAim = controllers.Hooks, Mover = automation.Mover,
		Event = gameState.Event, Config = support.Config, Farm = automation.Farm, Webhook = support.Webhook,
		Popups = support.Popups, World = visual.Visuals,
	}, environment.os.date)
	pcall(function() library:SetTheme("Cobalt") end)
	interface.Window:SelectTab(1)

	-- Panic helper

	local function panic()
		Lifecycle.panic({
			Options = options,
			Mover = automation and automation.Mover,
			Farm = automation and automation.Farm,
			Movement = controllers and controllers.Movement,
			Combat = controllers and controllers.Combat,
			Player = player,
			Notify = function(msg) Interface.notify(library, msg) end,
		})
	end

	-- Quick panel (touch-friendly)
	do

		local okMobile, mobileResult = pcall(Mobile.create, {
			Player = player,
			Options = options,
			Combat = controllers and controllers.Combat,
			ReadNumber = readNumber,
			Library = library,
			Window = function() return interface and interface.Window end,
			Input = input,
			Panic = panic,
			Notify = function(message) Interface.notify(library, message) end,
		})
		if okMobile then
			mobileHandle = mobileResult
		else
			log("Quick panel failed: " .. tostring(mobileResult))
		end
	end


	-- Runtime extras: godmode / invis / evade / hitbox
	environment.task.spawn(function()
		local wasInvisible = false
		while isRunning() do
			pcall(function()
				if readOption("Godmode", false) then
					Movement.applyGodmode(player, true)
				end
				local wantInvis = readOption("Invisibility", false)
				if wantInvis then
					Movement.applyInvisibility(player, true)
					wasInvisible = true
				elseif wasInvisible then
					Movement.applyInvisibility(player, false)
					wasInvisible = false
				end
				local combatController = controllers and controllers.Combat
				if combatController and gameState then
					if not combatController.Flinging then
						Movement.autoEvadeTick({
							ReadOption = readOption,
							ReadNumber = readNumber,
							Round = gameState.Round,
							Player = player,
						})
					end
					if readOption("HitboxExpand", false) and combatController.HitboxExpand then
						combatController.HitboxExpand(readNumber("HitboxSize", 6))
					elseif combatController.HitboxActive and combatController.HitboxRestore then
						combatController.HitboxRestore()
					end
				end
			end)
			wait(0.2)
		end
	end)

	-- anti fling must run every frame, a 0.2s tick is far too slow to stop a fling
	table.insert(state.Connections, runService.Heartbeat:Connect(function()
		if readOption("AntiFling", false) and not (controllers.Combat and controllers.Combat.Flinging) then
			pcall(Movement.antiFlingTick, player)
		end
	end))

	Interface.notify(library, "Apex Hub ready  ·  MM2")
	return diagnostics
end



-- ============================================================
-- Mobile / Quick Panel GUI  (tabbed, animated, draggable)
-- ============================================================

function Mobile.create(dependencies)
	local player = dependencies.Player
	local options = dependencies.Options or {}
	local notify = dependencies.Notify or function() end
	local TweenService = game:GetService("TweenService")
	local UserInputService = dependencies.Input or game:GetService("UserInputService")
	local playerGui = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui")

	local hiddenRoot
	pcall(function()
		if gethui then hiddenRoot = gethui() end
	end)
	local parent = hiddenRoot or playerGui

	-- kill leftovers from a previous execution
	for _, container in ipairs({ parent, playerGui }) do
		for _, child in ipairs(container:GetChildren()) do
			if child.Name == "ApexMobile" then
				pcall(function() child:Destroy() end)
			end
		end
	end

	local C = {
		Bg = Color3.fromRGB(11, 12, 19),
		Panel = Color3.fromRGB(16, 18, 28),
		Row = Color3.fromRGB(23, 26, 39),
		RowHover = Color3.fromRGB(29, 33, 49),
		RowOn = Color3.fromRGB(26, 31, 54),
		Stroke = Color3.fromRGB(42, 48, 72),
		Text = Color3.fromRGB(236, 239, 250),
		Sub = Color3.fromRGB(139, 147, 178),
		Muted = Color3.fromRGB(88, 96, 128),
		Accent = Color3.fromRGB(99, 115, 255),
		Accent2 = Color3.fromRGB(146, 92, 255),
		On = Color3.fromRGB(64, 208, 148),
		Off = Color3.fromRGB(48, 53, 76),
		Danger = Color3.fromRGB(240, 82, 100),
		Warn = Color3.fromRGB(242, 178, 72),
	}

	local alive = true
	local connections = {}
	local syncers = {}

	local function track(connection)
		table.insert(connections, connection)
		return connection
	end

	local function new(class, props, parentObject)
		local object = Instance.new(class)
		for key, value in pairs(props or {}) do
			object[key] = value
		end
		if parentObject then object.Parent = parentObject end
		return object
	end

	local function tween(object, props, duration, style)
		pcall(function()
			TweenService:Create(object, TweenInfo.new(duration or 0.16, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
		end)
	end

	local function corner(object, radius)
		return new("UICorner", { CornerRadius = UDim.new(0, radius) }, object)
	end

	local function stroke(object, color, thickness, transparency)
		return new("UIStroke", {
			Color = color,
			Thickness = thickness or 1,
			Transparency = transparency or 0,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, object)
	end

	local function text(parentObject, props)
		props.BackgroundTransparency = 1
		props.BorderSizePixel = 0
		return new("TextLabel", props, parentObject)
	end

	-- ---------- root ----------
	local screen = new("ScreenGui", {
		Name = "ApexMobile",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		DisplayOrder = 999,
	})
	local okParent = pcall(function() screen.Parent = parent end)
	if not okParent or not screen.Parent then screen.Parent = playerGui end

	local viewport = screen.AbsoluteSize
	if viewport.X < 100 or viewport.Y < 100 then viewport = Vector2.new(1280, 720) end

	local panelW = math.min(332, viewport.X - 16)
	local panelH = math.min(486, viewport.Y - 24)
	local HEADER_H, TABS_H, FOOTER_H = 62, 46, 62

	-- soft shadow (plain frames: no asset ids needed)
	local shadow = new("Frame", {
		Name = "Shadow",
		Size = UDim2.fromOffset(panelW + 14, panelH + 14),
		Position = UDim2.fromOffset(math.max(8, viewport.X - panelW - 12) - 7, math.max(12, (viewport.Y - panelH) / 2) - 3),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.8,
		BorderSizePixel = 0,
		Visible = UserInputService.TouchEnabled,
	}, screen)
	corner(shadow, 22)

	local panel = new("Frame", {
		Name = "Panel",
		Size = UDim2.fromOffset(panelW, panelH),
		Position = UDim2.fromOffset(math.max(8, viewport.X - panelW - 12), math.max(12, (viewport.Y - panelH) / 2)),
		BackgroundColor3 = C.Bg,
		BorderSizePixel = 0,
		Active = true,
		ClipsDescendants = true,
		Visible = UserInputService.TouchEnabled,
	}, screen)
	corner(panel, 16)
	local panelStroke = stroke(panel, C.Stroke, 1.2, 0)
	new("UIGradient", {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, C.Accent),
			ColorSequenceKeypoint.new(1, C.Accent2),
		}),
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.55),
			NumberSequenceKeypoint.new(0.35, 0.9),
			NumberSequenceKeypoint.new(1, 0.9),
		}),
	}, panelStroke)
	local panelScale = new("UIScale", { Scale = 1 }, panel)

	-- keep the shadow glued to the panel
	local function syncShadow()
		shadow.Size = UDim2.fromOffset(panel.AbsoluteSize.X + 14, panel.AbsoluteSize.Y + 14)
		local position = panel.Position
		shadow.Position = UDim2.fromOffset(position.X.Offset - 7, position.Y.Offset - 3)
		shadow.Visible = panel.Visible
	end
	track(panel:GetPropertyChangedSignal("Position"):Connect(syncShadow))
	track(panel:GetPropertyChangedSignal("Visible"):Connect(syncShadow))

	-- ---------- header ----------
	local header = new("Frame", {
		Name = "Header",
		Size = UDim2.new(1, 0, 0, HEADER_H),
		BackgroundColor3 = C.Panel,
		BorderSizePixel = 0,
		Active = true,
	}, panel)
	new("UIGradient", { Color = ColorSequence.new(C.Panel, C.Bg), Rotation = 90 }, header)

	local logo = new("Frame", {
		Size = UDim2.fromOffset(36, 36),
		Position = UDim2.fromOffset(14, 13),
		BackgroundColor3 = C.Accent,
		BorderSizePixel = 0,
	}, header)
	corner(logo, 10)
	new("UIGradient", { Color = ColorSequence.new(C.Accent, C.Accent2), Rotation = 45 }, logo)
	text(logo, {
		Size = UDim2.new(1, 0, 1, 0), Text = "A", TextSize = 19, Font = Enum.Font.GothamBlack,
		TextColor3 = Color3.new(1, 1, 1),
	})

	text(header, {
		Position = UDim2.fromOffset(60, 11), Size = UDim2.new(1, -130, 0, 20),
		Text = "APEX HUB", TextSize = 15, Font = Enum.Font.GothamBold, TextColor3 = C.Text,
		TextXAlignment = Enum.TextXAlignment.Left,
	})

	local statusDot = new("Frame", {
		Position = UDim2.fromOffset(61, 38), Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = C.Off, BorderSizePixel = 0,
	}, header)
	corner(statusDot, 4)

	local subtitle = text(header, {
		Position = UDim2.fromOffset(76, 33), Size = UDim2.new(1, -140, 0, 18),
		Text = "Murder Mystery 2  ·  all features off", TextSize = 11, Font = Enum.Font.Gotham,
		TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
	})

	local minimize = new("TextButton", {
		Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, -46, 0, 15),
		BackgroundColor3 = C.Row, AutoButtonColor = false, Text = "–", TextSize = 20,
		Font = Enum.Font.GothamBold, TextColor3 = C.Sub, BorderSizePixel = 0,
	}, header)
	corner(minimize, 9)
	stroke(minimize, C.Stroke, 1, 0.5)
	track(minimize.MouseEnter:Connect(function() tween(minimize, { BackgroundColor3 = C.RowHover, TextColor3 = C.Text }, 0.1) end))
	track(minimize.MouseLeave:Connect(function() tween(minimize, { BackgroundColor3 = C.Row, TextColor3 = C.Sub }, 0.1) end))

	new("Frame", {
		Position = UDim2.new(0, 0, 0, HEADER_H - 1), Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = C.Stroke, BackgroundTransparency = 0.45, BorderSizePixel = 0,
	}, panel)

	-- ---------- launcher ----------
	local launcher = new("TextButton", {
		Name = "Launcher",
		Size = UDim2.fromOffset(48, 48),
		Position = UDim2.fromOffset(viewport.X - 64, math.max(12, viewport.Y * 0.5 - 24)),
		BackgroundColor3 = C.Accent, AutoButtonColor = false, Text = "A", TextSize = 20,
		Font = Enum.Font.GothamBlack, TextColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		Visible = not panel.Visible,
	}, screen)
	corner(launcher, 24)
	stroke(launcher, Color3.new(1, 1, 1), 1, 0.8)
	new("UIGradient", { Color = ColorSequence.new(C.Accent, C.Accent2), Rotation = 45 }, launcher)

	local function setPanelVisible(visible)
		if visible then
			local vp = screen.AbsoluteSize
			local size = panel.AbsoluteSize
			local pos = panel.AbsolutePosition
			panel.Position = UDim2.fromOffset(
				math.clamp(pos.X, 0, math.max(0, vp.X - size.X)),
				math.clamp(pos.Y, 0, math.max(0, vp.Y - size.Y))
			)
			panelScale.Scale = 0.94
			panel.Visible = true
			launcher.Visible = false
			tween(panelScale, { Scale = 1 }, 0.2, Enum.EasingStyle.Back)
		else
			panel.Visible = false
			launcher.Visible = true
		end
	end

	-- ---------- dragging ----------
	local function makeDraggable(handle, target, onTap)
		local dragging, moved = false, false
		local startPoint, startPosition
		track(handle.InputBegan:Connect(function(input)
			local kind = input.UserInputType
			if kind == Enum.UserInputType.Touch or kind == Enum.UserInputType.MouseButton1 then
				dragging, moved = true, false
				startPoint = input.Position
				startPosition = target.Position
			end
		end))
		track(UserInputService.InputChanged:Connect(function(input)
			if not dragging then return end
			local kind = input.UserInputType
			if kind ~= Enum.UserInputType.Touch and kind ~= Enum.UserInputType.MouseMovement then return end
			local delta = input.Position - startPoint
			if not moved and delta.Magnitude > 6 then moved = true end
			if not moved then return end
			local vp, size = screen.AbsoluteSize, target.AbsoluteSize
			target.Position = UDim2.fromOffset(
				math.clamp(startPosition.X.Offset + delta.X, 0, math.max(0, vp.X - size.X)),
				math.clamp(startPosition.Y.Offset + delta.Y, 0, math.max(0, vp.Y - size.Y))
			)
		end))
		track(UserInputService.InputEnded:Connect(function(input)
			local kind = input.UserInputType
			if not dragging then return end
			if kind == Enum.UserInputType.Touch or kind == Enum.UserInputType.MouseButton1 then
				dragging = false
				if not moved and onTap then onTap() end
			end
		end))
	end

	makeDraggable(header, panel)
	makeDraggable(launcher, launcher, function() setPanelVisible(true) end)
	track(minimize.Activated:Connect(function() setPanelVisible(false) end))

	-- ---------- content definition ----------
	local function flingPower()
		return dependencies.ReadNumber and dependencies.ReadNumber("FlingPower", 180) or 180
	end
	local function combatCall(method, ...)
		local combat = dependencies.Combat
		if not (combat and combat[method]) then return false, "Combat unavailable" end
		return combat[method](...)
	end

	local tabDefs = {
		{
			Name = "Main",
			Items = {
				{ Header = "FARMING" },
				{ Toggle = "AutoCoins", Label = "Auto Farm Coins" },
				{ Toggle = "AutoGrabGun", Label = "Auto Grab Gun" },
				{ Header = "SURVIVAL" },
				{ Toggle = "AutoEvade", Label = "Auto Evade Murderer" },
				{ Toggle = "AntiFling", Label = "Anti Fling" },
				{ Toggle = "Godmode", Label = "Godmode" },
				{ Toggle = "Invisibility", Label = "Invisibility" },
			},
		},
		{
			Name = "Combat",
			Items = {
				{ Header = "AUTOMATION" },
				{ Toggle = "KillAura", Label = "Kill Aura" },
				{ Toggle = "AutoKillAll", Label = "Auto Kill All" },
				{ Toggle = "AutoKillSheriff", Label = "Auto Kill Sheriff" },
				{ Toggle = "AutoFlingSheriff", Label = "Auto Fling Sheriff" },
				{ Toggle = "AutoFlingMurderer", Label = "Auto Fling Murderer" },
				{ Toggle = "AutoShoot", Label = "Auto Shoot" },
				{ Toggle = "Triggerbot", Label = "Triggerbot" },
				{ Header = "AIM" },
				{ Toggle = "KnifeSilentAim", Label = "Knife Silent Aim" },
				{ Toggle = "GunSilentAim", Label = "Gun Silent Aim" },
				{ Toggle = "HitboxExpand", Label = "Hitbox Expand" },
				{ Header = "ACTIONS" },
				{ Action = "Fling Murderer", Color = C.Danger, Run = function() return combatCall("FlingMurderer", flingPower()) end },
				{ Action = "Fling Sheriff", Color = C.Danger, Run = function() return combatCall("FlingSheriff", flingPower()) end },
				{ Action = "Fling All", Color = C.Danger, Run = function() return combatCall("FlingAll", flingPower()) end },
				{ Action = "Grab Gun", Color = C.Warn, Run = function() return combatCall("GrabGun") end },
			},
		},
		{
			Name = "Visual",
			Items = {
				{ Header = "ESP" },
				{ Toggle = "EspOn", Label = "Player ESP" },
				{ Toggle = "EspCoins", Label = "Coins" },
				{ Toggle = "EspTraps", Label = "Traps" },
				{ Toggle = "EspTracers", Label = "Tracers" },
				{ Header = "WORLD" },
				{ Toggle = "Fullbright", Label = "Fullbright" },
				{ Toggle = "LowGraphics", Label = "Low Graphics" },
			},
		},
		{
			Name = "Move",
			Items = {
				{ Header = "MOVEMENT" },
				{ Toggle = "Fly", Label = "Fly" },
				{ Toggle = "Noclip", Label = "Noclip" },
				{ Toggle = "SpeedOn", Label = "Speed" },
				{ Toggle = "JumpOn", Label = "Jump Power" },
				{ Toggle = "InfJump", Label = "Infinite Jump" },
				{ Toggle = "ClickTp", Label = "Click Teleport" },
			},
		},
	}

	-- ---------- segmented tab bar ----------
	local count = #tabDefs
	local segment = new("Frame", {
		Name = "Tabs",
		Position = UDim2.fromOffset(12, HEADER_H + 8),
		Size = UDim2.new(1, -24, 0, 32),
		BackgroundColor3 = C.Row,
		BorderSizePixel = 0,
	}, panel)
	corner(segment, 10)
	stroke(segment, C.Stroke, 1, 0.55)

	local indicator = new("Frame", {
		Size = UDim2.new(1 / count, -6, 1, -6),
		Position = UDim2.new(0, 3, 0, 3),
		BackgroundColor3 = C.Accent,
		BorderSizePixel = 0,
		ZIndex = 1,
	}, segment)
	corner(indicator, 8)
	new("UIGradient", { Color = ColorSequence.new(C.Accent, C.Accent2), Rotation = 0 }, indicator)

	local content = new("Frame", {
		Name = "Content",
		Position = UDim2.fromOffset(0, HEADER_H + TABS_H + 8),
		Size = UDim2.new(1, 0, 1, -(HEADER_H + TABS_H + 8 + FOOTER_H)),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
	}, panel)

	local pages, tabButtons = {}, {}

	local function selectTab(index)
		for i, page in ipairs(pages) do
			page.Visible = (i == index)
			tween(tabButtons[i], { TextColor3 = (i == index) and Color3.new(1, 1, 1) or C.Sub }, 0.14)
		end
		tween(indicator, { Position = UDim2.new((index - 1) / count, 3, 0, 3) }, 0.2, Enum.EasingStyle.Quint)
	end

	local function readToggle(name)
		local option = options[name]
		return option ~= nil and option.Value == true
	end

	local function buildHeaderRow(page, item, order)
		local holder = new("Frame", {
			Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, LayoutOrder = order,
		}, page)
		text(holder, {
			Position = UDim2.fromOffset(4, 8), Size = UDim2.new(1, -8, 0, 14), Text = item.Header,
			TextSize = 10, Font = Enum.Font.GothamBold, TextColor3 = C.Muted, TextXAlignment = Enum.TextXAlignment.Left,
		})
	end

	local function buildToggleRow(page, item, order)
		local option = options[item.Toggle]
		local row = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = C.Row, AutoButtonColor = false, Text = "",
			BorderSizePixel = 0, LayoutOrder = order,
		}, page)
		corner(row, 10)
		local rowStroke = stroke(row, C.Stroke, 1, 0.6)

		local name = text(row, {
			Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -78, 1, 0), Text = item.Label,
			TextSize = 13, Font = Enum.Font.GothamMedium,
			TextColor3 = option and C.Text or C.Muted, TextXAlignment = Enum.TextXAlignment.Left,
		})

		local track_ = new("Frame", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
			Size = UDim2.fromOffset(40, 22), BackgroundColor3 = C.Off, BorderSizePixel = 0,
		}, row)
		corner(track_, 11)
		local knob = new("Frame", {
			AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0),
			Size = UDim2.fromOffset(16, 16), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
		}, track_)
		corner(knob, 8)

		local shown = nil
		local hovering = false
		local function paint(state)
			if shown == state then return end
			shown = state
			tween(track_, { BackgroundColor3 = state and C.On or C.Off })
			tween(knob, { Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) }, 0.18, Enum.EasingStyle.Back)
			tween(row, { BackgroundColor3 = state and C.RowOn or (hovering and C.RowHover or C.Row) })
			tween(rowStroke, { Color = state and C.Accent or C.Stroke, Transparency = state and 0.55 or 0.6 })
			tween(name, { TextColor3 = state and C.Text or (option and C.Text or C.Muted) })
		end

		track(row.MouseEnter:Connect(function()
			hovering = true
			if not shown then tween(row, { BackgroundColor3 = C.RowHover }, 0.1) end
		end))
		track(row.MouseLeave:Connect(function()
			hovering = false
			if not shown then tween(row, { BackgroundColor3 = C.Row }, 0.1) end
		end))

		track(row.Activated:Connect(function()
			local current = options[item.Toggle]
			if not (current and current.SetValue) then
				notify(item.Label .. " is unavailable")
				return
			end
			local target = not readToggle(item.Toggle)
			local ok = pcall(function() current:SetValue(target) end)
			if ok then paint(target) end
		end))

		table.insert(syncers, function()
			local state = readToggle(item.Toggle)
			paint(state)
			return state
		end)
	end

	local function buildActionRow(page, item, order)
		local tint = item.Color or C.Accent
		local button = new("TextButton", {
			Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.Row, AutoButtonColor = false, Text = item.Action,
			TextSize = 13, Font = Enum.Font.GothamBold, TextColor3 = tint, BorderSizePixel = 0, LayoutOrder = order,
		}, page)
		corner(button, 10)
		stroke(button, tint, 1, 0.55)
		track(button.MouseEnter:Connect(function() tween(button, { BackgroundColor3 = C.RowHover }, 0.1) end))
		track(button.MouseLeave:Connect(function() tween(button, { BackgroundColor3 = C.Row }, 0.1) end))
		local busy = false
		track(button.Activated:Connect(function()
			if busy then return end
			busy = true
			button.Text = item.Action .. "  ·  …"
			tween(button, { BackgroundColor3 = tint, TextColor3 = Color3.new(1, 1, 1) }, 0.08)
			task.spawn(function()
				local ok, result, reason = pcall(item.Run)
				if not ok then
					notify(item.Action .. ": " .. tostring(result))
				elseif result == false then
					notify(item.Action .. ": " .. tostring(reason or "failed"))
				end
				button.Text = item.Action
				tween(button, { BackgroundColor3 = C.Row, TextColor3 = tint }, 0.2)
				busy = false
			end)
		end))
	end

	for index, definition in ipairs(tabDefs) do
		local tabButton = new("TextButton", {
			Size = UDim2.new(1 / count, 0, 1, 0), Position = UDim2.new((index - 1) / count, 0, 0, 0),
			BackgroundTransparency = 1, AutoButtonColor = false, Text = definition.Name, TextSize = 12,
			Font = Enum.Font.GothamBold, TextColor3 = C.Sub, BorderSizePixel = 0, ZIndex = 2,
		}, segment)
		tabButtons[index] = tabButton

		local page = new("ScrollingFrame", {
			Name = definition.Name,
			Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
			ScrollBarThickness = 3, ScrollBarImageColor3 = C.Accent, CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
			Visible = false,
		}, content)
		new("UIPadding", {
			PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14),
			PaddingTop = UDim.new(0, 0), PaddingBottom = UDim.new(0, 10),
		}, page)
		new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, page)
		pages[index] = page

		for order, item in ipairs(definition.Items) do
			if item.Header then
				buildHeaderRow(page, item, order)
			elseif item.Toggle then
				buildToggleRow(page, item, order)
			else
				buildActionRow(page, item, order)
			end
		end

		track(tabButton.Activated:Connect(function() selectTab(index) end))
	end

	-- ---------- footer ----------
	new("Frame", {
		AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, -FOOTER_H), Size = UDim2.new(1, 0, 0, 1),
		BackgroundColor3 = C.Stroke, BackgroundTransparency = 0.45, BorderSizePixel = 0,
	}, panel)

	local footer = new("Frame", {
		Name = "Footer", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 0, FOOTER_H), BackgroundColor3 = C.Panel, BorderSizePixel = 0,
	}, panel)
	new("UIPadding", {
		PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
		PaddingTop = UDim.new(0, 11), PaddingBottom = UDim.new(0, 11),
	}, footer)
	new("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
	}, footer)

	local function footerButton(label, color, filled, order, callback)
		local button = new("TextButton", {
			Size = UDim2.new(0.5, -4, 1, 0), BackgroundColor3 = filled and color or C.Row, AutoButtonColor = false,
			Text = label, TextSize = 13, Font = Enum.Font.GothamBold,
			TextColor3 = filled and Color3.new(1, 1, 1) or color, BorderSizePixel = 0, LayoutOrder = order,
		}, footer)
		corner(button, 10)
		if filled then
			new("UIGradient", { Color = ColorSequence.new(C.Accent, C.Accent2), Rotation = 0 }, button)
		else
			stroke(button, color, 1, 0.5)
		end
		track(button.Activated:Connect(function()
			tween(button, { BackgroundTransparency = 0.45 }, 0.07)
			task.delay(0.12, function() tween(button, { BackgroundTransparency = 0 }, 0.15) end)
			pcall(callback)
		end))
		return button
	end

	footerButton("PANIC", C.Danger, false, 1, function()
		if dependencies.Panic then dependencies.Panic() end
		for _, sync in ipairs(syncers) do pcall(sync) end
	end)

	footerButton("Full Menu", C.Accent, true, 2, function()
		local window = dependencies.Window and dependencies.Window() or nil
		local library = dependencies.Library
		window = window or (library and library._waveWindow)
		local opened = false
		if window then
			for _, method in ipairs({ "Minimize", "Show", "Open", "Toggle" }) do
				if type(window[method]) == "function" then
					opened = pcall(window[method], window)
					if opened then break end
				end
			end
		end
		if not opened and library and type(library.Toggle) == "function" then
			opened = pcall(library.Toggle, library)
		end
		if not opened then notify("Press RightShift to open the full menu") end
	end)

	selectTab(1)
	syncShadow()

	-- ---------- state sync ----------
	task.spawn(function()
		while alive and screen.Parent do
			local active = 0
			for _, sync in ipairs(syncers) do
				local ok, state = pcall(sync)
				if ok and state then active = active + 1 end
			end
			subtitle.Text = "Murder Mystery 2  ·  " .. (active == 0 and "all features off" or (tostring(active) .. " active"))
			tween(statusDot, { BackgroundColor3 = active == 0 and C.Off or C.On }, 0.2)
			task.wait(0.25)
		end
	end)

	return {
		Gui = screen,
		Show = function() setPanelVisible(true) end,
		Hide = function() setPanelVisible(false) end,
		Destroy = function()
			alive = false
			for _, connection in ipairs(connections) do
				pcall(function() connection:Disconnect() end)
			end
			pcall(function() screen:Destroy() end)
		end,
	}
end


local exports = {
	Farm = Farm,
	Appearance = Appearance,
	Movement = Movement,
	Options = Options,
	Lifecycle = Lifecycle,
	Characters = Characters,
	Network = Network,
	Round = Round,
	Inventory = Inventory,
	Quest = Quest,
	Event = Event,
	Popups = Popups,
	Spectate = Spectate,
	Server = Server,
	Webhook = Webhook,
	Esp = Esp,
	Hooks = Hooks,
	Interface = Interface,
	Combat = Combat,
	Config = Config,
	Application = Application,
	Settings = Settings,
	Mobile = Mobile,
}

local host = getfenv()
if host.game then return Application.start(host) end
return exports
