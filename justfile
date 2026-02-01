# Cubed Game Development
# Justfile - Simpler alternative to Makefile
# Install just: nix-env -iA nixpkgs.just

set dotenv-load := false
set shell := ["bash", "-c"]

# Default recipe - show help
default:
    @just --list

# =============================================================================
# Development Shell
# =============================================================================

# Enter development shell (alias for nix develop)
dev:
    @echo "=== Entering Cubed Development Shell ==="
    nix develop
    echo "Type 'exit' to leave"

# =============================================================================
# Build
# =============================================================================

# Build using cargo (dev, fast iteration)
build:
    @echo "Building cubed (dev)..."
    cargo build
    @echo "✓ Build complete"

# Build using cargo (release, optimized)
build-release:
    @echo "Building cubed (release)..."
    cargo build --release
    @echo "✓ Build complete"

# Run cargo check
check:
    @echo "Running cargo check..."
    cargo check
    @echo "✓ Check complete"

# =============================================================================
# Run Demos
# =============================================================================

# Helper to run demo with logging (dev version - uses cargo run)
_run_demo demo mode="dev" diagnostics="false":
    #!/usr/bin/env bash
    set -e
    mkdir -p logs
    TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    LOG_FILE="logs/game_${TIMESTAMP}.log"
    echo ""
    echo "Starting cubed ({{mode}}) - {{demo}}"
    echo "Saving logs to: $LOG_FILE"
    echo "Debug overlay: ENABLED"
    echo "Diagnostics: {{diagnostics}}"
    echo ""
    DIAG_FLAGS=""
    if [ "{{diagnostics}}" = "true" ]; then
        DIAG_FLAGS="--diagnostics"
    fi
    if [ "{{mode}}" = "release" ]; then
        cargo run --release -- --demo={{demo}} --debug-rendering $DIAG_FLAGS 2>&1 | tee "$LOG_FILE"
    else
        cargo run -- --demo={{demo}} --debug-rendering $DIAG_FLAGS 2>&1 | tee "$LOG_FILE"
    fi

# Run (dev, default - uses cargo run)
run: build
    @just _run_demo single-block dev

# Run dev version (uses cargo binary directly)
run-dev: build
    @just _run_demo single-block dev

# Run release version (uses cargo binary directly)
run-release: build-release
    @just _run_demo single-block release

# Run single block demo (dev)
run-single-block: build
    @just _run_demo single-block dev

# Run shape demo (dev)
run-shape: build
    @echo "Running shape demo with AMD integrated GPU..."
    @export VK_ICD_FILENAMES="/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json" && export MESA_LOADER_DRIVER_OVERRIDE="radeonsi" && cargo run --package cubed -- --demo=shape --debug-rendering 2>&1 | tee logs/game_$(date +%Y%m%d_%H%M%S).log

# Run culling shape demo (dev)
run-culling-shape: build
    @echo "Running culling shape demo with debug overlay..."
    @export VK_ICD_FILENAMES="/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json" && export MESA_LOADER_DRIVER_OVERRIDE="radeonsi" && cargo run --package cubed -- --demo=culling-shape --debug-rendering 2>&1 | tee logs/game_$(date +%Y%m%d_%H%M%S).log

# Run chunk culling demo (dev)
run-chunk-culling: build
    @echo "Running chunk culling demo with debug overlay and chunk boundaries..."
    @export VK_ICD_FILENAMES="/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json" && export MESA_LOADER_DRIVER_OVERRIDE="radeonsi" && cargo run --package cubed -- --demo=chunk-culling --debug-rendering 2>&1 | tee logs/game_$(date +%Y%m%d_%H%M%S).log

# Run chunk cluster demo (dev)
run-chunk-cluster: build
    @echo "Running 8x8x8 chunk cluster demo with wireframes..."
    @export VK_ICD_FILENAMES="/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json" && export MESA_LOADER_DRIVER_OVERRIDE="radeonsi" && cargo run --package cubed -- --demo=chunk-cluster --debug-rendering 2>&1 | tee logs/game_$(date +%Y%m%d_%H%M%S).log

# Run continuous world demo (dev)
run-continuous-world: build
    @echo "Running continuous world demo with wireframes..."
    @export VK_ICD_FILENAMES="/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json" && export MESA_LOADER_DRIVER_OVERRIDE="radeonsi" && cargo run --package cubed -- --demo=continuous-world --debug-rendering 2>&1 | tee logs/game_$(date +%Y%m%d_%H%M%S).log

# =============================================================================
# Testing
# =============================================================================

# Run all tests
test: test-unit test-integration test-lib
    @echo "✓ All tests complete"

# Run all tests (explicit, excludes slow doc tests)
test-all: test-unit test-integration test-lib
    @echo "✓ All tests complete (doc tests excluded)"

# Run unit tests only
test-unit:
    @echo "Running unit tests..."
    @cargo test --lib -- unit
    @echo "✓ Unit tests complete"

# Run integration tests only
test-integration:
    @echo "Running integration tests..."
    @cargo test --test demos_integration_tests
    @cargo test --test mesh_integration_tests
    @cargo test --test multi_chunk_tests
    @cargo test --test culling_integration_tests
    @echo "Integration tests complete"

# Run test library tests
test-lib:
    @echo "Running test library tests..."
    @cargo test --lib
    @echo "✓ Test library tests complete"

