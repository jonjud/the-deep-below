# THE DEEP BELOW — Development Roadmap

**Platform:** Roblox  
**Party target:** 2–6 players  
**First production target:** ROOTWILDS vertical slice  
**Status values:** NOT STARTED · IN PROGRESS · BLOCKED · DONE

This roadmap is ordered by dependency and risk, not calendar dates. Complete and playtest each milestone before expanding scope.

## Product goal

Build a cooperative adventure where players enjoy exploring an underground wilderness together even when no combat is taking place. The first complete experience is **ROOTWILDS + Expedition 001: The Forgotten Waterway**.

## Current project status

| Item | Status | Notes |
|---|---|---|
| Core concept and design pillars | DONE | Repository README |
| ROOTWILDS level design | DONE | Coordinates, routes, POIs, habitats and acceptance criteria documented |
| Expedition 001 design | DONE | Objective sequence, optional detours, co-op rules and rewards documented |
| Technical architecture outline | DONE | Initial service boundaries and server-authority rules documented |
| ROOTWILDS blockout generator | DONE | Script committed; still needs execution and validation in Studio |
| Playable Roblox implementation | NOT STARTED | Begins with Milestone 0 |

**A committed generator is not a validated level.** Milestone 0 is complete only after the blockout has been generated and walked through in Roblox Studio.

---

## Milestone 0 — Generate and validate ROOTWILDS

**Status: IN PROGRESS**  
**Goal:** Turn the level design into a navigable greybox and confirm scale before gameplay code depends on it.

### Tasks
- [ ] Run `studio/GenerateRootwildsBlockout.lua` in a clean Roblox Studio test place.
- [ ] Confirm it only replaces `Workspace/TDB_BLOCKOUT_ROOTWILDS`.
- [ ] Walk Base → Entrance → Mushroom Grove → Root River Ford → Great Hollow → Rootfall Waterfall.
- [ ] Inspect the optional routes to Old Explorer Camp and Blooming Grounds.
- [ ] Confirm the waterfall opening and Echo Chamber are reachable.
- [ ] Confirm the Sunken Gate is only a future-region teaser.
- [ ] Adjust path widths, positions, elevations, sightlines and marker placement.
- [ ] Test a second generator run to confirm clean replacement.
- [ ] Capture screenshots and record playtest notes.

**Exit criteria**
- [ ] Main route is fully walkable without teleporting.
- [ ] Optional routes are discoverable but not mandatory.
- [ ] Great Hollow reads as the central landmark.
- [ ] River and waterfall are legible through environmental cues.
- [ ] Layout is comfortable with Roblox's default character and camera.

**Deliverable:** validated ROOTWILDS greybox.

---

## Milestone 1 — Project and multiplayer foundation

**Status: NOT STARTED**  
**Goal:** Establish a maintainable Roblox project and prove a crew can explore the same world.

### Tasks
- [ ] Start with Roblox Studio scripts; introduce Rojo when file synchronization becomes useful.
- [ ] Create folders for shared data, server services and client controllers.
- [ ] Define stable IDs for regions, POIs, discoveries and expeditions.
- [ ] Create the Expedition Base spawn.
- [ ] Test 2–6 players in the same ROOTWILDS server.
- [ ] Represent the active expedition crew/session.
- [ ] Handle player departure without resetting the remaining crew.
- [ ] Establish server-owned state and validated client requests.

**Exit criteria**
- [ ] A 2–6 player Studio test works in the same map.
- [ ] Players spawn correctly and the server identifies the crew.
- [ ] A disconnect does not break the remaining session.
- [ ] Clients cannot award themselves discoveries or objective completion.

**Deliverable:** multiplayer ROOTWILDS test place.

---

## Milestone 2 — Interaction and discovery foundation

**Status: NOT STARTED**  
**Goal:** Make the world inspectable and let players record discoveries.

### Tasks
- [ ] Create a reusable interactable-object pattern.
- [ ] Validate interaction distance, availability and cooldown on the server.
- [ ] Register ROOTWILDS POIs with stable IDs.
- [ ] Define the Field Journal data model and UI.
- [ ] Add categories: Flora, Fauna, Locations and Artifacts.
- [ ] Implement Spotted → Investigated → Documented research stages.
- [ ] Separate shared crew discoveries from individual journal ownership.
- [ ] Implement Moonpetal and Great Hollow as the first discovery examples.
- [ ] Prevent duplicate or spammed rewards.

**Exit criteria**
- [ ] Players can interact with and document a discovery.
- [ ] Server validates every discovery award.
- [ ] Crew and personal journal rules work as designed.
- [ ] Session journal progress survives character respawn.

**Deliverable:** working Field Journal and reusable discovery system.

---

## Milestone 3 — Core exploration tools

