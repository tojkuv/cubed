{
  description = "Cubed - A voxel-based game built with Bevy";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
      lib = nixpkgs.lib;

      runtimeDeps =
        system: with nixpkgs.legacyPackages.${system}; [
          wayland
          wayland-protocols
          libxkbcommon
          libva
          alsa-lib
          zlib
          vulkan-loader
          udev
        ];
    in
    {
      devShells = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}.mkShell {
          name = "cubed-development";
          enableSandbox = false;

          packages =
            with nixpkgs.legacyPackages.${system};
            [
              rustc
              cargo
              rustfmt
              clippy
              rust-analyzer
              sccache
              vulkan-headers
              vulkan-tools
              pkg-config
            ]
            ++ runtimeDeps system;

          env = {
            EGL_PLATFORM = "wayland";
            DISPLAY = ":0";
            WAYLAND_DISPLAY = "wayland-0";
            VK_LAYER_PATH = "/run/opengl-driver/share/vulkan/explicit_layer.d";
            LD_LIBRARY_PATH = "/run/opengl-driver/lib:/run/current-system/sw/lib";
            FORCE_HOST_RUST = "1";
            RUSTC_WRAPPER = "${nixpkgs.legacyPackages.${system}.sccache}/bin/sccache";
            PKG_CONFIG_PATH =
              with nixpkgs.legacyPackages.${system};
              "${wayland.dev}/lib/pkgconfig:${libxkbcommon.dev}/lib/pkgconfig:${alsa-lib.dev}/lib/pkgconfig:${udev.dev}/lib/pkgconfig";
          };

          shellHook = ''
            export NIX_DIRENV_CACHE=1
            export DIRENV_LOG_FORMAT=
          '';
        };
      });

      packages = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}.rustPlatform.buildRustPackage {
          pname = "cubed";
          version = "0.1.0";
          src = self;

          nativeBuildInputs = with nixpkgs.legacyPackages.${system}; [ pkg-config ];
          buildInputs = with nixpkgs.legacyPackages.${system}; [
            udev
            wayland
            wayland-protocols
            libxkbcommon
            libva
            alsa-lib
            zlib
            vulkan-loader
          ];

          cargoHash = "sha256-D7h9jBZx8h49Z9pUVRnjWC3ZD2gQpTeTPf7wCcAprns=";

          postFixup = ''
            wrapProgram $out/bin/cubed \
              --prefix LD_LIBRARY_PATH : ${
                lib.makeLibraryPath [
                  nixpkgs.legacyPackages.${system}.udev
                  nixpkgs.legacyPackages.${system}.wayland
                  nixpkgs.legacyPackages.${system}.libxkbcommon
                  nixpkgs.legacyPackages.${system}.vulkan-loader
                ]
              } \
              --set EGL_PLATFORM "wayland" \
              --set DISPLAY ":0" \
              --set WAYLAND_DISPLAY "wayland-0"
          '';

          meta = {
            description = "A voxel-based game built with Bevy";
            mainProgram = "cubed";
          };
        };

        dev = nixpkgs.legacyPackages.${system}.rustPlatform.buildRustPackage {
          pname = "cubed";
          version = "0.1.0";
          src = self;

          nativeBuildInputs = with nixpkgs.legacyPackages.${system}; [ pkg-config ];
          buildInputs = with nixpkgs.legacyPackages.${system}; [
            udev
            wayland
            wayland-protocols
            libxkbcommon
            libva
            alsa-lib
            zlib
            vulkan-loader
          ];

          cargoHash = "sha256-D7h9jBZx8h49Z9pUVRnjWC3ZD2gQpTeTPf7wCcAprns=";
          cargoBuildType = "debug";
          cargoBuildFlags = [ "-j16" ];

          postFixup = ''
            wrapProgram $out/bin/cubed \
              --prefix LD_LIBRARY_PATH : ${
                lib.makeLibraryPath [
                  nixpkgs.legacyPackages.${system}.udev
                  nixpkgs.legacyPackages.${system}.wayland
                  nixpkgs.legacyPackages.${system}.libxkbcommon
                  nixpkgs.legacyPackages.${system}.vulkan-loader
                ]
              } \
              --set EGL_PLATFORM "wayland" \
              --set DISPLAY ":0" \
              --set WAYLAND_DISPLAY "wayland-0"
          '';

          meta = {
            description = "A voxel-based game built with Bevy (dev build)";
            mainProgram = "cubed";
          };
        };

        release = nixpkgs.legacyPackages.${system}.rustPlatform.buildRustPackage {
          pname = "cubed";
          version = "0.1.0";
          src = self;

          nativeBuildInputs = with nixpkgs.legacyPackages.${system}; [ pkg-config ];
          buildInputs = with nixpkgs.legacyPackages.${system}; [
            udev
            wayland
            wayland-protocols
            libxkbcommon
            libva
            alsa-lib
            zlib
            vulkan-loader
          ];

          cargoHash = "sha256-D7h9jBZx8h49Z9pUVRnjWC3ZD2gQpTeTPf7wCcAprns=";
          cargoBuildType = "release";
          cargoBuildFlags = [ "-j16" ];

          postFixup = ''
            wrapProgram $out/bin/cubed \
              --prefix LD_LIBRARY_PATH : ${
                lib.makeLibraryPath [
                  nixpkgs.legacyPackages.${system}.udev
                  nixpkgs.legacyPackages.${system}.wayland
                  nixpkgs.legacyPackages.${system}.libxkbcommon
                  nixpkgs.legacyPackages.${system}.vulkan-loader
                ]
              } \
              --set EGL_PLATFORM "wayland" \
              --set DISPLAY ":0" \
              --set WAYLAND_DISPLAY "wayland-0"
          '';

          meta = {
            description = "A voxel-based game built with Bevy (release build)";
            mainProgram = "cubed";
          };
        };
      });

      apps = forAllSystems (system: {
        default = {
          type = "app";
          program = "${self.packages.${system}.dev}/bin/cubed";
        };

        dev = {
          type = "app";
          program = "${self.packages.${system}.dev}/bin/cubed";
        };

        release = {
          type = "app";
          program = "${self.packages.${system}.release}/bin/cubed";
        };
      });

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt-rfc-style);
    };
}
