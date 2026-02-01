# Cubed Workspace

A voxel game project built with Bevy 0.17, following modular monolith architecture.

## Project Structure

```
cubed-workspace/
├── src/                     # Source code
│   └── ...                  # Modular monolith structure
├── docs/                    # Documentation
│   ├── ARCHITECTURE.md      # Technical architecture patterns
│   └── feat/                # Feature specifications
│       ├── README.md        # Feature documentation index
│       ├── core/            # Core game systems
│       ├── player/          # Player systems
│       ├── world/           # World generation
│       ├── physics/         # Physics systems
│       ├── rendering/       # Rendering systems
│       ├── persistence/     # Save/load & config
│       ├── gameplay/        # Game rules & modding
│       └── performance.md   # Performance targets
├── .ref/                    # Reference implementations
├── Cargo.toml               # Workspace manifest
└── README.md                # This file
```

## Documentation

### Architecture Documentation

See [ARCHITECTURE.md](./docs/ARCHITECTURE.md) for:
- Core engine patterns (Bevy ECS, plugins, resources)
- Technical patterns (terrain, meshing, physics, input)
- Anti-patterns and safe patterns
- Design principles

### Feature Documentation

See [docs/feat/](./docs/feat/) for feature specifications:

| Category | Files | Description |
|----------|-------|-------------|
| **Core** | voxel-world.md, blocks.md | Voxel world, block system |
| **Player** | movement.md, camera.md, interaction.md, stats.md | Player mechanics |
| **World** | terrain.md, biomes.md, ores.md, structures.md | World generation |
| **Physics** | collision.md, gravity.md, fluids.md, redstone.md | Physics systems |
| **Rendering** | materials.md, lighting.md, optimization.md | Rendering features |
| **Persistence** | save-load.md, config.md | Save/load, settings |
| **Gameplay** | rules.md, modding.md | Game rules, modding |
| **Performance** | performance.md | Performance targets |

## Key Dependencies

| Dependency | Version | Purpose |
|------------|---------|---------|
| **Bevy** | 0.17 | Game engine |
| **leafwing-input-manager** | 0.19 | Input handling |
| **avian3d** | 0.4 | Physics simulation |
| **noiz** | 0.3 | Procedural generation |

## Quick Start

```bash
# Build the project
cargo build

# Run in development mode
cargo run

# Run tests
cargo test
```

## Architecture Principles

- **Modular Monolith**: Organized as plugins and Rust modules
- **Trait-based**: Prefer traits over concrete types
- **ECS-first**: Leverage Bevy's ECS for state management
- **Feature-gated**: Use conditional compilation for testing
- **Structured Logging**: All logging via `tracing` crate

## License

MIT
