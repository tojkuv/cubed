# Player Stats

This document covers player stats: health, hunger, oxygen, and inventory.

## Health System

| Stat | Range | Description |
|------|-------|-------------|
| **Health** | 0-20 | Player damage track |
| **Absorption** | 0-20 | Extra hearts from golden apples |
| **Damage Sources** | Fall, fire, drowning, mobs | Different damage types |

## Hunger System

| Stat | Range | Description |
|------|-------|-------------|
| **Hunger** | 0-20 | Decreases with activity |
| **Saturation** | 0-20 | Hidden buffer that depletes first |
| **Exhaustion** | 0-40 | Builds up from activities |

## Oxygen System

| Stat | Range | Description |
|------|-------|-------------|
| **Oxygen** | 0-20 | Decreases underwater |
| **Bubbles** | Visual indicator of oxygen |
| **Drowning** | Takes damage when oxygen reaches 0 |

## Inventory System

| Feature | Description |
|---------|-------------|
| **Hotbar** | Quick-access 9 slots |
| **Main Inventory** | 27 slots for storage |
| **Creative Mode** | Infinite blocks, instant place |
| **Crafting** | 3x3 grid crafting |

## Related Documentation

- [Game Rules](../gameplay/rules.md) - Health and hunger configuration
- [Interaction](./interaction.md) - Damage and item usage
