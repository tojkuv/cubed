# Fluid System

This document covers fluid systems: flow, source blocks, and pressure.

## Fluid Properties

| Feature | Description |
|---------|-------------|
| **Flow** | Fluids spread to adjacent empty blocks |
| **Source Blocks** | Infinite fluid sources |
| **Pressure** | Fluids flow downhill |
| **Evaporation** | Fluids dry up in certain conditions |

## Fluid Types

| Type | Viscosity | Behavior |
|------|-----------|----------|
| **Water** | Low | Spreads quickly |
| **Lava** | High | Spreads slowly, creates stone |
| **Milk** | Medium | Non-flowing drink |

## Fluid Mechanics

| Feature | Description |
|---------|-------------|
| **Flow Distance** | Maximum 8 blocks from source |
| **Flow Rate** | Blocks update every tick |
| **Decay** | Fluids can evaporate or solidify |

## Player Interaction

| Interaction | Effect |
|-------------|--------|
| **Entering Fluid** | Slow movement, enable swimming |
| **Taking Damage** | Lava causes fire damage |
| **Bottling** | Collect fluid in bottles |

## Related Documentation

- [Physics - Gravity](./gravity.md) - Fluid gravity
- [Physics - Collision](./collision.md) - Collision with fluids
