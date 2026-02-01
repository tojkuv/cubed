# Cubed Workspace Architecture

This document outlines the architectural patterns and design decisions for the voxel game project. See [FEATURES.md](./FEATURES.md) for game-specific feature specifications.

## Core Patterns

### Core Engine Architecture

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Core Engine** | Bevy ECS | Data-oriented game loop and entity management | Native to bevy 0.17, excellent performance, parallel execution |
| **Modularity** | Plugin Architecture | Compose game features | Testable modules, hot-reload capable, all references use this |
| **Modularity** | Feature-gated Modules | Conditional compilation | Smaller binaries, cleaner public API |

### World Management

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **World Config** | Trait-based Config (`VoxelWorldConfig`) | Define world generation rules | Pluggable generation, separation of concerns |
| **World State** | Resource-based State | Store global configuration | Native Bevy pattern, easy `Res<T>` access, serializable |
| **Chunk Storage** | Component-based Chunks | Store chunks as entities | Spatial queries, chunk-level systems |
| **Coordinates** | NewType for Chunk Position | Type-safe coordinates | Prevents coordinate confusion, compile-time checking |

### Error Handling & Logging

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Errors** | Result-based Error Types | Explicit error propagation | Rust idiomatic, composable, no exceptions |
| **Diagnostics** | Bevy Error Codes | Runtime error documentation | User-friendly messages |
| **Logging** | `tracing` crate | Structured observability | Bevy's choice, spans/fields support |
| **Filtering** | `EnvFilter` + `RUST_LOG` | Runtime log control | No recompilation needed |
| **Namespacing** | `target: "module"` | Crate-level filtering | Separate app logs from dependencies |
| **Instrumentation** | `#[tracing::instrument]` | Automatic span creation | Debug execution flow |

### Log Levels

| Level | Use Case | Example |
|-------|----------|---------|
| **ERROR** | Unrecoverable failures | `error!(?err, "Failed to load chunk")` |
| **WARN** | Unexpected but recoverable | `warn!("Texture not found, using default")` |
| **INFO** | Significant events | `info!("Plugin initialized")` |
| **DEBUG** | Detailed flow | `debug!(?coords, "Processing chunk")` |
| **TRACE** | Frame-by-frame noise | `trace!("Update tick")` |

### Persistence

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Save/Load** | Resource Serialization | Save world state | Resources serialize well, bevy_reflect support |
| **Snapshots** | Type-erased World Snapshot | Complete saves | Handles dynamic types, rollback support |

---

## Technical Patterns

### Terrain Generation

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Generation** | Trait-based Noise Pipeline (`NoiseFunction`) | Composable procedural generation | noiz pattern, layering support, testable |
| **Biomes** | Strategy Pattern | Switch terrain logic | Runtime-selectable, clean separation |
| **Lookup** | Delegate Functions | Query voxel at position | Enables infinite worlds, lazy evaluation |

*See [FEATURES.md](./FEATURES.md) for terrain feature specifications.*

### Meshing System

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Parallelism** | Task-based Meshing | Background mesh generation | Main thread responsiveness |
| **Algorithm** | Greedy Meshing | Triangle optimization | Reduced draw calls, better GPU performance |
| **Caching** | Mesh Cache with Hash | Skip unchanged chunks | Performance optimization |

*See [FEATURES.md](./FEATURES.md) for meshing feature specifications.*

### Physics Layer

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Engine** | Avian3d ECS Integration | Physics simulation | Native Bevy, lighter than Rapier |
| **Collision** | Sensor-based Voxel Colliders | Efficient interaction | Avoids mesh collision, per-voxel precision |
| **Character** | Kinematic Character Controller | Player movement | Snappy controls, reference implementations |

*See [FEATURES.md](./FEATURES.md) for physics feature specifications.*

### Input System

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Abstraction** | Action-agnostic Input Map | Decouple input from actions | Remappable controls, multi-player |
| **Actions** | Trait-based Actions (`Actionlike`) | Define gameplay actions | Type-safe, reflect support |

### Testing Strategy

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Unit Tests** | Trait Implementation Tests | Verify generation logic | Isolated from ECS, fast |
| **Integration** | TestApp Harness | Full pipeline validation | Bevy test harness |
| **Property Tests** | Proptest for Generation | Edge case coverage | Random generation |

