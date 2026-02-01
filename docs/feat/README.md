# Feature Documentation

This directory contains feature specifications for the voxel game project, organized by system domain.

## Directory Structure

```
docs/feat/
├── core/                    # Core game systems
│   ├── voxel-world.md       # Block registry, storage, chunks
│   └── blocks.md            # Block properties, interactions
├── player/                  # Player systems
│   ├── movement.md          # Walking, flying, swimming
│   ├── camera.md            # First-person, third-person
│   ├── interaction.md       # Mining, placing controls
│   └── stats.md             # Health, hunger, inventory
├── world/                   # World generation
│   ├── terrain.md           # Terrain generation algorithms
│   ├── biomes.md            # Biome system and placement
│   ├── ores.md              # Ore generation and distribution
│   └── structures.md        # Generated structures
├── physics/                 # Physics systems
│   ├── collision.md         # AABB, voxel grid, raycast
│   ├── gravity.md           # Player, entity, fluid gravity
│   ├── fluids.md            # Fluid flow and behavior
│   └── redstone.md          # Redstone components
├── rendering/               # Rendering systems
│   ├── materials.md         # Opaque, translucent, emissive
│   ├── lighting.md          # Sunlight, block light, AO
│   └── optimization.md      # Culling, LOD, instancing
├── persistence/             # Save/load and config
│   ├── save-load.md         # Save format and structure
│   └── config.md            # Graphics, controls, audio
├── gameplay/                # Game rules and modding
│   ├── rules.md             # Survival, creative, difficulty
│   └── modding.md           # Modding API and data-driven
└── performance.md           # FPS, memory, load targets
```

## Quick Links

| System | Key Files |
|--------|-----------|
| **Voxel World** | voxel-world.md, blocks.md |
| **Player** | movement.md, camera.md, stats.md |
| **World Gen** | terrain.md, biomes.md, ores.md |
| **Physics** | collision.md, gravity.md, fluids.md |
| **Rendering** | materials.md, lighting.md, optimization.md |
| **Persistence** | save-load.md, config.md |
| **Gameplay** | rules.md, modding.md |

## Related Documentation

- [ARCHITECTURE.md](../ARCHITECTURE.md) - Technical architectural patterns
- [README.md](../../README.md) - Project overview
