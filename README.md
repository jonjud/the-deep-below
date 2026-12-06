# THE DEEP BELOW

A Roblox cooperative wilderness-adventure game about exploring an enormous world beneath the surface.

Players form small expedition crews, travel through interconnected underground ecosystems, study unfamiliar wildlife, uncover hidden places, solve environmental challenges, and bring their discoveries back to an expanding expedition headquarters.

## Design pillars

1. **Wonder over grind** — exploration should be rewarding even when nothing attacks the player.
2. **Cooperation over competition** — tools and discoveries should encourage the crew to help one another.
3. **Adventure over punishment** — danger creates stories; it should not erase hours of progress.
4. **A living underground world** — regions have geography, habitats, landmarks, and environmental behavior.
5. **Freedom with direction** — authored expeditions give players a reason to travel, while the world remains open to detours and unscripted discoveries.

## Current design baseline

| Area | Decision |
|---|---|
| Platform | Roblox |
| Players | 2–6 per expedition |
| Genre | Co-op adventure / exploration |
| World | Stylized fantasy underground wilderness |
| Primary activity | Explore and discover |
| Combat | Secondary, situational |
| Exploration structure | Hybrid: open-ended roaming + authored expeditions |
| Progression | Knowledge, equipment, expedition headquarters |
| First region | ROOTWILDS |
| First expedition | The Forgotten Waterway |

## Project documents

- [Development Roadmap](docs/ROADMAP.md) — milestone order, task checklists, dependencies, exit criteria and expansion gates.
- [ROOTWILDS Level Design](docs/ROOTWILDS_LEVEL_DESIGN.md) — map coordinates, routes, points of interest, ecology, traversal, and acceptance criteria.
- [Expedition 001: The Forgotten Waterway](docs/EXPEDITION_001_THE_FORGOTTEN_WATERWAY.md) — objective sequence, branches, state flow, rewards, and multiplayer behavior.
- [Technical Architecture](docs/TECHNICAL_ARCHITECTURE.md) — Roblox implementation approach, code boundaries, data ownership, and build workflow.

## First build: ROOTWILDS greybox

A standalone Roblox Studio blockout generator is provided at:

**studio/GenerateRootwildsBlockout.lua**

It creates a rough, navigable layout from anchored Parts: the expedition approach, forest route, Great Hollow, river, waterfall, hidden chamber, traversal props, and labeled POI markers.

### Run it

1. Open the Roblox place in Roblox Studio.
2. Open **View → Command Bar**.
3. Open studio/GenerateRootwildsBlockout.lua from this repository.
4. Copy the full script into the Command Bar and execute it.
5. In Explorer, find Workspace/TDB_BLOCKOUT_ROOTWILDS.

The generator replaces only its own previously generated folder. It does not clear the rest of Workspace.

**Important:** this is a greybox generator, not the finished art pass or complete game. It uses simple Roblox Parts so the team can test scale, routes, sightlines, and discovery placement before spending time on custom models.

## Can the game be built by code?

Most gameplay and a substantial amount of world assembly can be built with Luau:

- discovery interactions and Field Journal records
- expedition and objective state
- co-op interactions and traversal tools
- creature behavior and habitat rules
- map and POI registration
- resource gathering, crafting, and equipment
- base facilities and unlocks
- procedural placement of repeated environmental props
- greybox geometry and data-driven level assembly

Some parts still benefit from authored visual assets and human level-design judgment: distinctive creature models, polished environment art, animation, sound, lighting, and the final composition of landmarks. The intended workflow is **code for systems and repeatable assembly; authored assets and iteration for identity and polish**.

## Development rule

Build one complete, enjoyable expedition in ROOTWILDS before expanding to more regions. The first milestone is proving that a small group enjoys exploring together even when combat is absent.
