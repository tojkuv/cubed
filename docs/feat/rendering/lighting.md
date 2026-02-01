# Lighting System

This document covers lighting systems: sunlight, block light, ambient occlusion, and shadows.

## Light Types

| Feature | Description |
|---------|-------------|
| **Sunlight** | Directional, time-based intensity |
| **Block Light** | Emitted by light sources |
| **Ambient Occlusion** | Corner shadowing |
| **Shadow Mapping** | Dynamic shadows |

## Light Propagation

| Type | Range | Behavior |
|------|-------|----------|
| **Sunlight** | Infinite | Diminishes underground |
| **Torch Light** | 14 blocks | Radial decay |
| **Sea Lantern** | 15 blocks | Bright source |

## Lighting Algorithm

| Stage | Description |
|-------|-------------|
| **Sunlight Propagation** | Calculate light from sky |
| **Block Light Propagation** | Calculate light from sources |
| **Occlusion** | Apply ambient occlusion |
| **Rendering** | Use light data in shader |

## Light Values

| Value | Meaning |
|-------|---------|
| 0 | Complete darkness |
| 15 | Full brightness |

## Related Documentation

- [Materials](./materials.md) - Light interaction with materials
- [Core - Voxel World](../core/voxel-world.md) - Block opacity affecting light
