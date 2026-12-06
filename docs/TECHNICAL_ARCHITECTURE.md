# Technical Architecture — Roblox Implementation

**Project:** THE DEEP BELOW  
**Status:** Initial technical plan  
**Target:** Roblox Studio + Luau  
**Party size:** 2–6 players

---

## 1. Implementation philosophy

Use code for repeatable systems, interactions, data, validation, and greybox assembly. Use authored assets and iterative level design for the game's visual identity.

Do not build one enormous script. Keep world data separate from server systems, client presentation, and persistent player data.

The first milestone is a working ROOTWILDS exploration slice, not a complete multi-biome framework.

## 2. What can be built by code?

### Strong candidates for code-first implementation

- POI registration and map discovery
- expedition objective state machines
- Field Journal data and UI
- interaction prompts and validation
- Echo Beacon pulse and clue revealing
- compass target selection
- rope anchor placement at authored points
- wildlife state machines and habitat spawning
- basic gathering and research interactions
- equipment inventory and crafting
- base-facility unlocks
- map blockout, paths, repeated vegetation, simple props
- analytics and playtest instrumentation

### Better with authored assets and visual iteration

- signature creatures and expressive animations
- distinctive plants and rock/ruin silhouettes
- polished lighting, water, atmosphere and sound
- memorable landmark composition
- high-quality UI illustration and iconography
- final traversal animation and effects

A code-generated blockout is useful for scale and testing. It is not a substitute for a deliberate art pass.

## 3. Recommended Roblox service boundaries

### ServerScriptService

| Service | Responsibility |
|---|---|
| ExpeditionService | Party expedition state and objective progression |
| DiscoveryService | Validates discoveries and awards journal records |
| InteractionService | Server validation for interactable objects |
| CreatureService | Habitat spawning and authoritative creature state |
| PlayerDataService | Load/save persistent personal progress |
| RegionService | Register regions, POIs, routes, and availability |

### ReplicatedStorage

- Shared configuration and typed data definitions
- RemoteEvents / RemoteFunctions
- Shared utility modules
- Client-visible read-only content definitions where appropriate

### StarterPlayer / StarterGui

- Field Journal UI
- Expedition objective UI
- Compass and map UI
- Tool presentation and input
- Local Echo Beacon pulse visuals
- Local discovery feedback

### Workspace

Suggested folders:
- World/Regions/Rootwilds
- World/Interactables
- World/CreatureHabitats
- World/POIMarkers
- Runtime/ExpeditionInstances

The blockout generator creates Workspace/TDB_BLOCKOUT_ROOTWILDS as a temporary greybox. It should eventually be replaced or adapted into the project's final world hierarchy.

## 4. Recommended source layout

When the repository is ready for a Rojo-managed workflow, use a structure similar to:

~~~text
the-deep-below/
├── README.md
├── default.project.json
├── docs/
│   ├── ROOTWILDS_LEVEL_DESIGN.md
│   ├── EXPEDITION_001_THE_FORGOTTEN_WATERWAY.md
│   └── TECHNICAL_ARCHITECTURE.md
├── studio/
│   └── GenerateRootwildsBlockout.lua
└── src/
    ├── ReplicatedStorage/
    │   └── Shared/
    │       ├── Data/
    │       └── Util/
    ├── ServerScriptService/
    │   └── Services/
    └── StarterPlayer/
        └── StarterPlayerScripts/
            └── Controllers/
~~~

Rojo is optional for the first greybox. The supplied Studio Command Bar generator can run without installing additional tooling.

## 5. Data-driven content

Keep stable IDs for content. Do not use display names as keys.

Examples:
- Region: ROOTWILDS
- POI: POI_ROOTFALL_WATERFALL
- Discovery: FLORA_MOONPETAL
- Creature: FAUNA_GLOWMOTH
- Expedition: EXP_FORGOTTEN_WATERWAY
- Objective: OBJ_INVESTIGATE_CURRENT

