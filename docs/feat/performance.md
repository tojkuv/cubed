# Performance Targets

This document covers performance targets: frame rate, memory budgets, and load times.

## Frame Rate Targets

| Target | Requirement |
|--------|-------------|
| **Minimum** | 30 FPS at render distance 8 |
| **Target** | 60 FPS at render distance 16 |
| **Maximum** | 144 FPS at render distance 32 |

## Memory Budget

| Resource | Budget |
|----------|--------|
| **Chunks** | 256 MB (at render distance 16) |
| **Entities** | 64 MB |
| **Textures** | 128 MB |
| **Meshes** | 256 MB |
| **Audio** | 64 MB |
| **Total** | ~768 MB |

## Load Time Targets

| Action | Target |
|--------|--------|
| **New World** | < 10 seconds |
| **Load World** | < 5 seconds |
| **Teleport** | < 1 second |
| **Chunk Generation** | < 100ms per chunk |

## Performance Monitoring

| Metric | Description |
|--------|-------------|
| **FPS** | Frames per second |
| **Frame Time** | Time per frame (ms) |
| **Memory Usage** | Current memory consumption |
| **Chunk Load Time** | Time to load a chunk |
| **Mesh Build Time** | Time to build chunk mesh |

## Optimization Priorities

| Priority | Target |
|----------|--------|
| **Critical** | Chunk streaming performance |
| **High** | Meshing algorithm efficiency |
| **Medium** | Entity update overhead |
| **Low** | UI rendering performance |

## Related Documentation

- [Rendering - Optimization](../rendering/optimization.md) - Rendering optimizations
- [Persistence - Save/Load](../persistence/save-load.md) - Save/load performance