# Run doc tests
test-doc:
    @echo "Skipping doc tests (not used in this project)"
    @echo "✓ Doc tests skipped"

# =============================================================================
# Code Quality
# =============================================================================

# Format code with rustfmt
fmt:
    @echo "Formatting code..."
    @cargo fmt
    @echo "✓ Code formatted"

# Run clippy lints
clippy:
    @echo "Running clippy..."
    @cargo clippy -- -D warnings
    @echo "✓ Clippy complete"

# =============================================================================
# Maintenance
# =============================================================================

# Clear chunk save data
clean-data:
    @echo "Clearing chunk save data..."
    @rm -rf world/chunks/*.dat
    @echo "✓ Chunk data cleared"

# Clear build artifacts (WARNING: removes incremental cache)
clean:
    @echo "Cleaning build artifacts..."
    @cargo clean
    @echo "✓ Build artifacts cleaned"

# Clear only incremental cache (faster rebuilds if corrupted)
clean-incremental:
    @echo "Clearing incremental cache..."
    @rm -rf target/debug/incremental target/debug/.fingerprint 2>/dev/null || true
    @echo "✓ Incremental cache cleared"

# Clear sccache and incremental cache (complete reset)
clean-all: clean-incremental sccache-clear
    @echo "✓ Complete cache clear complete"

# View recent game logs
logs-latest:
    @ls -t logs/game_*.log 2>/dev/null | head -5 | while read log; do echo "=== $$log ==="; head -50 "$$log"; done

# Tail the latest log file
logs-tail:
    @ls -t logs/game_*.log 2>/dev/null | head -1 | xargs tail -100

# Clean logs older than 7 days
logs-clean:
    @echo "Cleaning logs older than 7 days..."
    @find logs -name "game_*.log" -mtime +7 -exec rm {} \;
    @echo "✓ Old logs cleaned"

# =============================================================================
# Build Optimization (sccache)
# =============================================================================

# View sccache statistics
sccache-stats:
    @echo "=== sccache Statistics ==="
    @sccache --show-stats
    @echo ""

# Reset sccache statistics
sccache-reset-stats:
    @echo "Resetting sccache statistics..."
    @sccache --zero-stats
    @echo "✓ Statistics reset"

# Clear sccache cache
sccache-clear:
    @echo "Clearing sccache cache..."
    @sccache -c
    @echo "✓ Cache cleared"

# =============================================================================
# Validation (Nix)
# =============================================================================

# Format Nix files
nix-fmt:
    @echo "Formatting Nix files..."
    nix fmt
    @echo "✓ Nix files formatted"

# Lint Nix files
nix-lint:
    @echo "Linting Nix files..."
    nix develop --command statix check || true
    @echo "✓ Linting complete"

# Check flake validity
flake-check:
    @echo "Checking flake..."
    nix flake check --no-build
    @echo "✓ Flake check complete"

# Full validation
validate: flake-check nix-lint
    @echo "✓ Validation complete"

# =============================================================================
# Help
# =============================================================================

help:
    @echo "=== Cubed Game Development ==="
    @echo ""
    @echo "Development Shell:"
    @echo "  just dev              - Enter development shell"
    @echo ""
    @echo "Build:"
    @echo "  just build            - Build via cargo (dev, fast)"
    @echo "  just build-release    - Build via cargo (release, optimized)"
    @echo "  just check            - Run cargo check"
    @echo ""
    @echo "Run Demos (fast dev workflow):"
    @echo "  just run              - Build (cargo) and run (dev)"
    @echo "  just run-release      - Build (release) and run"
    @echo "  just run-single-block - Single block demo (dev)"
    @echo "  just run-shape        - Shape demo (dev)"
    @echo "  just run-culling-shape - Culling shape demo (dev)"
    @echo "  just run-chunk-culling - Chunk culling demo (dev)"
    @echo "  just run-chunk-cluster - 8x8x8 chunk cluster demo (dev)"
    @echo "  just run-continuous-world - Continuous world grid demo (dev)"
    @echo ""
    @echo "Debug overlay: Enabled by default (use --debug-rendering flag)"
    @echo ""
    @echo "Testing:"
    @echo "  just test             - Run all tests"
    @echo "  just test-unit        - Unit tests only"
    @echo "  just test-integration - Integration tests only"
    @echo "  just test-lib         - Test library tests"
    @echo ""
    @echo "Code Quality:"
    @echo "  just fmt              - Format code"
    @echo "  just clippy           - Run clippy"
    @echo "  just nix-fmt          - Format Nix files"
    @echo "  just nix-lint         - Lint Nix files"
    @echo ""
    @echo "Build Optimization:"
    @echo "  just sccache-stats    - View sccache statistics"
    @echo "  just sccache-reset    - Reset sccache statistics"
    @echo "  just sccache-clear    - Clear sccache cache"
    @echo ""
    @echo "Maintenance:"
    @echo "  just clean-data       - Clear chunk save data"
    @echo "  just clean            - Clean build artifacts"
    @echo "  just logs-tail        - View logs"
    @echo "  just logs-clean       - Clean old logs"
    @echo ""
    @echo "Validation:"
    @echo "  just validate         - Full validation (flake + nix)"
    @echo ""
    @echo "NOTE: Never use 'cargo clean' - compilation takes a long time"
