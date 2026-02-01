# Voxel Materials

This document covers voxel rendering materials: opaque, translucent, transparent, and emissive materials.

## Material Types

| Material Type | Description |
|---------------|-------------|
| **Opaque** | Standard solid blocks |
| **Translucent** | Partial light transmission |
| **Transparent** | Full light transmission |
| **Emissive** | Light-emitting blocks |

## Material Properties

| Property | Type | Description |
|----------|------|-------------|
| **Alpha** | f32 | Opacity (0.0-1.0) |
| **Emission** | f32 | Light emission (0.0-1.0) |
| **Roughness** | f32 | Surface roughness (0.0-1.0) |
| **Metallic** | f32 | Metallic appearance (0.0-1.0) |

## Texture System

| Feature | Description |
|---------|-------------|
| **Texture Atlas** | Single texture for all blocks |
| **UV Mapping** | Texture coordinates per face |
| **Texture Animation** | Animated textures for water/lava |

## Related Documentation

- [Lighting](./lighting.md) - Lighting interaction with materials
- [Optimization](./optimization.md) - Material-based optimization