### Game States

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **State Machine** | `bevy_state::States` | Finite state transitions | Menu → Loading → Playing lifecycle |
| **Transitions** | `OnEnter<S>`, `OnExit<S>` | Run code on state changes | Cleanup, initialization per state |
| **Conditions** | `in_state<S>()` | System run conditions | Only run systems in specific states |
| **Computed States** | `ComputedStates` | Derived state values | Simplify complex state logic |

### Asset Management

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **Loading** | `AssetServer` | Async asset loading | Non-blocking |
| **Handles** | `Handle<T>` | Asset references | Strong typing, lifetime management |
| **Containers** | `Assets<T>` | Asset storage registry | Asset deduplication, hot reload |
| **Events** | `AssetEvent` | Track asset changes | React to load/change/unload |

### UI, Rendering, Audio, Camera

| Category | Pattern | Purpose | Reasons |
|----------|---------|---------|---------|
| **UI** | `bevy_ui::Node` + `Style` | Layout containers | Flexbox-like UI |
| **UI** | `Interaction` | Hover/click detection | UI feedback, buttons |
| **Rendering** | `Material` trait | Shader abstraction | Custom rendering |
| **Rendering** | PBR `StandardMaterial` | Realistic lighting | Physically based shading |
| **Audio** | `AudioPlayer<T>` + `PlaybackSettings` | Trigger audio | Entity-based playback |
| **Audio** | `SpatialAudioSink` | 3D positioning | Positional audio |
| **Camera** | `PerspectiveProjection` | 3D perspective | Standard 3D view |
| **Camera** | `OrthographicProjection` | 2D/isometric | UI, editor, isometric |

---

## System Layer Organization

| Layer | Components | Responsibility |
|-------|------------|----------------|
| **Plugin Layer** | PlayerPlugin, WorldPlugin, PhysicsPlugin | Feature composition, system registration |
| **Engine Layer** | ECS Core, InputManager, Scheduler, RenderLoop | Bevy framework primitives |
| **Subsystem Layer** | Meshing, TerrainGen, Physics, Serialization | Game-specific systems |

**Dependencies:**
- Meshing depends on TerrainGen (needs voxel data to mesh)
- Physics depends on Meshing (needs collider shapes)
- Serialization depends on all subsystems

---

## Top 5 Priorities

1. **Plugin-based Modularity** - Everything is a plugin
2. **Trait-based World Config** - Maximum flexibility for generation
3. **Task-based Parallel Meshing** - Critical for performance
4. **Action-based Input** - Clean input/gameplay separation
5. **State Machine Architecture** - Clean game state transitions

---

## Design Principles

- **Trait-based Architecture**: Prefer traits over concrete types for extensibility
- **Separation of Concerns**: Each module handles one responsibility
- **ECS-first**: Leverage Bevy's ECS for game state management
- **Feature Flags**: Use conditional compilation for optional features
- **Structured Logging**: All logging via tracing for observability
- **Error Handling**: Result types for recoverable errors, panics for unrecoverable
- **Testing**: Unit tests for logic, integration tests for systems

---

## Anti-Patterns to Avoid

### Consolidated Anti-Patterns

| Category | Anti-Pattern | Severity | Description | Mitigation |
|----------|--------------|:--------:|-------------|------------|
| **Plugin** | Generic Explosion | Critical | Double generics causing confusing state | Use composition over complex generics |
| **ECS** | `Arc<RwLock<>>` Contention | Critical | Causes deadlocks with parallel scheduler | Prefer Bevy's `Resource` with `Deref` |
| **Scheduling** | Excessive `.chain()` | Critical | Systems fail entirely if one panics | Use explicit system sets with `in_set()` |
| **ECS** | Resource Cloning | High | Cloning `Arc<Resource>` every frame | Use `Res` or `ResMut` directly |
| **Physics** | Direct Transform | High | Teleporting dynamic bodies breaks simulation | Use `ExternalForce`, `Velocity` |
| **Assets** | Load in `Update` | High | Memory leak, performance issues | Load once, reuse handle |
| **States** | Manual Mutation | High | State corruption | Use `NextState<S>` resource |
| **Unsafe** | `unwrap_unchecked` | Medium | Can panic if assumptions are wrong | Document assumptions, use checked variants |
| **ECS** | Too Many Parameters | Medium | 10+ `Query`/`Res` parameters | Split into smaller systems |
| **UI** | Deep Nesting | Medium | Layout performance issues | Flatten hierarchy, use `ZIndex` |
| **Rendering** | Draw Call Explosion | Medium | GPU bottleneck >1000 calls | Batch meshes, use instancing |

