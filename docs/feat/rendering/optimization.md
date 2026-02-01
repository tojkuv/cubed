# Rendering Optimization

This document covers rendering optimization: frustum culling, LOD, instancing, and texture atlases.

## Optimization Techniques

| Technique | Benefit |
|-----------|---------|
| **Frustum Culling** | Skip off-screen chunks |
| **LOD Meshing** | Lower detail at distance |
| **Instancing** | Single draw call per block type |
| **Texture Atlases** | Single texture for all blocks |

## Culling Strategies

| Type | Description |
|------|-------------|
| **Frustum Culling** | Skip chunks outside camera view |
| **Distance Culling** | Skip chunks beyond render distance |
| **Occlusion Culling** | Skip hidden chunks |

## LOD Levels

| Level | Distance | Detail |
|-------|----------|--------|
| **LOD0** | 0-8 chunks | Full detail |
| **LOD1** | 8-16 chunks | Reduced detail |
| **LOD2** | 16+ chunks | Minimal detail |

## Draw Call Optimization

| Technique | Reduction |
|-----------|-----------|
| **Instancing** | ~100x fewer draw calls |
| **Batching** | Group similar blocks |
| **Texture Atlases** | Single texture bind |

## Related Documentation

- [Materials](./materials.md) - Material properties for optimization
- [Performance](../performance.md) - Performance targets
