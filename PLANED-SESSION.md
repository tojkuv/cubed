# Continuous World Demo Refactor Plan

## Overview

Refactor the project to make **continuous-world** the sole demo, using trait-based modularity, proper separation of concerns, error handling, structured logging, and comprehensive testing.

## Current State Analysis

| Aspect | Current | Target |
|--------|---------|--------|
| Demos | 6 (single-block, shape, culling-shape, chunk-culling, chunk-cluster, continuous-world) | 1 (continuous-world) |
| Architecture | Custom spawning logic in demo | Trait-based unified `VoxelWorldPlugin` |
| Config | Ad-hoc in `continuous_demo.rs` | `VoxelWorldConfig` trait implementation |
| Error Handling | Basic `warn!` | `thiserror` types with events |
| Logging | Target-based | Structured with `tracing` spans |
| Tests | 2 basic tests | Comprehensive edge case coverage |

## Architecture Reference

Based on `.ref/bevy_voxel_world-0.14.0` patterns:
- Generic plugin with `PhantomData` for type-safe configs
- `VoxelWorldConfig` trait with defaults for all settings
- Event-based lifecycle (`ChunkWillSpawn`, `ChunkSpawned`, etc.)
- Builder pattern for plugin configuration

## Phased Implementation

### Phase 1: Unified VoxelWorldPlugin (Use Existing Work)

**Status:** Foundation already created in `src/voxel/world/plugin.rs`

**Actions:**
- [ ] Review existing `VoxelWorldPlugin<C>` implementation
- [ ] Ensure proper chunk lifecycle (loading → generating → spawning → despawning)
- [ ] Add comprehensive error events
- [ ] Add structured logging with spans

### Phase 2: Create ContinuousWorldConfig

**New File:** `src/world/config/continuous_world_config.rs`

```rust
pub struct ContinuousWorldConfig {
    pub spawning_distance: u32,
    pub chunk_size: u32,
    pub wireframes_enabled: bool,
    pub min_chunk_y: i32,
    pub max_chunk_y: i32,
    pub generator: Arc<dyn Fn(ChunkCoords) -> VoxelArray + Send + Sync>,
}

impl VoxelWorldConfig for ContinuousWorldConfig {
    type MaterialIndex = u32;

    fn spawning_distance(&self) -> u32 { self.spawning_distance }
    fn chunk_size(&self) -> u32 { self.chunk_size }
    fn show_wireframes(&self) -> bool { self.wireframes_enabled }
    fn min_chunk_y(&self) -> i32 { self.min_chunk_y }
    fn max_chunk_y(&self) -> i32 { self.max_chunk_y }
    fn chunk_generator(&self) -> Arc<dyn Fn(ChunkCoords) -> VoxelArray + Send + Sync> {
        Arc::clone(&self.generator)
    }
}
```

**Actions:**
- [ ] Create `ContinuousWorldConfig` struct
- [ ] Implement `Default` for sensible defaults
- [ ] Implement `VoxelWorldConfig` trait
- [ ] Add builder pattern for customization
- [ ] Write unit tests for config validation

### Phase 3: Refactor ContinuousDemoPlugin

**File:** `src/world/continuous_demo.rs` (refactor)

```rust
pub struct ContinuousDemoPlugin;

impl Plugin for ContinuousDemoPlugin {
    fn build(&self, app: &mut App) {
        app.add_plugins(VoxelWorldPlugin::<ContinuousWorldConfig>::with_config(
            ContinuousWorldConfig::default()
        ));
        // Only add demo-specific setup (player, lighting, etc.)
    }
}
```

**Responsibilities:**
- [ ] Spawn player and camera
- [ ] Configure floor generator via config
- [ ] Set up lighting
- [ ] Remove chunk loading/spawning logic (delegate to `VoxelWorldPlugin`)

### Phase 4: Remove Other Demos

**Files to Archive/Remove:**
- `src/demo/single_block_demo.rs`
- `src/demo/shape_demo.rs`
- `src/demo/culling_shape_demo.rs`
- `src/demo/chunk_culling_demo.rs`
- `src/demo/chunk_cluster_demo.rs`
- `src/demo/terrain_patterns.rs`
- `src/demo/scenes.rs`

**Files to Update:**
- [ ] `src/main.rs` - Remove demo selection, run `ContinuousDemoPlugin` directly
- [ ] `src/lib.rs` - Remove demo exports, keep only essential exports
- [ ] `src/imports.rs` - Clean up demo imports

### Phase 5: Error Handling with Thiserror

**File:** `src/voxel/world/events.rs` (enhance)

```rust
#[derive(Error, Debug)]
pub enum ChunkError {
    #[error("Generation failed for chunk {0:?}: {1}")]
    GenerationFailed(ChunkCoords, String),

    #[error("Mesh creation failed for chunk {0:?}: {1}")]
    MeshCreationFailed(ChunkCoords, String),

    #[error("Spawning failed for chunk {0:?}: {1}")]
    SpawningFailed(ChunkCoords, String),
}
```

**Actions:**
- [ ] Define error types with `thiserror`
- [ ] Emit `ChunkGenerationFailed` events on errors
- [ ] Log errors with `warn!` at appropriate targets
- [ ] Write tests for error propagation

### Phase 6: Structured Logging

**Apply `#[tracing::instrument]` to all systems:**

```rust
#[tracing::instrument(
    level = "trace",
    target = "chunk_pipeline",
    skip(scheduler, loader, config),
    fields(player_x, player_y, player_z)
)]
fn update_visible_chunks<C: VoxelWorldConfig>(...) { ... }
```

**Actions:**
- [ ] Add instruments to all VoxelWorldPlugin systems
- [ ] Use consistent target names: `chunk_pipeline`, `chunk_loading`, `chunk_errors`
- [ ] Add span fields for debugging (coords, player position, etc.)
- [ ] Ensure no `info!` spam in hot paths (use `debug!` or `trace!`)

### Phase 7: Comprehensive Testing

**New Test File:** `tests/continuous_world_tests.rs`

| Test Category | Tests |
|--------------|-------|
| Config validation | Invalid distance (=0), Y range (min > max), chunk size (=0) |
| Chunk lifecycle | Request → Generate → Spawn → Despawn flow |
| Edge cases | Boundary coords, empty chunks, large distances, simultaneous requests |
| Performance | Frame budget adherence, queue overflow handling |
| Player movement | Chunk loading/unloading on movement |

**Actions:**
- [ ] Create integration tests
- [ ] Add unit tests for error cases
- [ ] Test with different config values
- [ ] Verify no test pollution between runs

## Implementation Order

1. Write this plan to `PLAN.md`
2. Phase 1: Review and enhance `VoxelWorldPlugin`
3. Phase 2: Create `ContinuousWorldConfig`
4. Phase 3: Refactor `ContinuousDemoPlugin`
5. Phase 4: Remove other demos
6. Phase 5: Add error types
7. Phase 6: Add structured logging
8. Phase 7: Write tests

## Commands

```bash
# During development
cargo check                          # Fast compile check
cargo test --lib                     # Unit tests
cargo test --test continuous_world_tests  # Integration tests

# Run the demo
cargo run                            # Continuous world demo (default)
```

## Success Criteria

- [ ] Single demo runs without errors
- [ ] All 334+ existing tests pass
- [ ] New tests added for edge cases
- [ ] No `unwrap()`, `panic!`, or `expect!` in hot paths
- [ ] Structured logging with spans
- [ ] Error types with thiserror
- [ ] Trait-based architecture (VoxelWorldConfig, ChunkGenerator, etc.)