**Status: NOT STARTED**  
**Goal:** Give players tools that help them understand and navigate the underground.

Build in this order:

### 3A — Lantern
- [ ] Toggle portable light.
- [ ] Keep lighting and effects performant for multiplayer.
- [ ] Add basic equip/unequip behavior.

### 3B — Explorer's Compass
- [ ] Select a known landmark or discovered POI.
- [ ] Show direction without drawing a permanent GPS route.
- [ ] Allow changing or clearing the target.
- [ ] Never point to hidden, undiscovered POIs.

### 3C — Echo Beacon
- [ ] Add input, cooldown, pulse VFX and sound.
- [ ] Register authored clue points.
- [ ] Reveal eligible nearby clues briefly.
- [ ] Validate requests and clue eligibility on the server.
- [ ] Use authored clue logic, not physics-based sonar in the first version.

**Exit criteria**
- [ ] All three tools work in multiplayer.
- [ ] Compass only targets known locations.
- [ ] Echo Beacon reveals clues without exposing every secret.
- [ ] Effects remain readable and performant.

**Deliverable:** first exploration loadout.

---

## Milestone 4 — Expedition 001: The Forgotten Waterway

**Status: NOT STARTED**  
**Goal:** Connect the map, tools and discoveries into the first complete authored adventure.

### Tasks
- [ ] Add the Expedition Board interaction at the base.
- [ ] Define `EXP_FORGOTTEN_WATERWAY`.
- [ ] Implement a server-authoritative objective state machine.
- [ ] Add Root River survey and unusual-current clue interactions.
- [ ] Add Rootfall Waterfall landmark discovery.
- [ ] Reveal and open the hidden passage.
- [ ] Add the Forgotten Survey Marker artifact interaction.
- [ ] Add restrained objective UI (no constant waypoint arrows).
- [ ] Add optional Old Explorer Camp and Blooming Grounds discoveries.
- [ ] Add debrief and reward-once behavior.
- [ ] Handle party-member disconnects.
- [ ] Test with 1, 2 and 6 players.

**Exit criteria**
- [ ] Expedition can be completed from acceptance to debrief.
- [ ] Optional discoveries never block the main objective.
- [ ] The adventure is completable without combat.
- [ ] Players can take detours and return to the objective.
- [ ] Objective progress is server-owned and cannot be duplicated.

**Deliverable:** first complete ROOTWILDS expedition.

---

## Milestone 5 — Cooperative traversal

**Status: NOT STARTED**  
**Goal:** Make teamwork useful through movement and environmental problem-solving.

### Tasks
- [ ] Add authored climbing-anchor points.
- [ ] Let players deploy ropes at approved anchors.
- [ ] Let teammates use the deployed route.
- [ ] Keep deployed routes usable for the expedition session.
- [ ] Add safe recovery for falls and separation.
- [ ] Build the Root Ford stepping-stone challenge.
- [ ] Add one optional route that is easier with help but remains solo-capable.
- [ ] Test physics and interactions with multiple clients.

**Exit criteria**
- [ ] Traversal route works reliably for the full crew.
- [ ] No obstacle requires an exact party size.
- [ ] Failed traversal does not erase discoveries or expedition progress.
- [ ] Cooperation is useful without making a player wait unnecessarily.

**Deliverable:** first reusable co-op traversal mechanic.

---

## Milestone 6 — The living ROOTWILDS

**Status: NOT STARTED**  
**Goal:** Make the environment feel inhabited and rewarding to observe.

### Tasks
- [ ] Implement habitat-based creature spawn zones.
- [ ] Build Glowmoth's idle, movement, gathering and flee behaviors.
- [ ] Add Glowmoth observation and journal entry.
- [ ] Add Pebbleback's startled / curl / recover behavior.
- [ ] Add Cave Drifter as passive water-dwelling wildlife.
- [ ] Implement the five initial flora entries in the level design document.
- [ ] Make placement reflect habitats instead of scattering uniformly.
- [ ] Add a simple Bloomfall event.
- [ ] Keep ordinary wildlife non-hostile unless behavior gives a clear reason.
- [ ] Profile creature counts and update rates with a full party.

**Exit criteria**
- [ ] Creatures behave consistently without expensive server polling.
- [ ] Wildlife can be documented without killing it.
- [ ] At least one creature naturally hints at an optional discovery.
- [ ] Events add atmosphere without FOMO or progression gates.
- [ ] Performance remains acceptable.

**Deliverable:** first functional underground ecosystem.

---

## Milestone 7 — Progression and persistence

**Status: NOT STARTED**  
**Goal:** Give players reasons to return while protecting their discoveries.

