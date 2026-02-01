# Block System

This document covers block properties, interactions, and variants.

## Block Properties

| Property | Type | Description |
|----------|------|-------------|
| **Solidity** | `bool` | Whether blocks movement |
| **Opacity** | `u8` | Light blocking (0-15) |
| **Hardness** | `f32` | Mining time multiplier |
| **Luminance** | `u8` | Light emission (0-15) |
| **Flammability** | `f32` | Chance to catch fire |

## Block Interactions

| Interaction | Description |
|-------------|-------------|
| **Mining** | Remove block with tool, takes time based on hardness |
| **Placing** | Add block at target position if empty |
| **Interaction** | Trigger block-specific behavior (lever, button) |
| **Collision** | Prevent entity movement through solid blocks |

## Block Variants

| Variant Type | Description |
|--------------|-------------|
| **Rotation** | Blocks with orientation (log, stairs) |
| **Orientation** | Directional blocks (pistons, furnaces) |
| **Moisture** | Farmland wet/dry states |
| **Power** | Redstone power levels (0-15) |

## Related Documentation

- [Voxel World](./voxel-world.md) - Chunk management and storage
- [Physics - Collision](../physics/collision.md) - Block collision system
- [Interaction](../player/interaction.md) - Player block interaction
