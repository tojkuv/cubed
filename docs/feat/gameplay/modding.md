# Modding Support

This document covers modding support: data-driven features and API extensions.

## Data-Driven Features

| Feature | Format |
|---------|--------|
| **Blocks** | JSON/JSON5 |
| **Items** | JSON/JSON5 |
| **Biomes** | JSON/JSON5 |
| **Recipes** | JSON/JSON5 |
| **Loot Tables** | JSON |
| **Advancements** | JSON |

## API Extensions

| Capability | Description |
|------------|-------------|
| **Custom Blocks** | Register new block types |
| **Custom Items** | Register new item types |
| **Custom Biomes** | Define new biome types |
| **Custom Entities** | Register new entity types |
| **Events** | Subscribe to game events |
| **Components** | Add custom ECS components |
| **Systems** | Add custom ECS systems |

## Mod Loading

| Stage | Description |
|-------|-------------|
| **Discovery** | Find mods in `mods/` directory |
| **Loading** | Load mod files (`.jar` or folder) |
| **Initialization** | Run mod initialization code |
| **Post-Init** | Complete mod setup |

## Mod Structure

```
mods/
└── example-mod/
    ├── mod.toml          # Mod metadata
    ├── blocks/           # Custom block definitions
    ├── items/            # Custom item definitions
    ├── data/             # Data files (recipes, loot, etc.)
    └── assets/           # Textures, sounds, models
```

## Related Documentation

- [Game Rules](./rules.md) - Configurable game rules for mods
- [World Generation](../world/) - Custom biomes and structures