### Tasks
- [ ] Define a versioned personal player profile.
- [ ] Persist journal discoveries and research stages.
- [ ] Persist personal POI/map discoveries.
- [ ] Add Explorer Recognition progress.
- [ ] Add a basic Workshop facility.
- [ ] Add one research-driven Rootvine recipe.
- [ ] Add one equipment unlock that enables a new exploration opportunity.
- [ ] Add defensive load, save, retry and shutdown handling.
- [ ] Test reconnecting and revisiting documented places.

**Exit criteria**
- [ ] Journal and map discoveries survive leaving and rejoining.
- [ ] New profiles load with safe defaults.
- [ ] Save failures cannot silently wipe existing progress.
- [ ] Rewards cannot be duplicated through repeated interaction.
- [ ] Progression unlocks capabilities, not just bigger numbers.

**Deliverable:** persistent personal exploration progression.

---

## Milestone 8 — UX, atmosphere and public playtest

**Status: NOT STARTED**  
**Goal:** Turn the systems prototype into a readable and coherent Roblox experience.

### Tasks
- [ ] Replace the most visible placeholders with consistent assets.
- [ ] Establish ROOTWILDS lighting, palette and atmosphere.
- [ ] Add distinct ambience for Mushroom Grove, Root River, Great Hollow and Echo Chamber.
- [ ] Polish Field Journal and expedition UI.
- [ ] Teach tools through environmental onboarding.
- [ ] Add recovery and reconnect messaging.
- [ ] Test keyboard/mouse, touch and gamepad.
- [ ] Profile on lower-end devices.
- [ ] Playtest with people who have not read the design documents.
- [ ] Record feedback and fix navigation/comprehension problems.

**Exit criteria**
- [ ] A new player can start an expedition and understand the basic controls.
- [ ] The main route is readable without excessive UI markers.
- [ ] Players can describe an unexpected discovery they made.
- [ ] A small group can complete The Forgotten Waterway.
- [ ] Performance is acceptable on the intended device range.
- [ ] Critical multiplayer and persistence bugs are fixed.

**Deliverable:** ROOTWILDS public-playtest candidate.

---

## Milestone 9 — Expansion: SUNKEN REACH

**Status: NOT STARTED — DEFERRED**  
**Goal:** Add the next ecosystem only after ROOTWILDS proves the core game loop.

### Planned tasks
- [ ] Design the connection from Rootwilds to Sunken Reach.
- [ ] Create a distinct underground-lake geography and route network.
- [ ] Introduce boats/rafts and water traversal.
- [ ] Add aquatic wildlife and water-specific discoveries.
- [ ] Add new flora and resources.
- [ ] Create Expedition 002: Beneath the Stillwater.
- [ ] Reuse existing journal, POI, expedition and progression systems.

**Exit criteria**
- [ ] Sunken Reach is visually and mechanically distinct.
- [ ] Water traversal creates new co-op opportunities.
- [ ] Existing systems support the new region without major rewrites.

**Deliverable:** second explorable region.

---

## Critical path

~~~text
Validate ROOTWILDS greybox
        |
        v
Multiplayer / project foundation
        |
        v
Interactions + Field Journal
        |
        v
Lantern / Compass / Echo Beacon
        |
        v
The Forgotten Waterway
        |
        v
Co-op traversal + living wildlife
        |
        v
Progression + persistence
        |
        v
UX, polish and public playtest
        |
        v
SUN​​KEN REACH expansion
~~~

## Definition of the first vertical slice

The first vertical slice is complete when a crew can:

1. Spawn at the Expedition Base.
2. Enter ROOTWILDS together.
3. Navigate using the environment and basic tools.
4. Discover and document flora, wildlife and landmarks.
5. Follow The Forgotten Waterway without being forced down one exact path.
6. Reveal the hidden passage and inspect the artifact.
7. Return with discoveries recorded.
8. Leave and rejoin without losing personal journal progress (after persistence is implemented).

The first playtest must happen **before** SUNKEN REACH development begins.

## Scope protection rules

- Do not add another biome while the ROOTWILDS vertical slice is incomplete.
- Do not build a large combat system to compensate for weak exploration.
- Do not implement fully procedural world generation before the handcrafted region works.
- Do not add hunger, thirst or equipment durability to the first slice.
- Do not build a complex player economy before discovery and equipment progression are proven.
- Prefer one complete working mechanic over several unfinished framework modules.
- Keep design documents and implementation synchronized when decisions change.

## Playtest decision gate

After the first group playtest, evaluate:

1. Do players explore when they are not following an objective?
2. Do players point out discoveries to their friends?
3. Does the world provide enough environmental clues without constant UI guidance?
4. Does the Echo Beacon create curiosity rather than simply reveal answers?
5. Is co-op traversal enjoyable?
6. Does the expedition create memorable moments without combat?
7. Do players want to take another expedition?

If most answers are no, improve ROOTWILDS before expanding content.
