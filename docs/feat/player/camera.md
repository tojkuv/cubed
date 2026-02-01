# Player Camera

This document covers camera control systems: first-person, third-person, and FOV effects.

## Camera Modes

| Mode | Description |
|------|-------------|
| **First-Person** | Camera at eye level, mouse look |
| **Third-Person** | Camera behind player, orbit control |

## Camera Features

| Feature | Description |
|---------|-------------|
| **Smoothing** | Camera lerp for smooth transitions |
| **FOV Changes** | Dynamic field of view on sprinting |
| **Mouse Look** | Pitch and yaw control |
| **Head Bobbing** | Subtle camera movement while walking |

## Camera Parameters

| Parameter | Value | Description |
|-----------|-------|-------------|
| **Field of View** | 70-110 degrees | Dynamic FOV range |
| **Sensitivity** | 0.5-2.0 | Mouse sensitivity multiplier |
| **Third-Person Distance** | 3-8 blocks | Camera distance from player |
| **Smooth Time** | 0.1-0.5 seconds | Lerp interpolation time |

## Related Documentation

- [Movement](./movement.md) - Camera movement synchronization
- [Interaction](./interaction.md) - Camera-based block selection
