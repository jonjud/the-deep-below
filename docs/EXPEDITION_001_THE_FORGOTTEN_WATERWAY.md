# EXPEDITION 001 — THE FORGOTTEN WATERWAY

**Region:** ROOTWILDS  
**Type:** Main authored expedition  
**Party target:** 2–6 players  
**Expected first completion:** 15–25 minutes, excluding optional exploration  
**Primary experience:** Follow an unusual water current, discover a hidden passage behind Rootfall Waterfall, and document an old survey artifact.

---

## 1. Summary

The expedition headquarters has received an incomplete field report: a small stream in ROOTWILDS appears to disappear into a wall of roots, yet the water can be heard continuing beyond it.

The crew is asked to investigate the waterway and record a safe route.

The expedition should teach players to use environmental clues, the compass, the Echo Beacon, the Field Journal, and cooperative traversal. It should not feel like a chain of isolated quest markers.

## 2. Player-facing brief

> **THE FORGOTTEN WATERWAY**  
> A field report describes a current that vanishes beneath the roots beyond Great Hollow. Find where the water goes, document anything unusual, and return with a usable survey record.  
>
> The route is yours to explore. The report marks the river, not every step you must take.

## 3. Mission outcomes

### Required outcomes

- Survey the Root River.
- Investigate the unusual current.
- Locate the opening at Rootfall Waterfall.
- Enter the Echo Chamber.
- Document the old survey artifact.
- Return or safely finish the expedition.

### Optional outcomes

- Observe a Glowmoth group.
- Record Moonpetal or another nearby flora species.
- Find Old Explorer Camp.
- Activate Ancient Survey Marker.
- Discover the Blooming Grounds detour.

Optional discoveries contribute to journal completion and rewards but do not block the main expedition.

## 4. Objective sequence

### Step 0 — Accept the report

**Start:** Expedition Board at the Expedition Base (HUB-01).

**Player action:** A party member selects The Forgotten Waterway. The crew sees the short brief and can prepare tools.

**Required tools:** Compass and Echo Beacon recommended. The expedition must remain completable if a player forgets to equip one; a basic loaner scanner can be placed at the trailhead if needed.

**Server state:** Create or join the party's active expedition instance/state. Set the objective to SurveyRootRiver.

**Completion:** The party crosses POI-01, Entrance Root Arch.

### Step 1 — Survey the Root River

**Area:** Mushroom Grove → Root River Ford (POI-02 to POI-03).

**Player action:** Follow the river and interact with one of several survey points along its bank.

**Feedback:**
- The Field Journal records the Root River as a known geographic feature.
- A short note mentions that the water's surface movement does not match the visible slope.
- The compass can point toward the known river survey point, but should not lead players around every obstacle.

**Branching freedom:** Players may stop to investigate flora or wildlife first. The objective remains active without a countdown.

**Completion condition:** The server records RootRiverSurveyed = true for the expedition crew.

### Step 2 — Investigate the unusual current

**Area:** Root River Ford / Great Hollow (POI-03 / POI-04).

**Player action:** Activate an Echo Beacon near an authored clue area beside the river.

**Design:** Do not implement real physics-based sonar. The scan creates a short pulse effect and reveals a clue marker for a few seconds. The marker should indicate a direction or hollow-space impression rather than expose the entire hidden route.

**Possible player inference:** Water is moving toward the eastern wall of Great Hollow, where a waterfall is partly concealed by giant roots.

**Completion condition:** The crew finds and interacts with the current anomaly clue. Set CurrentAnomalyInvestigated = true.

**Solo fallback:** The scan clue is usable by one player. Multiple players can help search, but are not required.

### Step 3 — Find Rootfall Waterfall

**Area:** Great Hollow → Rootfall Waterfall (POI-04 → POI-07).

**Player action:** Follow the water sound, mist, and current direction to the waterfall.

**Feedback:**
- Water audio becomes stronger as the party approaches.
- Floating leaves and small surface particles indicate current direction.
- A side ledge provides a view of the waterfall's structure.

**Completion condition:** The party reaches the authored investigation volume at POI-07 and records the waterfall landmark.

**Optional content:** Players may investigate the Old Explorer Camp or Ancient Survey Marker before continuing.

### Step 4 — Reveal the hidden opening

**Area:** Rootfall Waterfall (POI-07).

**Player action:** Investigate the side of the waterfall and activate the Echo Beacon at the clue point.

**Feedback:**
- A short resonance sound responds.
- A subtle outline or ripple appears on a section of the root wall.
- A hidden passage becomes visually readable; no giant quest arrow is shown.

**Interaction:** Open or move a simple root/stone obstruction. This should be a single-player-capable interaction with optional teammate assistance.

**Completion condition:** The server records WaterfallPassageRevealed = true and the passage can be entered.

