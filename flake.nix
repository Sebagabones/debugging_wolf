{
  description = "AUTO4508 Project";

  inputs = {
    nix-ros-overlay.url = "github:lopsided98/nix-ros-overlay/master";
    nixpkgs.follows = "nix-ros-overlay/nixpkgs"; # WARN: IMPORTANT!!! Do /NOT/ remove
  };
  outputs =
    {
      nix-ros-overlay,
      nixpkgs,
      self,
    }:
    nix-ros-overlay.inputs.flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config.permittedInsecurePackages = [ "freeimage-3.18.0-unstable-2024-04-18" ];
          config.allowUnfree = true;
          overlays = [
            nix-ros-overlay.overlays.default
          ];
        };
        rosDistro = "jazzy";
        system = "x86_64-linux";
      in
      {
        packages = {
          custom = {
            ros-packages = {
              wolf = {
                wolf-ros2-node =
                  with pkgs.rosPackages.${rosDistro};
                  pkgs.rosPackages.${rosDistro}.callPackage ./pkgs/ros-packages/wolf/wolf-node {
                    inherit
                      lib
                      buildRosPackage
                      ;
                    rosPackages = pkgs.rosPackages.${rosDistro};
                    pythonPackages = pkgs.python3Packages;
                    wolf-core = self.packages.${system}.custom.other.wolf.wolf-core;
                  };

                wolf-ros2-laser =
                  with pkgs.rosPackages.${rosDistro};
                  pkgs.rosPackages.${rosDistro}.callPackage ./pkgs/ros-packages/wolf/wolf-laser {
                    inherit
                      lib
                      buildRosPackage
                      ;
                    rosPackages = pkgs.rosPackages.${rosDistro};
                    pythonPackages = pkgs.python3Packages;
                    wolf-ros2-node = self.packages.${system}.custom.ros-packages.wolf.wolf-ros2-node;
                    wolf-laser = self.packages.${system}.custom.other.wolf.wolf-plugins.laser;
                  };

                wolf-ros2-imu =
                  with pkgs.rosPackages.${rosDistro};
                  pkgs.rosPackages.${rosDistro}.callPackage ./pkgs/ros-packages/wolf/wolf-imu {
                    inherit
                      lib
                      buildRosPackage
                      ;
                    rosPackages = pkgs.rosPackages.${rosDistro};
                    pythonPackages = pkgs.python3Packages;
                    wolf-ros2-node = self.packages.${system}.custom.ros-packages.wolf.wolf-ros2-node;
                    wolf-imu = self.packages.${system}.custom.other.wolf.wolf-plugins.imu;
                  };

                wolf-ros2-vision =
                  with pkgs.rosPackages.${rosDistro};
                  pkgs.rosPackages.${rosDistro}.callPackage ./pkgs/ros-packages/wolf/wolf-vision {
                    inherit
                      lib
                      buildRosPackage
                      ;
                    rosPackages = pkgs.rosPackages.${rosDistro};
                    pythonPackages = pkgs.python3Packages;
                    wolf-ros2-node = self.packages.${system}.custom.ros-packages.wolf.wolf-ros2-node;
                    wolf-vision = self.packages.${system}.custom.other.wolf.wolf-plugins.vision;
                  };

                wolf-ros2-example =
                  with pkgs.rosPackages.${rosDistro};
                  pkgs.rosPackages.${rosDistro}.callPackage ./pkgs/ros-packages/wolf/wolf-example {
                    inherit
                      lib
                      buildRosPackage
                      ;
                    rosPackages = pkgs.rosPackages.${rosDistro};
                    pythonPackages = pkgs.python3Packages;
                    wolf-ros2-node = self.packages.${system}.custom.ros-packages.wolf.wolf-ros2-node;
                    wolf-ros2-laser = self.packages.${system}.custom.ros-packages.wolf.wolf-ros2-laser;
                    wolf-laser = self.packages.${system}.custom.other.wolf.wolf-plugins.laser;
                  };
              };
            };

            other = {
              ceres-solver = pkgs.callPackage ./pkgs/other/ceres-solver { };
              yaml-schema-cpp = pkgs.callPackage ./pkgs/other/yaml-schema-cpp { };
              wolf = {
                wolf-core = pkgs.callPackage ./pkgs/other/wolf-core {
                  ceres-solver = self.packages.${system}.custom.other.ceres-solver;
                  yaml-schema-cpp = self.packages.${system}.custom.other.yaml-schema-cpp;
                };
                wolf-plugins = {
                  laser = pkgs.callPackage ./pkgs/other/wolf-plugins/laser {
                    wolf-core = self.packages.${system}.custom.other.wolf.wolf-core;
                  };
                  imu = pkgs.callPackage ./pkgs/other/wolf-plugins/imu {
                    wolf-core = self.packages.${system}.custom.other.wolf.wolf-core;
                  };
                  vision = pkgs.callPackage ./pkgs/other/wolf-plugins/vision {
                    wolf-core = self.packages.${system}.custom.other.wolf.wolf-core;
                    opencv4 = pkgs.opencv4;
                  };
                };
              };

            };
          };
          default = self.packages.${system}.ros-packages.wolf.wolf-ros2-example;
        };

        devShells.default = pkgs.mkShell {
          name = "AUTO4508 Project";
          nativeBuildInputs = [
            (
              with pkgs.rosPackages.${rosDistro};
              buildEnv {
                paths = [
                  (python3.withPackages (
                    ps: with ps; [
                      rclpy
                      sensor-msgs
                      geometry-msgs
                      matplotlib
                      numpy
                      rich
                    ]
                  ))
                  self.packages.${system}.custom.ros-packages.wolf.wolf-ros2-example
                ];
              }
            )
          ];
          shellHook = ''
            export QT_PLUGIN_PATH=${pkgs.qt5.qtbase.bin}/lib/qt-5.17/plugins
            export LD_LIBRARY_PATH=${pkgs.qt5.qtbase.out}/lib:${
              pkgs.lib.makeLibraryPath [
                pkgs.xorg.libX11
                pkgs.xorg.libXext
                pkgs.libGL
              ]
            }:$LD_LIBRARY_PATH
            export GZ_SIM_RESOURCE_PATH="GZ_SIM_RESOURCE_PATH:$(git rev-parse --show-toplevel)/src/part_1/src/"
            if [[ ! $DIRENV_IN_ENVRC ]]; then
                eval "$(${pkgs.python3Packages.argcomplete}/bin/register-python-argcomplete ros2)"
                eval "$(${pkgs.python3Packages.argcomplete}/bin/register-python-argcomplete colcon)"
            fi
          '';
          # The QT5 parts fix Gazebo so that it works without gnome??
          # The X11 parts are for taichi so that it can find libX11.so.6
          # The GZ_SIM_RESOURCE_PATH part is to fix an issue where on non-nixos systems,
          # gz would fail to find the model meshes, this fixed this. No clue why it only
          # failed on non-nixos systems, but ¯\_(ツ)_/¯

          # NOTE: These two enviroment variables are set for gazebo, as it hates wayland
          QT_QPA_PLATFORM = "xcb";
          WAYLAND_DISPLAY = "";
        };
      }
    );
  nixConfig = {
    extra-substituters = [
      "https://ros.cachix.org"
      "http://cache.mahoosively.gay"
    ];
    extra-trusted-public-keys = [
      "ros.cachix.org-1:dSyZxI8geDCJrwgvCOHDoAfOm5sV1wCPjBkKL+38Rvo="
      "cache.mahoosively.gay:VEmKWBBlwZmKaPeVvsfjZAdKPJkDh9Zqi2fdWl1gZQg="
    ];
  };
}
