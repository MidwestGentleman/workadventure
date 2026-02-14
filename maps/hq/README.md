# Maestro HQ Maps

This directory contains WorkAdventure maps for the Maestro multi-agent platform headquarters.

## Maps

### office.json

**Main agent office space**

- **Size:** 25×20 tiles (800×640 pixels)
- **Agents:** 6 desks (Kai, Zara, Nyx, Sage, Roya, Finn)
- **Layout:**
  - Top row: Kai, Zara, Nyx
  - Bottom row: Sage, Roya, Finn
  - Central walkable collaboration area
  - Entry/exit at bottom center

**Layers:**
1. `floor` - Wood/carpet floor tiles
2. `walls` - Outer perimeter walls
3. `desks` - Agent desk zones (object layer with metadata)
4. `collisions` - Collision layer for walls and desk areas
5. `start` - Player spawn point (bottom center entrance)

**Agent Desk Zones:**

Each desk area is defined as an interactive zone with properties:
- `zone` - Unique zone identifier (e.g., "kai-desk")
- `agentId` - Agent identifier for presence/status integration

| Agent | Desk Zone | Location |
|-------|-----------|----------|
| Kai | kai-desk | Top-left |
| Zara | zara-desk | Top-center |
| Nyx | nyx-desk | Top-right |
| Sage | sage-desk | Bottom-left |
| Roya | roya-desk | Bottom-center |
| Finn | finn-desk | Bottom-right |

## Local Testing

To test maps locally:

1. **Start dev environment:**
   ```bash
   docker compose up
   ```

2. **Access map:**
   ```
   http://play.workadventure.localhost/_/global/maps.workadventure.localhost/hq/office.json
   ```

3. **Hot reload:**
   - Edit `office.json` in Tiled or text editor
   - Save changes
   - Hard refresh browser (Ctrl+Shift+R)

## Map Properties

All maps include metadata:
- `mapName` - Human-readable map name
- `mapDescription` - Brief description of the map's purpose

## Future Enhancements

Planned additions:
- Mission Control dashboard screen (embedded iframe)
- Meeting room with Jitsi integration
- Work Ledger status board
- Agent presence indicators (active/idle/offline)
- Interactive scripts for agent status updates

## Development

See [MAP_DEVELOPMENT.md](../../docs/maestro/MAP_DEVELOPMENT.md) for full map development guide.

## Tilesets Used

- `tileset1.png` - Basic tiles (walls, borders)
- `tileset5_export.png` - Office furniture, desks
- `tileset6_export.png` - Additional office objects
- `floortileset.png` - Floor textures
- `object_furniture.png` - Furniture objects

All tilesets are located in `maps/assets/` and are licensed under the WorkAdventure Specific Resources License.