### Step 5 — Investigate the Echo Chamber

**Area:** Echo Chamber (POI-08).

**Player action:** Enter the chamber and inspect the old survey artifact.

**Artifact:** An old survey instrument or carved marker. Its exact lore remains intentionally unresolved. It proves that an earlier explorer mapped this route, but does not explain the entire underground world's origin.

**Journal reward:**
- New location: Echo Chamber.
- New artifact: Forgotten Survey Marker.
- New expedition record: The Forgotten Waterway.
- A route clue toward Sunken Gate / future Sunken Reach content.

**Completion condition:** The artifact's inspection interaction completes. Set ArtifactDocumented = true.

### Step 6 — Return and debrief

**Area:** Return to Expedition Base (HUB-01).

**Player action:** Follow the known route back. The expedition may continue after documenting the artifact if players want to explore more.

**Debrief:**
- Show new Journal entries.
- Award the expedition's base research reward once per eligible player.
- Update the expedition map with Rootfall Waterfall and Echo Chamber.
- Mark the main story milestone complete.
- Unlock the next survey opportunity and the future Sunken Reach route clue.

**Important:** Do not force teleport the party to the base. Players should be able to walk back together. A return/recall option can be added later as a convenience, not as the default end of exploration.

## 5. Objective state model

Suggested server-side states:

~~~text
NotStarted
  -> SurveyRootRiver
  -> InvestigateCurrent
  -> FindRootfall
  -> RevealPassage
  -> DocumentArtifact
  -> ReadyForDebrief
  -> Completed
~~~

Suggested objective flags:

- RootRiverSurveyed
- CurrentAnomalyInvestigated
- RootfallRecorded
- WaterfallPassageRevealed
- ArtifactDocumented
- DebriefClaimed

The state machine is server-authoritative. Clients request interactions; the server validates distance, current objective state, party membership, and whether the interaction is available.

## 6. Co-op behavior

- One player can discover a clue and share it with the expedition crew.
- Main objective progress is shared by the active party.
- Personal Field Journal entries are granted to each eligible player who was present for the relevant interaction or was nearby when the crew made the discovery.
- Do not require exactly two players to hold separate switches for this first expedition.
- If a player disconnects, the remaining party can continue.
- If the party leader leaves, transfer leadership to an active member without resetting objective state.
- If a player joins late, show the current objective and share already completed crew discoveries, while keeping that player's personal journal history accurate.

## 7. Detours and optional content

### Old Explorer Camp

- Can be discovered between Mushroom Grove and Great Hollow.
- Contains an old survey note hinting at Rootfall Waterfall.
- Adds a bonus journal page but is not mandatory.

### Blooming Grounds

- Optional rare-flora pocket reached from Old Explorer Camp.
- Contains Moonpetal / Sporebell habitat.
- Rewards botanical research and a small material bundle.

### Ancient Survey Marker

- Optional landmark below Great Hollow.
- Echo Beacon reveals a faint response.
- Adds a map annotation and reinforces that the Echo Beacon is useful beyond the main quest.

### Wildlife observations

Glowmoths may gather around Moonpetals along the route. Observing them can lead a curious crew toward Blooming Grounds. This is a natural hint, not a guaranteed quest path.

## 8. Rewards

The expedition should reward useful progress without creating a power grind.

**Crew-level rewards:**
- Rootfall Waterfall recorded on the regional atlas.
- Echo Chamber recorded on the regional atlas.
- Sunken Gate clue added to the world map.
- The next expedition lead becomes available.

**Personal rewards:**
- Field Journal entries for discovered places and the artifact.
- Explorer Recognition contribution.
- A modest research-material bundle.
- Optional cosmetic journal stamp for completing the expedition.

Do not award combat power or a rare weapon for this exploration milestone.

## 9. Failure and recovery

There is no hard fail timer.

- Falling into water returns the player to a safe nearby bank or recovery point.
- A downed player can be helped by teammates; if no teammate is available, use a forgiving recovery after a short delay.
- Journal progress is not lost on death or disconnect.
- The artifact is an inspectable world object, not a single-use pickup that can be stolen by another player.
- If the main interaction becomes unavailable due to a bug, allow the party to reset that interaction locally without wiping all expedition progress.

## 10. Playtest questions

After the first playable version, ask:

1. Did the player notice the river and understand that it was a navigation clue?
2. Was the Echo Beacon useful without feeling like a wallhack?
3. Did the waterfall reveal feel earned?
4. Did optional discoveries tempt players away from the main objective?
5. Did the group communicate naturally?
6. Did any player feel forced to wait for another player?
7. Was the return trip enjoyable, or did it feel like dead time?
8. Could players remember the route after completing the expedition once?

The expedition succeeds when players can describe at least one unexpected thing they found beyond the required objective.
