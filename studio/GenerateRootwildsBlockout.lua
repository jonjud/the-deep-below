--!strict
-- THE DEEP BELOW — ROOTWILDS greybox generator
-- Run from Roblox Studio's Command Bar.
-- Re-running this script replaces only Workspace/TDB_BLOCKOUT_ROOTWILDS.

local Workspace = game:GetService("Workspace")

local ROOT_NAME = "TDB_BLOCKOUT_ROOTWILDS"
local oldRoot = Workspace:FindFirstChild(ROOT_NAME)
if oldRoot then
	oldRoot:Destroy()
end

local root = Instance.new("Folder")
root.Name = ROOT_NAME
root.Parent = Workspace

local geometry = Instance.new("Folder")
geometry.Name = "Geometry"
geometry.Parent = root

local markers = Instance.new("Folder")
markers.Name = "POIMarkers"
markers.Parent = root

local props = Instance.new("Folder")
props.Name = "Props"
props.Parent = root

local COLORS = {
	Ground = Color3.fromRGB(54, 91, 67),
	Path = Color3.fromRGB(105, 91, 69),
	Rock = Color3.fromRGB(67, 76, 82),
	Root = Color3.fromRGB(91, 66, 48),
	MushroomStem = Color3.fromRGB(207, 196, 157),
	MushroomCap = Color3.fromRGB(170, 93, 150),
	MushroomGlow = Color3.fromRGB(123, 217, 185),
	Water = Color3.fromRGB(65, 190, 194),
	Waterfall = Color3.fromRGB(113, 220, 225),
	Marker = Color3.fromRGB(255, 211, 96),
	MarkerOptional = Color3.fromRGB(127, 196, 255),
}

local function makePart(
	parent: Instance,
	name: string,
	size: Vector3,
	cframe: CFrame,
	color: Color3,
	material: Enum.Material,
	transparency: number?
): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cframe
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Color = color
	p.Material = material
	p.Transparency = transparency or 0
	p.Parent = parent
	return p
end

local function makePath(name: string, a: Vector3, b: Vector3, width: number, color: Color3?)
	local startPos = Vector3.new(a.X, 1.2, a.Z)
	local endPos = Vector3.new(b.X, 1.2, b.Z)
	local distance = (endPos - startPos).Magnitude
	if distance < 1 then
		return
	end

	makePart(
		geometry,
		name,
		Vector3.new(width, 2.4, distance),
		CFrame.lookAt((startPos + endPos) * 0.5, endPos),
		color or COLORS.Path,
		Enum.Material.Ground
	)
end

