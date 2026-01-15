# Cubed Development Plan

## Overview
Start with a minimal, programmable voxel game inspired by Minecraft. Focus on core ECS architecture for extensibility. Use recommended crates for voxels (e.g., `bevy_voxel_world`). Build iteratively: basic world → player → interactions.

## Phase 1: Project Setup & Basic Voxels (1-2 days)
- **Create Project**: `cargo new cubed --bin`, add to `Cargo.toml`:
  ```
  [dependencies]
  bevy = "0.18"
  bevy_voxel_world = "0.6"  # For chunking/meshing
  noise = "0.8"             # Terrain gen
  bevy_fps_controller = "0.2"  # Player controls
  ```
- **Init App**: Basic Bevy app with default plugins. Add voxel world plugin.
- **Spawn Static Voxels**: Create a flat world of cubes (blocks) using ECS (entities with `Block` component, position, material). Render with meshes/materials.
- **Goal**: Run app showing a grid of blocks; verify ECS setup.

## Phase 2: Procedural World Generation (2-3 days)
- **Chunk System**: Implement 16x16x16 chunks loading/unloading based on player position.
- **Terrain Gen**: Use Simplex noise for heightmaps/biomes (e.g., grass, stone). Generate chunks asynchronously.
- **Meshing**: Convert voxel data to triangle meshes (greedy algorithm via `bevy_voxel_world`).
- **Goal**: Infinite world with varied terrain; test chunk loading.

## Phase 3: Player & Controls (2 days)
- **Player Entity**: Add `Player` component with position/velocity.
- **Movement**: FPS-style controls (WASD + mouse) using `bevy_fps_controller`. Add gravity/collisions.
- **Camera**: First-person view with raycasting for interactions.
- **Goal**: Walk around world, collide with blocks.

## Phase 4: Block Interactions (2-3 days)
- **Raycast**: Detect block under crosshair for placement/breaking.
- **Inventory**: Simple component for held blocks.
- **Break/Place**: Systems to modify voxel data, remesh affected chunks.
- **Goal**: Mine blocks, place new ones; basic survival mechanics.

## Phase 5: Polish & Extensions (Ongoing)
- **Performance**: Profile FPS; optimize meshing/rendering.
- **Features**: Lighting, textures, mobs (if desired).
- **Build/Test**: Use `cargo run --release`; add unit tests for systems.

## Tools & Best Practices
- **Code Structure**: Separate modules (e.g., `world.rs`, `player.rs`). Use Bevy's ECS patterns (queries, commands).
- **Debugging**: `bevy-inspector-egui` for entity inspection.
- **Testing**: Run lint/typecheck (`cargo clippy`, `cargo check`) after changes.
- **Resources**: Bevy docs, voxel examples (e.g., `bevy_voxel_world` repo).

This plan emphasizes programming-first design—focus on ECS logic over art. Total time: 1-2 weeks for MVP.