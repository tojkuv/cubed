# Redstone System

This document covers the redstone system: dust, repeater, comparator, torch, and lever components.

## Redstone Components

| Component | Function |
|-----------|----------|
| **Dust** | Transmits signal 15 blocks |
| **Repeater** | Extends signal, delays |
| **Comparator** | Measures signal strength |
| **Torch** | Emits signal when off |
| **Lever** | Toggleable signal source |
| **Button** | Pulse signal source |
| **Pressure Plate** | Entity-triggered signal |
| **Detector Rail** | Minecart-triggered signal |

## Signal Propagation

| Stage | Description |
|-------|-------------|
| **Source** | Generate initial signal |
| **Dust** | Signal decreases by 1 per block |
| **Repeater** | Boost signal to 15, add delay |
| **Comparator** | Measure input, compare to output |

## Signal Strength

| Source | Strength |
|--------|----------|
| **Dust** | 1-15 (decreases by 1 per block) |
| **Torch** | 15 (constant) |
| **Repeater** | 15 (boosted) |
| **Comparator** | Same as input (mode-dependent) |

## Redstone Circuits

| Circuit Type | Description |
|--------------|-------------|
| **NOT Gate** | Inverts signal |
| **OR Gate** | Combines inputs |
| **AND Gate** | Requires all inputs |
| **XOR Gate** | Exclusive or |
| **RS Latch** | Memory cell |
| **Clock** | Pulse generator |

## Related Documentation

- [Physics - Collision](./collision.md) - Pressure plate collision
