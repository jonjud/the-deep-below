# Studio scripts

## Generate ROOTWILDS

Run GenerateRootwildsBlockout.lua from Roblox Studio's Command Bar.

1. Open the Roblox place.
2. Open **View → Command Bar**.
3. Open the Lua file in this repository.
4. Copy the full script into the Command Bar and execute it.
5. Inspect Workspace/TDB_BLOCKOUT_ROOTWILDS.

The script deletes and recreates only its own generated folder. It does not clear unrelated Workspace objects.

### What it generates

- a large cavern floor and boundary walls
- the expedition-base approach and entrance arch
- main and optional paths
- a Root River greybox
- Mushroom Grove prop clusters
- Great Hollow framing geometry
- a simple river crossing and traversal-anchor placeholder
- Old Explorer Camp
- Blooming Grounds placeholders
- Rootfall Waterfall and the Echo Chamber
- the future Sunken Gate
- labeled POI markers with stable IDs

### What it does not generate yet

- final terrain sculpting
- polished meshes or textures
- production lighting and post-processing
- functional quest logic
- a real rope tool or Echo Beacon gameplay
- persistent discoveries or multiplayer progression

This is deliberately a first-pass blockout. Adjust layout and scale in Studio, then convert stable POIs and routes into data-driven gameplay content.
