# Map Development for Maestro

This guide covers map development for the Maestro agent office space.

## Prerequisites

- Local dev environment running (see [CONTRIBUTING.md](../../CONTRIBUTING.md))
- [Tiled Map Editor](https://www.mapeditor.org/) installed (v1.10+)

## Directory Structure

```
maps/
├── hq/                      # Maestro headquarters maps
│   ├── office.json          # Main office map (6 agent desks)
│   ├── scripts/             # Map interaction scripts
│   └── assets/              # Tilesets and sprites
└── tests/                   # Test maps
```

## Hot Reload Workflow

WorkAdventure supports hot reloading of map files in development mode:

1. **Edit map in Tiled**
   - Open `maps/hq/office.json` in Tiled
   - Make your changes (add objects, modify layers, etc.)
   - Save the file (`Ctrl+S` / `Cmd+S`)

2. **Refresh browser**
   - Go to http://play.workadventure.localhost/
   - Hard refresh (`Ctrl+Shift+R` / `Cmd+Shift+R`)
   - Changes should be visible immediately

3. **No container rebuild needed**
   - Maps are mounted as volumes in docker-compose
   - Changes to `.json` files are picked up instantly
   - Only rebuild if you modify TypeScript/server code

## Creating a New Map

### 1. Create in Tiled

```bash
# Start from a template or create new
cp maps/starter/map.json maps/hq/new-room.json
```

Open in Tiled:
- **File → New → New Map**
- **Tile Layer Format:** CSV
- **Tile Render Order:** Right Down
- **Map Size:** 20×20 tiles (640×640 px) for small rooms
- **Tile Size:** 32×32 px (standard WorkAdventure size)

### 2. Add Required Layers

Minimum layers (bottom to top):
1. **floor** — Base floor tiles
2. **walls** — Wall tiles
3. **objects** — Furniture, decorations
4. **collision** — Collision layer (invisible, marks unwalkable areas)
5. **start** — Player spawn point (object layer with "start" object)

### 3. Set Map Properties

In Tiled, go to **Map → Map Properties** and add:

| Property | Type | Value | Purpose |
|----------|------|-------|---------|
| `script` | string | `scripts/office.ts` | Interactive scripting |
| `exitUrl` | string | `/@/hq/lobby.json` | Where "outside" leads |

### 4. Add Collision Areas

On the `collision` layer:
- Use any tileset tile (it won't be visible)
- Place tiles where players shouldn't walk (walls, furniture)
- This layer is automatically hidden in-game

### 5. Test Locally

```bash
# Make sure dev environment is running
docker compose up

# Navigate to your map
http://play.workadventure.localhost/_/global/maps.workadventure.localhost/hq/new-room.json
```

## Interactive Map Features

### Entry/Exit Zones

Use object layers to define zones:

```json
{
  "name": "exit-to-lobby",
  "type": "area",
  "properties": [
    { "name": "exitUrl", "type": "string", "value": "/@/hq/lobby.json" }
  ]
}
```

### Desk Zones (Agent Presence)

```json
{
  "name": "desk-nyx",
  "type": "area",
  "properties": [
    { "name": "zone", "type": "string", "value": "nyx-desk" },
    { "name": "script", "type": "string", "value": "showAgentStatus('nyx')" }
  ]
}
```

### Embedded Websites

```json
{
  "name": "mission-control-screen",
  "type": "area",
  "properties": [
    { "name": "openWebsite", "type": "string", "value": "https://maestro.localhost/mission-control" },
    { "name": "openWebsiteAllowApi", "type": "bool", "value": true }
  ]
}
```

## Best Practices

### Performance
- Keep maps under 100×100 tiles for good performance
- Minimize tile layer count (max 10 layers)
- Use shared tilesets to reduce memory usage

### Agent Office Layout
- 6 desks for agents: Zara, Nyx, Sage, Roya, Finn, Kai
- Central collaboration area
- Mission Control dashboard wall
- Meeting room (future)

### Version Control
- Commit map `.json` files, not Tiled project files (`.tmx`)
- Keep tileset images in `maps/hq/assets/`
- Add descriptive commit messages for map changes

## Debugging Maps

### Common Issues

**Map doesn't load:**
- Check browser console for errors
- Verify JSON is valid: `cat maps/hq/office.json | jq .`
- Ensure all referenced tilesets exist

**Collision not working:**
- Verify collision layer exists
- Check layer is named exactly `collision`
- Ensure tiles are placed on collision areas

**Hot reload not working:**
- Hard refresh browser (`Ctrl+Shift+R`)
- Check file was saved in Tiled
- Verify docker volume mount: `docker compose exec play ls /usr/src/app/maps/hq/`

## Resources

- [WorkAdventure Map Building Docs](https://docs.workadventu.re/map-building/)
- [Tiled Editor Manual](https://doc.mapeditor.org/)
- [Map Starter Kit](https://github.com/workadventure/map-starter-kit)
- [Community Maps](https://github.com/workadventure/awesome-workadventure)

## Getting Help

- Check existing Maestro maps in `maps/hq/`
- Review test maps in `maps/tests/`
- Ask in Maestro team chat
- Upstream WorkAdventure: [Discord](https://discord.gg/G6Xh9ZM9aR)
