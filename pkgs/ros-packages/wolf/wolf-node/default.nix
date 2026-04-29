{
  lib,
  buildRosPackage,
  fetchFromGitLab,
  pythonPackages,
  rosPackages,
  wolf-core,
}:
let
  combinedPkgs = (rosPackages // pythonPackages);
in
buildRosPackage {
  pname = "wolf-ros2-node";
  version = "0.0.1";

  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_ros2";
    repo = "wolf_ros2_node";
    rev = "c47bafd0a1dc7271035ccd8cc1e01a686ef931d3";
    hash = "sha256-89RdhJEbx5wHMCr6BAQarHmJyt9/WuuaB/aWQeqOf7Q=";
  };

  buildType = "ament_cmake";

  propagatedBuildInputs = with combinedPkgs; [
    rclcpp
    apriltag-ros
    wolf-core
    rosidl-default-generators
    rosidl-default-runtime
    example-interfaces
    nav-msgs
    tf2-eigen
    tf2-geometry-msgs
    tf2-ros
    visualization-msgs
    sensor-msgs
    std-msgs
    geometry-msgs
    ament-index-cpp
    ament-cmake
  ];

  nativeBuildInputs = with combinedPkgs; [
    rclcpp

  ];

  meta = {
    #description = '''';
    # license = with lib.licenses; [ bsdOriginal ];
  };
}
