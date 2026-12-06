# ROOTWILDS — Level Design Document

**Project:** THE DEEP BELOW  
**Document:** Level Design / Region 01  
**Status:** First playable-region specification  
**Target party:** 2–6 players  
**Target first-session length:** 15–25 minutes  
**Coordinate system:** Roblox studs; X increases east, Z increases south, north is negative Z. The map origin (0, 0) is the center of the region.

---

## 1. Region purpose

ROOTWILDS is the first major underground ecosystem and the player's introduction to the game's exploration language.

It must teach players to:
- read natural landmarks instead of following constant waypoint arrows
- use a small set of exploration tools
- notice and investigate wildlife and flora
- traverse different elevations and natural obstacles
- cooperate without rigid classes
- understand that an interesting detour can be as rewarding as the main objective

ROOTWILDS should feel welcoming and full of wonder, not safe in an artificial theme-park way. The region can contain hazards and territorial wildlife, but ordinary exploration should not be interrupted by constant combat.

## 2. Player promise

> You enter an underground forest expecting a cave. You discover a vast green world, a river that disappears behind a waterfall, and signs that someone explored this place before you.

The Great Hollow is the region's primary visual anchor. From it, players should be able to orient themselves using the waterfall, giant roots, mushroom canopy, and the warmer light of the entrance route.

## 3. Scale and navigation

### Greybox footprint

- Suggested playable footprint: approximately 1,100 studs east–west by 950 studs north–south.
- Suggested coordinate bounds: X = -550 to +550; Z = -475 to +475.
- Entrance / headquarters approach: south edge of the map.
- Great Hollow: central landmark and route junction.
- Main route: entrance → Mushroom Grove → Great Hollow → Rootfall Waterfall.
- Optional western route: Mushroom Grove → Old Explorer Camp → Blooming Grounds.
- Optional eastern route: Great Hollow → Rootfall Waterfall → Echo Chamber → Sunken Gate.
- The Sunken Gate is a future-region teaser, not a required objective for the first playable build.

These are blockout dimensions, not final terrain constraints. Scale should be playtested with Roblox's default character movement and intended camera zoom.

### Top-down schematic

North is at the top. This is a route diagram, not a literal terrain silhouette.

~~~text
                              NORTH (-Z)
                                  ↑
       WEST (-X)  ←───────────────┼───────────────→  EAST (+X)

      [Blooming Grounds]          |          [Sunken Gate]
              |                  |                |
      [Old Explorer Camp]         |          [Echo Chamber]
                                |                /
                                |               /
          [Root River Ford] — [GREAT HOLLOW] — [Rootfall Waterfall]
                                 |                    /
                            [Mushroom Grove]          /
                                   |                 /
                          [Entrance Trail]
                                  |
                         [Expedition Base]

                                  ↓
                              SOUTH (+Z)
~~~

### Navigation principles

1. Every major sub-area needs at least one recognizable silhouette visible from an adjacent area.
2. The main route should be legible without a quest marker.
3. Optional routes should be visible or hinted at, but their entrances should reward observation.
4. Avoid long featureless corridors. A route should change elevation, framing, sound, vegetation, or view at regular intervals.
5. Use environmental cues consistently: water sound leads toward the river; drifting spores indicate plant-rich areas; creature movement can hint at nearby habitats.

## 4. Sub-areas

### A. Entrance Trail

**Role:** onboarding and transition from headquarters into the underground wilderness.

- Introduces the first giant-root arch and the scale of the cavern.
- Uses warm lantern light near the base, transitioning to natural bioluminescence.
- Provides the first safe practice point for the compass and Field Journal.
- A broad view into Mushroom Grove should be visible before the player reaches it.

### B. Mushroom Grove

**Role:** first open exploration space and wildlife introduction.

- Large mushrooms form visual clusters, not a uniform carpet.
- Keep several clearings for creature observation and player gatherings.
- Place the first common flora discoveries beside, not directly on, the main route.
- A distant river sound should pull players toward the route junction.
- A narrow gap between roots hints at the optional Old Explorer Camp route.

### C. Root River

**Role:** natural navigation spine and first environmental clue.

- Water should be visible from multiple route points.
- Use shallow banks and stepping stones for the first crossing.
- The current direction should be readable through floating leaves, bubbles, and plant movement.
- The river eventually bends toward Rootfall Waterfall.
- Avoid requiring swimming in the first five minutes; underwater traversal belongs to later content.

### D. Great Hollow

**Role:** central landmark, social gathering space, and major route junction.