local function makeMarker(id: string, label: string, position: Vector3, optional: boolean?)
	local marker = makePart(
		markers,
		"POI_" .. id,
		Vector3.new(7, 7, 7),
		CFrame.new(position),
		optional and COLORS.MarkerOptional or COLORS.Marker,
		Enum.Material.Neon,
		0.18
	)
	marker.Shape = Enum.PartType.Ball
	marker.CanCollide = false
	marker:SetAttribute("POI_ID", id)
	marker:SetAttribute("DisplayName", label)

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "POILabel"
	billboard.Size = UDim2.fromOffset(190, 42)
	billboard.StudsOffset = Vector3.new(0, 7, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = marker

	local text = Instance.new("TextLabel")
	text.BackgroundColor3 = Color3.fromRGB(24, 31, 29)
	text.BackgroundTransparency = 0.15
	text.BorderSizePixel = 0
	text.Size = UDim2.fromScale(1, 1)
	text.Font = Enum.Font.GothamBold
	text.Text = label
	text.TextColor3 = Color3.fromRGB(255, 255, 255)
	text.TextScaled = true
	text.Parent = billboard

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = text
end

local function makeMushroom(x: number, z: number, scale: number, capColor: Color3?)
	local height = 15 * scale
	local stemDiameter = 4 * scale
	local capDiameter = 19 * scale
	local capHeight = 7 * scale

	local stem = makePart(
		props,
		"MushroomStem",
		Vector3.new(height, stemDiameter, stemDiameter),
		CFrame.new(x, height * 0.5, z) * CFrame.Angles(0, 0, math.rad(90)),
		COLORS.MushroomStem,
		Enum.Material.SmoothPlastic
	)
	stem.Shape = Enum.PartType.Cylinder

	local cap = makePart(
		props,
		"MushroomCap",
		Vector3.new(capDiameter, capHeight, capDiameter),
		CFrame.new(x, height + capHeight * 0.35, z),
		capColor or COLORS.MushroomCap,
		Enum.Material.SmoothPlastic
	)
	cap.Shape = Enum.PartType.Ball

	local glow = makePart(
		props,
		"MushroomGillGlow",
		Vector3.new(1.4 * scale, capDiameter * 0.64, capDiameter * 0.64),
		CFrame.new(x, height - 0.5 * scale, z) * CFrame.Angles(0, 0, math.rad(90)),
		COLORS.MushroomGlow,
		Enum.Material.Neon,
		0.2
	)
	glow.Shape = Enum.PartType.Cylinder
	glow.CanCollide = false
end

local function makeRock(name: string, position: Vector3, size: Vector3, rotationY: number?)
	return makePart(
		props,
		name,
		size,
		CFrame.new(position) * CFrame.Angles(0, math.rad(rotationY or 0), 0),
		COLORS.Rock,
		Enum.Material.Rock
	)
end

local function makeBeam(name: string, a: Vector3, b: Vector3, thickness: number, color: Color3)
	local midpoint = (a + b) * 0.5
	local length = (b - a).Magnitude
	return makePart(
		props,
		name,
		Vector3.new(thickness, thickness, length),
		CFrame.lookAt(midpoint, b),
		color,
		Enum.Material.Wood
	)
end

-- Main cavern floor and rough enclosing rock walls.
makePart(geometry, "RootwildsFloor", Vector3.new(1200, 24, 1000), CFrame.new(0, -12, 0), COLORS.Ground, Enum.Material.Grass)
makePart(geometry, "NorthCavernWall", Vector3.new(1200, 180, 35), CFrame.new(0, 78, -492), COLORS.Rock, Enum.Material.Rock)
makePart(geometry, "SouthCavernWall", Vector3.new(1200, 180, 35), CFrame.new(0, 78, 492), COLORS.Rock, Enum.Material.Rock)
makePart(geometry, "WestCavernWall", Vector3.new(35, 180, 1000), CFrame.new(-592, 78, 0), COLORS.Rock, Enum.Material.Rock)
makePart(geometry, "EastCavernWall", Vector3.new(35, 180, 1000), CFrame.new(592, 78, 0), COLORS.Rock, Enum.Material.Rock)

-- Map anchors. Coordinates match docs/ROOTWILDS_LEVEL_DESIGN.md.
local P = {
	Base = Vector3.new(0, 2, 420),
	Arch = Vector3.new(0, 2, 315),
	Grove = Vector3.new(-35, 2, 165),
	Ford = Vector3.new(-185, 2, 55),
	Hollow = Vector3.new(0, 2, -80),
	Camp = Vector3.new(-250, 2, -165),
	Bloom = Vector3.new(-415, 2, -285),
	Waterfall = Vector3.new(235, 2, -105),
	Echo = Vector3.new(345, 2, -245),
	Gate = Vector3.new(475, 2, -405),
	Survey = Vector3.new(90, 2, -330),
}

-- Main and optional walking routes.
makePath("MainTrail_BaseToArch", P.Base, P.Arch, 42)
makePath("MainTrail_ArchToGrove", P.Arch, P.Grove, 38)
makePath("MainTrail_GroveToFord", P.Grove, P.Ford, 30)
makePath("MainTrail_FordToHollow", P.Ford, P.Hollow, 30)
makePath("MainTrail_HollowToWaterfall", P.Hollow, P.Waterfall, 34)
makePath("OptionalTrail_GroveToCamp", P.Grove, P.Camp, 24)
makePath("OptionalTrail_CampToBloom", P.Camp, P.Bloom, 24)
makePath("HiddenTrail_WaterfallToEcho", P.Waterfall, P.Echo, 20)
makePath("FutureTrail_EchoToGate", P.Echo, P.Gate, 18)
makePath("OptionalTrail_HollowToSurvey", P.Hollow, P.Survey, 18)

-- Root River: transparent water slabs following a broad route.
local waterSegments = {
	{ a = Vector3.new(-220, 0.8, 70), b = Vector3.new(-80, 0.8, 10), width = 34 },
	{ a = Vector3.new(-80, 0.8, 10), b = Vector3.new(65, 0.8, -35), width = 38 },
	{ a = Vector3.new(65, 0.8, -35), b = Vector3.new(225, 0.8, -115), width = 42 },
}
for index, segment in ipairs(waterSegments) do
	local a = segment.a
	local b = segment.b
	local width = segment.width
	local midpoint = (a + b) * 0.5
	local delta = b - a
	local water = makePart(
		geometry,
		"RootRiverSegment_" .. index,
		Vector3.new(width, 1.4, delta.Magnitude),
		CFrame.lookAt(midpoint, b),
		COLORS.Water,
		Enum.Material.Glass,
		0.28
	)
	water.CanCollide = false
end

-- Entrance base and first landmark arch.
makePart(geometry, "ExpeditionBasePad", Vector3.new(150, 3, 110), CFrame.new(0, 1, 425), COLORS.Path, Enum.Material.Ground)
makePart(props, "EntranceArch_Left", Vector3.new(16, 70, 18), CFrame.new(-48, 35, 315), COLORS.Root, Enum.Material.Wood)
makePart(props, "EntranceArch_Right", Vector3.new(16, 70, 18), CFrame.new(48, 35, 315), COLORS.Root, Enum.Material.Wood)
makePart(props, "EntranceArch_Top", Vector3.new(112, 16, 20), CFrame.new(0, 72, 315), COLORS.Root, Enum.Material.Wood)

-- Mushroom Grove: grouped clusters with open walking clearings.
local mushroomClusters = {
	{ -115, 155, 1.3 }, { -80, 115, 0.9 }, { -12, 105, 1.5 },
	{ 45, 180, 1.1 }, { 95, 135, 1.7 }, { 125, 205, 0.8 },
	{ -135, 220, 0.8 }, { -45, 235, 1.2 }, { 38, 245, 0.9 },
	{ 145, 75, 1.0 }, { -95, 25, 1.0 }, { 70, 25, 1.2 },
}
for _, item in ipairs(mushroomClusters) do
	makeMushroom(item[1], item[2], item[3])
end

-- Great Hollow: framing pillars and root-like beams around a central clearing.
makeRock("HollowPillar_West", Vector3.new(-190, 55, -100), Vector3.new(30, 110, 34), 12)
makeRock("HollowPillar_East", Vector3.new(185, 62, -120), Vector3.new(34, 124, 34), -8)
makeRock("HollowPillar_North", Vector3.new(25, 48, -270), Vector3.new(28, 96, 30), 18)
makeBeam("HollowRootBeam_West", Vector3.new(-190, 95, -100), Vector3.new(-70, 125, -165), 15, COLORS.Root)
makeBeam("HollowRootBeam_East", Vector3.new(185, 100, -120), Vector3.new(65, 125, -180), 15, COLORS.Root)

-- River crossing stepping stones.
for index = 1, 5 do
	local x = -195 + index * 18
	local z = 40 + index * 5
	makeRock("FordSteppingStone_" .. index, Vector3.new(x, 3, z), Vector3.new(18, 5, 16), index * 7)
end

-- A visual traversal-anchor placeholder; not a functional rope tool yet.
makePart(props, "RopeAnchorPost_A", Vector3.new(5, 22, 5), CFrame.new(85, 11, -135), COLORS.Root, Enum.Material.Wood)
makePart(props, "RopeAnchorPost_B", Vector3.new(5, 22, 5), CFrame.new(155, 11, -195), COLORS.Root, Enum.Material.Wood)
makeBeam("RopeAnchorCrossbar", Vector3.new(85, 22, -135), Vector3.new(155, 22, -195), 3, COLORS.Root)

-- Old Explorer Camp.
makePart(props, "OldCampPlatform", Vector3.new(70, 3, 55), CFrame.new(-250, 1.5, -165), COLORS.Path, Enum.Material.WoodPlanks)
makePart(props, "OldCampSupplyCrate_A", Vector3.new(12, 12, 12), CFrame.new(-270, 9, -170), COLORS.Root, Enum.Material.Wood)
makePart(props, "OldCampSupplyCrate_B", Vector3.new(10, 10, 10), CFrame.new(-235, 8, -150), COLORS.Root, Enum.Material.Wood)
makePart(props, "OldCampLantern", Vector3.new(4, 10, 4), CFrame.new(-240, 8, -190), COLORS.Marker, Enum.Material.Neon, 0.15)

-- Blooming Grounds: bright plant-like placeholders.
for index = 1, 9 do
	local x = -455 + (index % 3) * 35
	local z = -315 + math.floor(index / 3) * 30
	local bloom = makePart(
		props,
		"BloomingGround_Flower_" .. index,
		Vector3.new(8, 18, 8),
		CFrame.new(x, 9, z),
		Color3.fromRGB(154, 135, 231),
		Enum.Material.Neon,
		0.08
	)
	bloom.Shape = Enum.PartType.Ball
	bloom.CanCollide = false
end

-- Rootfall Waterfall and the hidden chamber behind it.
local waterfall = makePart(
	geometry,
	"RootfallWaterfall",
	Vector3.new(105, 115, 12),
	CFrame.new(245, 58, -145),
	COLORS.Waterfall,
	Enum.Material.Glass,
	0.32
)
waterfall.CanCollide = false

makeRock("WaterfallRock_Left", Vector3.new(175, 48, -150), Vector3.new(36, 95, 42), -15)
makeRock("WaterfallRock_Right", Vector3.new(315, 48, -150), Vector3.new(36, 95, 42), 15)

makePart(geometry, "EchoChamberFloor", Vector3.new(120, 5, 95), CFrame.new(355, 1, -260), COLORS.Path, Enum.Material.Ground)
makeRock("EchoChamberWall_Left", Vector3.new(295, 35, -260), Vector3.new(20, 70, 110), 0)
makeRock("EchoChamberWall_Right", Vector3.new(415, 35, -260), Vector3.new(20, 70, 110), 0)
makePart(props, "ForgottenSurveyArtifact", Vector3.new(10, 18, 10), CFrame.new(355, 12, -275), COLORS.Marker, Enum.Material.Neon, 0.05)

-- Future Sunken Gate: visible teaser beyond the first expedition.
makePart(geometry, "SunkenGatePlatform", Vector3.new(90, 5, 65), CFrame.new(475, 1, -405), COLORS.Rock, Enum.Material.Rock)
makePart(props, "SunkenGate_LeftPillar", Vector3.new(12, 48, 12), CFrame.new(445, 25, -405), COLORS.Rock, Enum.Material.Rock)
makePart(props, "SunkenGate_RightPillar", Vector3.new(12, 48, 12), CFrame.new(505, 25, -405), COLORS.Rock, Enum.Material.Rock)
makePart(props, "SunkenGate_Lintel", Vector3.new(72, 12, 14), CFrame.new(475, 50, -405), COLORS.Rock, Enum.Material.Rock)

-- POI labels. Optional and future markers use a different color.
makeMarker("HUB-01", "Expedition Base", Vector3.new(0, 18, 420))
makeMarker("POI-01", "Entrance Root Arch", Vector3.new(0, 95, 315))
makeMarker("POI-02", "Mushroom Grove", Vector3.new(-35, 45, 165))
makeMarker("POI-03", "Root River Ford", Vector3.new(-185, 25, 55))
makeMarker("POI-04", "Great Hollow", Vector3.new(0, 70, -80))
makeMarker("POI-05", "Old Explorer Camp", Vector3.new(-250, 30, -165), true)
makeMarker("POI-06", "Blooming Grounds", Vector3.new(-415, 35, -285), true)
makeMarker("POI-07", "Rootfall Waterfall", Vector3.new(245, 130, -145))
makeMarker("POI-08", "Echo Chamber", Vector3.new(355, 32, -260), true)
makeMarker("POI-09", "Sunken Gate (Future)", Vector3.new(475, 72, -405), true)
makeMarker("POI-10", "Ancient Survey Marker", Vector3.new(90, 28, -330), true)

print("THE DEEP BELOW: ROOTWILDS blockout generated at Workspace/" .. ROOT_NAME)
print("Greybox only: test scale, routes, sightlines, and POI positions before the art pass.")
