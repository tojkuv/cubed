# Gravity System

This document covers gravity systems: player, entity, and fluid gravity.

## Gravity Types

| Feature | Description |
|---------|-------------|
| **Player Gravity** | Constant downward acceleration |
| **Entity Gravity** | Items, mobs fall |
| **Fluid Gravity** | Slower fall through liquid |

## Gravity Parameters

| Parameter | Value | Description |
|-----------|-------|-------------|
| **Base Gravity** | 0.08 m/tick | Standard gravity |
| **Terminal Velocity** | 78.4 m/tick | Maximum fall speed |
| **Sprint Jump** | 0.42 m/tick | Jump velocity |
| **Fluid Gravity** | 0.04 m/tick | Gravity in water |

## Gravity States

| State | Gravity Applied |
|-------|-----------------|
| **Airborne** | Full gravity |
| **Grounded** | No gravity |
| **Swimming** | Reduced gravity |
| **Flying** | No gravity |

## Fall Damage

| Fall Distance | Damage | Formula |
|---------------|--------|---------|
| 0-2 blocks | None | Below threshold |
| 3+ blocks | Proportional | (distance - 2) * 2 |

## Related Documentation

- [Physics - Collision](./collision.md) - Collision during fall
- [Physics - Fluids](./fluids.md) - Fluid gravity effects
