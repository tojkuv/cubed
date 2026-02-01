# Voxel World Architecture

This document covers the voxel world system: block registry, voxel storage, chunk management, and world configuration.

## Block Registry

| Feature | Description | Implementation |
|---------|-------------|----------------|
| **Block Types** | Enumeration of all block variants | `enum BlockType { Air, Stone, Dirt, Grass, Wood, ... }` |
| **Block Properties** | Per-block attributes (hardness, opacity, etc.) | Trait-based `BlockProperties` |
| **Block Registration** | Dynamic block type addition | `BlockRegistry` resource |
| **Block Metadata** | Extended block data (rotation, variant) | `BlockState` component |

## Voxel Storage

| Feature | Description | Implementation |
|---------|-------------|----------------|
| **Sparse Storage** | Only store non-air blocks | `HashMap<VoxelCoord, BlockType>` |
| **Chunk Data** | Fixed-size voxel arrays per chunk | `ChunkData<T: VoxelStorage>` |
| **Voxel Coordinate** | 3D coordinate system | NewType for type safety |
| **Serialization** | Voxel to bytes conversion | Custom serializer |

## Chunk Management

| Feature | Description | Implementation |
|---------|-------------|----------------|
| **Chunk Size** | Dimensions (e.g., 16x16x16) | Configurable `CHUNK_SIZE` |
| **Chunk Position** | Chunk grid coordinates | `ChunkCoords` NewType |
| **Chunk State** | Loading, generating, ready, dirty | `ChunkState` enum |
| **Streaming** | Load/unload based on distance | `ChunkStreamingSystem` |
| **LOD Levels** | Distance-based detail reduction | `LOD0` (full), `LOD1` (half), etc. |

## World Configuration

| Feature | Description | Implementation |
|---------|-------------|----------------|
| **World Bounds** | Min/max Y coordinates | `WorldBounds` resource |
| **World Seed** | Deterministic generation seed | `WorldSeed` resource |
| **Biome Map** | Biome assignment per region | `BiomeRegistry` |
| **Time System** | Day/night cycle | `WorldTime` resource |

## Related Documentation

- [Blocks](./blocks.md) - Block properties and interactions
- [Terrain Generation](../world/terrain.md) - World generation patterns
- [Chunk Streaming](../performance.md) - Performance considerations
