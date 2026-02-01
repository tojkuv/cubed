# Player Movement

This document covers player movement systems: walking, flying, swimming, climbing, and jumping.

## Movement Types

| Movement Type | Description |
|---------------|-------------|
| **Walking** | Standard ground movement, collision-aware |
| **Flying** | Free movement in any direction |
| **Swimming** | Movement through liquid blocks |
| **Climbing** | Movement up ladders/vines |
| **Jumping** | Vertical impulse with gravity |

## Movement States

| State | Trigger | Behavior |
|-------|---------|----------|
| **Grounded** | Touching solid block | Normal movement speed |
| **Airborne** | Not touching solid block | Gravity applies |
| **Swimming** | Inside liquid block | Slower movement, no gravity |
| **Flying** | Creative mode or Elytra | No gravity, free movement |

## Movement Parameters

| Parameter | Value | Description |
|-----------|-------|-------------|
| **Walk Speed** | 4.317 m/s | Base walking speed |
| **Sprint Speed** | 5.612 m/s | Sprinting speed multiplier |
| **Jump Height** | 1.25 blocks | Standard jump |
| **Gravity** | 0.08 m/tick | Downward acceleration |

## Related Documentation

- [Camera](./camera.md) - Camera control during movement
- [Interaction](./interaction.md) - Movement-based interactions
- [Physics - Gravity](../physics/gravity.md) - Gravity system