A POI record should eventually include:
- stable ID
- display name
- region ID
- world position or marker reference
- category
- discovery requirements
- visibility / reveal rules
- associated journal entry

A discovery record should include:
- stable ID
- category
- display name
- short description
- habitat tags
- research stages
- reward definition
- whether the entry is unique, repeatable, or shared

## 6. Server authority and multiplayer

The server owns:
- expedition objective state
- whether an interaction is valid
- discovery awards
- inventory and resource changes
- persistent progress
- creature state that affects gameplay
- region unlocks

The client owns:
- camera and input
- UI presentation
- local scan pulse visuals
- local interaction highlighting
- non-authoritative cosmetic particles and sounds

Never trust a client-provided reward, distance, objective completion, or item quantity. A client may request an interaction; the server checks the player's character, distance to the object, party membership, current objective, and cooldown.

For shared discoveries, maintain:
1. crew expedition state for the current session
2. personal journal records for each player

This prevents one player's discovery from being treated as another player's complete personal research history.

## 7. Persistence

Use DataStoreService only after the basic gameplay loop is stable.

Suggested personal profile sections:
- Journal.Discovered
- Journal.ResearchStages
- Map.DiscoveredPOIs
- Equipment.Unlocked
- Base.UnlockedFacilities
- Recognition.RankProgress
- Settings

Use versioned data, defensive loading, UpdateAsync where appropriate, retry handling, and safe defaults. Do not save every small interaction. Batch changes and save at suitable checkpoints, while handling player departure and server shutdown.

Party expedition state can be session-scoped for the MVP. Persistent crew bases or cross-server shared worlds are later architecture decisions, not prerequisites for the first playable version.

## 8. Performance strategy

- Start with 2–6 players per server.
- Use Workspace streaming for a larger world as it grows.
- Keep the first region geographically compact.
- Use simple geometry and low part counts in the blockout.
- Group repeated props into reusable prefabs or data-driven placement.
- Avoid per-frame server loops for every creature.
- Use event-driven interactions and bounded update rates.
- Keep distant decorative effects client-side.
- Profile on lower-end devices, not only a desktop.

Do not pursue procedural generation of entire regions until the handcrafted exploration loop is proven.

## 9. Build order

1. **Greybox:** generate ROOTWILDS, walk all routes, test distances and sightlines.
2. **Interaction foundation:** reusable interactables, prompts, server validation.
3. **Discovery foundation:** journal records, POI registration, discovery feedback.
4. **First expedition:** implement The Forgotten Waterway state machine.
5. **Co-op traversal:** rope anchor and reusable route.
6. **Ecology:** one creature with a small behavior state machine, then expand.
7. **Progression:** basic research reward and one equipment unlock.
8. **Polish:** lighting, audio, VFX, custom models, UI.
9. **Persistence:** save personal journal and unlocks.
10. **Expansion:** only then plan Sunken Reach.

## 10. First engineering acceptance criteria

The first technical slice is complete when:
- A fresh Studio place can generate the ROOTWILDS blockout.
- POI markers have stable IDs and are easy to replace with final interactables.
- Two or more clients can explore the same region.
- A server-validated interaction can add a discovery to each eligible player's journal.
- The crew can advance The Forgotten Waterway objectives.
- One player disconnecting does not reset the remaining party's expedition.
- The Echo Beacon reveals an authored clue, not arbitrary client-submitted data.
- The expedition can be completed without combat.
- No persistent progress is lost when an individual player respawns.

## 11. Technical risks to watch

- **Overbuilding frameworks:** implement only the services needed by the current vertical slice.
- **Client trust:** all rewards and objective progress must be validated on the server.
- **Physics rope complexity:** begin with fixed anchor points and a simple visual/usable rope; avoid a fully simulated rope system initially.
- **Large map performance:** use streaming and keep distant decoration simple.
- **Content bottleneck:** use a small number of reusable interaction patterns, but give each region distinctive ecology and landmarks.
- **Quest rigidity:** objective state should tolerate detours and party-member disconnects.
