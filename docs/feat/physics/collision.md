# Collision Detection

This document covers collision detection: AABB, voxel grid, and raycast systems.

## Collision Types

| Type | Use Case |
|------|----------|
| **AABB Collision** | Player vs blocks |
| **Voxel Grid** | Precise voxel collision |
| **Raycast** | Block selection, projectiles |

## AABB Collision

| Parameter | Value | Description |
|-----------|-------|-------------|
| **Player Size** | 0.6 x 1.8 blocks | Standard hitbox |
| **Step Height** | 0.5 blocks | Maximum step height |
| **Collision Margin** | 0.01 blocks | Small buffer for stability |

## Voxel Grid Collision

| Feature | Description |
|---------|-------------|
| **Precise Check** | Check individual voxels |
| **Support Check** | Check if standing on block |
| **Collision Resolution** | Push out along shortest axis |

## Raycast

| Use Case | Description |
|----------|-------------|
| **Block Selection** | Identify targeted block |
| **Projectile Trajectory** | Calculate path for arrows/fireballs |
| **Line of Sight** | Check visibility between points |

## Related Documentation

- [Physics - Gravity](./gravity.md) - Collision during fall
- [Player - Movement](../player/movement.md) - Collision in movement
