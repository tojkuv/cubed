# Biome System

This document covers the biome system: biome placement, characteristics, and transitions. Biomes are determined FIRST, before terrain generation.

## Generation Pipeline

| Phase | Description | Output |
|-------|-------------|--------|
| 1 | Continental mask | Land/ocean classification |
| 2 | Climate map | Temperature and moisture per position |
| 3 | Biome classification | Biome ID using Whittaker diagram |
| 4 | Biome parameters | Height, roughness, erosion, surface |
| 5 | Terrain height | Biome-modified height generation |
| 6 | Surface blocks | Block placement per biome |

## Climate Model

Climate is determined by position, not geography. Each chunk vertex has a climate value.

### Temperature Factors

| Factor | Range | Description |
|--------|-------|-------------|
| **Polar Factor** | -1.0 to 1.0 | Distance from poles (center = hot, edges = cold) |
| **Elevation Factor** | -0.5 to 0.5 | Higher elevation = colder |

**Formula:** `temperature = polar_factor + elevation_factor`

### Moisture Factors

| Factor | Range | Description |
|--------|-------|-------------|
| **Ocean Proximity** | 0.0 to 1.0 | Closer to ocean = more moisture |
| **Rain Shadow** | 0.0 to 1.0 | Behind mountains = less moisture |

**Formula:** `moisture = ocean_proximity * (1.0 - rain_shadow)`

## Whittaker Biome Diagram

Biomes are classified by temperature and moisture.

| Moisture → | 0.0 (Dry) | 0.3 | 0.5 | 0.7 | 1.0 (Wet) |
|-------------|-----------|-----|-----|-----|-----------|
| **Temp +1.0** | Scorch | Arid | Savanna | Jungle | Rainforest |
| **Temp +0.5** | Dunes | Plains | Forest | Deep Forest | Swamp |
| **Temp 0.0** | Tundra | Prairie | Taiga | Dense Taiga | Marsh |
| **Temp -0.5** | Wastes | Snow Plains | Snow Taiga | Snow Forest | Frozen Marsh |
| **Temp -1.0** | Glacial | Glacial Plains | Glacial Taiga | Glacial Forest | Ice Sheet |

## Biome Parameters

Each biome defines terrain characteristics.

| Biome | Height | Roughness | Erosion | Surface |
|-------|--------|-----------|---------|---------|
| Scorch | Low | Smooth | Thermal | Netherrack |
| Arid | Low | Flat | Thermal | Sand |
| Dunes | Low | Gentle | Wind | Sand |
| Plains | Medium | Smooth | Hydraulic | Grass |
| Prairie | Medium | Gentle | Hydraulic | Grass |
| Forest | Medium | Moderate | Hydraulic | Grass + Trees |
| Jungle | Medium | Rough | Hydraulic | Jungle Grass |
| Deep Forest | Medium-High | Rough | Hydraulic | Coarse Dirt |
| Swamp | Low | Flat | Stagnant | Swamp Grass |
| Taiga | Low | Gentle | Thermal | Podzol |
| Snow Taiga | Low | Gentle | Thermal | Snow Podzol |
| Snow Forest | Low-Medium | Moderate | Thermal | Snow + Trees |
| Tundra | Low-Medium | Gentle | Thermal | Snow Grass |
| Wastes | Low | Flat | Glacial | Snow Stone |
| Snow Plains | Low | Flat | Glacial | Snow |
| Marsh | Low | Flat | Stagnant | Marsh Grass |
| Frozen Marsh | Low | Flat | Stagnant | Ice + Snow |
| Glacial | Very Low | Smooth | Glacial | Ice |
| Glacial Plains | Very Low | Smooth | Glacial | Snow Ice |
| Glacial Taiga | Low | Gentle | Glacial | Snow + Pine |
| Glacial Forest | Low-Medium | Moderate | Glacial | Snow + Pine |
| Ice Sheet | Very Low | Flat | Glacial | Packed Ice |

## Biome Edges

| Type | Description |
|------|-------------|
| **Hard** | Instant biome switch at chunk boundary |
| **Blended** | 2-4 chunk linear interpolation |
| **Mosaic** | Small patches of secondary biome |

## Continental Mask

The continental mask defines land vs ocean at a very large scale.

| Value | Meaning |
|-------|---------|
| -1.0 to -0.3 | Deep ocean |
| -0.3 to 0.0 | Shallow ocean |
| 0.0 to 0.3 | Coastline |
| 0.3 to 1.0 | Continental interior |

Ocean biomes override land biomes regardless of temperature/moisture.

## Related Documentation

- [Terrain](./terrain.md) - Biome-specific terrain generation
- [Ores](./ores.md) - Ore generation by biome
- [Structures](./structures.md) - Structure generation by biome