### Reference-Specific Gotchas

| Library | Gotcha | Workaround |
|---------|--------|------------|
| **leafwing-input-manager** | Systems must run in `PreUpdate` with specific ordering | Add systems to `InputManagerSet` |
| **bevy_voxel_world** | Parenting chunks has performance cost | Set `attach_chunks_to_root = false` |
| **avian3d** | Don't modify `Transform` on dynamic bodies | Use `Position`, `Rotation` components |
| **noiz** | Trait hierarchy requires understanding 7+ traits | Use `Noise<T>` wrapper type alias |
| **bevy_state** | `OnEnter` runs before `PostStartup` | Don't query uninitialized resources |
| **bevy_audio** | AudioPlayer cannot be reused after sink drains | Respawn entity for replay |

### Red Flags Checklist

**ECS:**
- [ ] `Arc<RwLock<T>>` used instead of `Resource`
- [ ] Systems with more than 5 `Query`/`Res` parameters
- [ ] More than 10 components on a single entity
- [ ] `.chain()` with more than 3 systems

**Error Handling:**
- [ ] `unwrap()` or `expect()` on user input
- [ ] `panic!` in tests instead of `assert!`
- [ ] `println!` used instead of `info!`/`debug!` macros

**States:**
- [ ] Manual state mutation without `NextState<S>`
- [ ] Blocking operations in `OnEnter`/`OnExit`
- [ ] Too many simultaneous states (>10)

**Assets:**
- [ ] `AssetServer::load` in `Update` without guards
- [ ] Strong handles not dropped after use

**Performance:**
- [ ] Blocking I/O in `Update` systems
- [ ] Widget nesting depth > 10 levels
- [ ] More than 1000 draw calls per frame

**Security:**
- [ ] Sensitive data (passwords, tokens) in log statements
- [ ] TODO/FIXME comments in committed code

---

## Safe Patterns Reference

```rust
// GOOD: Direct resource access (no allocation)
fn good_system(res: Res<MyResource>) {
    let value = res.value;
}

// GOOD: Explicit system sets (no chain panic propagation)
fn good_scheduling(app: &mut App) {
    app.configure_set(Update, MySet.in_set(PhysicsSystems::StepSimulation));
}

// GOOD: Use velocity for physics movement
fn good_movement(mut velocity: Query<&mut LinearVelocity, With<RigidBody>>) {
    for mut vel in velocity.iter_mut() {
        vel.x += 1.0;
    }
}

// GOOD: State machine with NextState
#[derive(States, Default, Debug, Clone, PartialEq, Eq, Hash)]
enum GameState {
    #[default]
    Menu,
    Loading,
    Playing,
    Paused,
}

fn start_loading(mut next_state: ResMut<NextState<GameState>>) {
    next_state.set(GameState::Loading);
}

// GOOD: Async asset loading
fn load_game_assets(
    mut commands: Commands,
    asset_server: Res<AssetServer>,
    mut next_state: ResMut<NextState<GameState>>,
) {
    let handle: Handle<Image> = asset_server.load("texture.png");
    commands.insert_resource(LoadedTextures { texture: handle });
    next_state.set(GameState::Playing);
}

// GOOD: Structured logging with target
fn spawn_chunk_system(config: Res<WorldConfig>) {
    info!(target: "world", ?config, "WorldConfig loaded");
}

// GOOD: Instrumented system
#[tracing::instrument(level = "trace", skip(config))]
fn update_visible_chunks(config: Res<WorldConfig>) {
    trace!(spawning_distance = config.spawning_distance, "Updating visible chunks");
}
```

---

## RUST_LOG Usage

```bash
# Show only errors
RUST_LOG=error cargo run

# Debug our crate, warn dependencies
RUST_LOG=debug,cubed=trace,wgpu=error cargo run

# Filter specific module
RUST_LOG=cubed::world=debug cargo run

# Multiple modules
RUST_LOG=cubed::chunk=trace,cubed::meshing=info,cubed::physics=debug cargo run
```

The `RUST_LOG` environment variable overrides `LogPlugin` configuration.