- A broad open cavern with a strong vertical silhouette.
- Giant roots hang from the ceiling and frame the view.
- The waterfall should be visible or partially audible from the hollow.
- Include a natural overlook and a lower route near the river.
- This area should support a group stopping to look around without blocking the main path.

### E. Old Explorer Camp

**Role:** optional environmental storytelling and a small reward.

- Abandoned supplies, a damaged survey marker, and a torn route note.
- Suggests previous explorers came through, without explaining the world's entire history.
- A journal clue points toward Blooming Grounds.
- The camp should be discoverable as a detour, not mandatory for the main expedition.

### F. Blooming Grounds

**Role:** optional rare-flora habitat and scenic reward.

- A sheltered pocket where Moonpetals and other rare plants grow.
- More saturated color and gentle floating spores distinguish it from Mushroom Grove.
- A small environmental interaction can reveal the plant's behavior.
- Do not gate main-region progression behind full collection here.

### G. Rootfall Waterfall

**Role:** main expedition destination and reveal.

- Water falls through a natural split in a giant root wall.
- The sound and mist are detectable before the waterfall is visible.
- A side ledge gives players a route to inspect the water's source.
- The hidden opening is behind or beside the falling water, not marked with a floating quest icon.

### H. Echo Chamber

**Role:** hidden chamber revealed through investigation.

- A compact chamber behind the waterfall.
- Use distinctive acoustic/visual feedback when the Echo Beacon is activated.
- Contains an old survey artifact and a route marker pointing toward Sunken Reach.
- The chamber should feel like a discovery, not a combat arena.

### I. Sunken Gate

**Role:** future-content teaser.

- A partially flooded passage or carved opening beyond the Echo Chamber.
- Visible enough to establish that the underground continues.
- Not fully traversable in the first MVP.
- The gate creates a natural next destination, not an arbitrary level lock.

## 5. Points of interest and coordinates

Coordinates are local to the region origin. Marker Y values are approximate; final height must be adjusted to terrain.

| ID | Name | X | Z | Type | Visibility / purpose |
|---|---|---:|---:|---|---|
| HUB-01 | Expedition Base | 0 | 420 | Hub | Starting point and return destination |
| POI-01 | Entrance Root Arch | 0 | 315 | Landmark | Frames first view into ROOTWILDS |
| POI-02 | Mushroom Grove | -35 | 165 | Sub-area | First large open exploration space |
| POI-03 | Root River Ford | -185 | 55 | Traversal | First river crossing and current clue |
| POI-04 | Great Hollow | 0 | -80 | Landmark | Central route junction |
| POI-05 | Old Explorer Camp | -250 | -165 | Secret / story | Optional abandoned camp |
| POI-06 | Blooming Grounds | -415 | -285 | Sub-area | Rare flora pocket |
| POI-07 | Rootfall Waterfall | 235 | -105 | Landmark | Main expedition destination |
| POI-08 | Echo Chamber | 345 | -245 | Hidden location | Artifact and route marker |
| POI-09 | Sunken Gate | 475 | -405 | Future access | Teaser for Sunken Reach |
| POI-10 | Ancient Survey Marker | 90 | -330 | Discovery | Environmental clue / map record |

## 6. Route graph

Routes are physical paths, not UI quest lines.

| Route ID | From → To | Type | Difficulty | Design note |
|---|---|---|---|---|
| R-01 | HUB-01 → POI-01 → POI-02 | Main | Easy | Broad, readable entrance trail |
| R-02 | POI-02 → POI-03 → POI-04 | Main | Easy | River-side route with stepping stones |
| R-03 | POI-02 → POI-05 → POI-06 | Optional | Moderate | Narrow root passage, reward for observation |
| R-04 | POI-04 → POI-07 | Main | Easy | Follow water sound and mist |
| R-05 | POI-07 → POI-08 | Hidden | Moderate | Locate the opening near the waterfall |
| R-06 | POI-08 → POI-09 | Future | Moderate | Blocked or inactive during MVP |
| R-07 | POI-04 → POI-10 | Optional | Easy | Lower ledge and survey marker |

All routes must have a safe return path. A missed jump should not strand a player or destroy journal progress. For the MVP, ropes can be reusable traversal tools rather than physics-heavy simulation.

## 7. Ecology

Creatures are environmental inhabitants first. Not every creature is an enemy.

### Initial fauna

| Species | Habitat | Behavior | Player interaction |
|---|---|---|---|
| Glowmoth | Moonpetals, damp clearings | Gathers around flowers; drifts toward bright growth | Observe; following a group can hint at a nearby plant pocket |
| Pebbleback | Root banks and rocky paths | Curls into a ball when startled; slowly uncurls when calm | Observe; avoid blocking narrow paths |
| Cave Drifter | Quiet pools and Root River edges | Floats near the surface; emits a faint glow when disturbed | Observe from shore; later supports water research |

