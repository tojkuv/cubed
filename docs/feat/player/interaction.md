# Player Interaction

This document covers player interaction systems: mining, placing, sneak, and sprint.

## Interaction Controls

| Interaction | Input | Effect |
|-------------|-------|--------|
| **Left-Click** | Attack/Mine | Damage block or entity |
| **Right-Click** | Use/Place | Use item or place block |
| **Sneak** | Shift | Slow movement, prevent falling off edges |
| **Sprint** | Ctrl | Movement speed boost |

## Mining System

| Feature | Description |
|---------|-------------|
| **Mining Speed** | Based on tool type and block hardness |
| **Tool Types** | Pickaxe, axe, shovel, sword |
| **Tool Durability** | Tools degrade with use |
| **Enchantments** | Efficiency, Fortune, Silk Touch |

## Placement System

| Feature | Description |
|---------|-------------|
| **Placement Range** | Maximum reach distance |
| **Placement Preview** | Show ghost block before placement |
| **Rotation Support** | Rotate blocks before placement |
| **Valid Placement** | Check for support and collision |

## Related Documentation

- [Blocks](../core/blocks.md) - Block interaction targets
- [Camera](./camera.md) - Raycasting for block selection
- [Stats](./stats.md) - Tool durability and item usage
