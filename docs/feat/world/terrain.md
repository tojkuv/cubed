# Terrain Generation

This document covers terrain generation: biome-specific terrain, noise types, and generation algorithms. Terrain is generated AFTER biome classification.

## Generation Pipeline

| Phase | Description | Depends On |
|-------|-------------|------------|
| 1 | Continental mask | World seed |
| 2 | Climate map | Continental mask, position |
| 3 | Biome classification | Climate map |
| 4 | Biome parameters | Biome ID |
| 5 | Terrain height | Continental mask, biome parameters |
| 6 | Erosion | Terrain height, biome erosion type |
| 7 | Surface blocks | Biome surface type |

## Biome-Specific Terrain

Each biome generates terrain differently based on its parameters.

| Parameter | Type | Description |
|-----------|------|-------------|
| **Base Height** | f32 | Starting height (0.0 to 1.0) |
| **Height Variation** | f32 | Amplitude of height noise |
| **Roughness** | f32 | Frequency of detail noise |
| **Erosion Type** | enum | Thermal, Hydraulic, Glacial, Wind, Stagnant |

## Noise Pipeline per Biome

| Stage | Noise Type | Purpose |
|-------|------------|---------|
| Continental | FBM (scale: 1/4000) | Large-scale landmass shape |
| Biome Base | FBM (scale: 1/256) | Biome height base |
| Biome Detail | Ridged (scale: 1/32) | Local variation |
| Micro Detail | Value (scale: 1/4) | Small features |

## Erosion Types

| Erosion | Description | Best For |
|---------|-------------|----------|
| **Thermal** | Random walk smoothing | Mountains, deserts |
| **Hydraulic** | Water-based erosion | Plains, forests |
| **Glacial** | Ice-based shaping | Cold biomes |
| **Wind** | Sand dune formation | Desert edges |
| **Stagnant** | No erosion | Swamps, marshes |

## Height Modification Formula

```
height = continental_mask * 0.5 + biome_base + 
         biome_variation * noise + 
         erosion_modifier
```

## Noise Parameters

| Parameter | Continental | Biome Base | Detail |
|-----------|-------------|------------|--------|
| **Scale** | 1/4000 | 1/256 | 1/32 |
| **Octaves** | 4 | 6 | 4 |
| **Persistence** | 0.5 | 0.5 | 0.5 |
| **Lacunarity** | 2.0 | 2.0 | 2.0 |

## Surface Block Placement

Surface blocks are placed based on biome parameters.

| Layer | Block | Depth |
|-------|-------|-------|
| Surface | biome.surface | 1 block |
| Subsurface | biome.subsurface | 1-3 blocks |
| Base | Stone | Remainder |

## Related Documentation

- [Biomes](./biomes.md) - Biome classification before terrain
- [Ores](./ores.md) - Ore generation in terrain