### Initial flora

| Species | Habitat | Discovery value |
|---|---|---|
| Moonpetal | Sheltered, damp clearings | Glows at low light; useful research clue |
| Lanterncap | Mushroom Grove | Emits soft light; common introductory fungus |
| Rootvine | Giant roots and cliff faces | Fibrous material; future climbing-tool recipe |
| Glassfern | Cool stone near water | Reflective fronds; helps identify moisture-rich habitats |
| Sporebell | Blooming Grounds | Releases visible spores when approached; environmental event hook |

### Ecology rules

- Creatures should have readable idle, movement, curiosity, and flee/defend states.
- Most wildlife should not aggro merely because a player enters the same area.
- Creature spawns should be local to habitat volumes, not scattered uniformly.
- The server owns important creature state; clients can handle cosmetic effects.
- Discovery progress must not require harming wildlife.

## 8. Exploration tools in ROOTWILDS

| Tool | First use | MVP behavior |
|---|---|---|
| Lantern | Entrance Trail | Toggle local light; cosmetic and navigational |
| Explorer's Compass | Entrance Trail | Points toward a selected known landmark; no constant quest arrow |
| Echo Beacon | Root River / Great Hollow | Short pulse reveals nearby registered clue markers and hollow-space hints |
| Climbing Kit | Great Hollow | Deploy a fixed anchor at approved anchor points; teammates can use the route |

Do not implement a fully simulated sonar propagation system in the first pass. Use authored clue points and short-lived client-visible effects. The effect should imply a scan while keeping gameplay deterministic and easy to test.

## 9. Environmental challenges

1. **Root Ford:** a simple river crossing using stepping stones. Teaches reading terrain.
2. **Collapsed Root Bridge:** players find an approved anchor point and deploy a rope. The rope remains usable for the expedition session.
3. **Waterfall Opening:** investigate the waterfall edge and use the Echo Beacon near a clue point to reveal the hidden opening.
4. **Survey Marker:** a small optional interaction that adds a geographic note to the Field Journal.

Challenges should support parties of 2–6 but remain completable by a solo player. Cooperative assistance should make them faster or safer, not create a hard player-count gate.

## 10. Environmental event: Bloomfall

**Trigger:** a local, non-FOMO event that can occur while players are in ROOTWILDS.

- Sporebells release a cloud of softly glowing spores.
- Glowmoths gather in larger groups.
- Some nearby Moonpetals become temporarily easier to notice.
- The event lasts long enough for a nearby crew to investigate.
- Missing the event should not block progression, remove permanent content, or create a daily login obligation.

For the first greybox, implement only a simple visual placeholder or omit the event entirely.

## 11. Audio and lighting direction

- Entrance Trail: warm lantern light, soft wind-like cavern ambience.
- Mushroom Grove: gentle organic ambience, distant small-creature calls.
- Root River: increasingly prominent water sound.
- Great Hollow: wider reverb and distant waterfall sound.
- Blooming Grounds: quieter ambience, soft spore and plant effects.
- Echo Chamber: restrained echo response; avoid horror stingers.

The palette should feel inviting: moss greens, warm amber, turquoise water, soft cyan, and restrained violet accents. Use darkness for contrast, not as the default state of the whole region.

## 12. First-pass greybox acceptance criteria

The ROOTWILDS greybox is ready for a first playtest when:

- A party can move from the Expedition Base to Great Hollow and Rootfall Waterfall without a teleport.
- The main route can be understood without a permanent waypoint arrow.
- The Great Hollow is recognizable from at least two approaches.
- Players can identify the Root River and follow its direction.
- The optional Old Explorer Camp route can be found without a quest marker.
- The waterfall opening can be discovered through observation and an Echo Beacon clue.
- No essential route requires a specific player count.
- Players can return to the entrance without resetting the expedition.
- All POI markers have stable IDs for later scripting.
- The layout runs with simple Parts and no custom asset dependencies.

## 13. Scope guardrails

Do not add these to the first ROOTWILDS build:

- procedural generation of the entire biome
- hunger, thirst, or equipment durability
- a full combat progression tree
- complex swimming physics
- fully simulated sonar
- dozens of collectible variants
- region-wide dynamic weather
- persistent player-built structures

First prove that the route layout, landmarks, discoveries, and co-op traversal are enjoyable. Expand only after that playtest.
