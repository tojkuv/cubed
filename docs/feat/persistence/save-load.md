# Save/Load System

This document covers the save/load system: save format, contents, and auto-save features.

## Save Format

| Data | Format | Compression |
|------|--------|-------------|
| **Chunk Data** | Binary | LZ4 or zstd |
| **Player Data** | JSON/RON | None |
| **World Data** | Binary | None |

## Save Contents

| Data | Description |
|------|-------------|
| **Blocks** | All chunk voxel data |
| **Entities** | Persistent entities |
| **Player** | Position, inventory, stats |
| **World** | Seed, time, map features |

## Save Structure

| Directory | Contents |
|-----------|----------|
| `level.dat` | World metadata |
| `region/` | Chunk data in regions |
| `playerdata/` | Player save files |
| `data/` | World data (biomes, etc.) |

## Auto-Save

| Feature | Description |
|---------|-------------|
| **Interval** | Every 5 minutes |
| **On Exit** | Always save on quit |
| **Backup** | Keep last 3 saves |
| **Emergency** | Save on crash detection |

## Related Documentation

- [Configuration](./config.md) - Save location settings
- [Performance](../performance.md) - Save load time targets
