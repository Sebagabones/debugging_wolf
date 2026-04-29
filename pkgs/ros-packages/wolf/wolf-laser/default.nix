{
  lib,
  buildRosPackage,
  fetchFromGitLab,
  pythonPackages,
  rosPackages,
  wolf-ros2-node,
  wolf-laser,
}:
let
  combinedPkgs = (rosPackages // pythonPackages);
in
buildRosPackage {
  pname = "wolf-ros2-laser";
  version = "0.0.1";

  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_ros2";
    repo = "wolf_ros2_laser";
    rev = "add8c7c25fd5b6c8c0f147a09eba761a15a30ce8";
    hash = "sha256-j1O8p7mUEUvRsJy7SWOtaQEN+a8EB5GVHDCIJDs+XqM=";
  };

  buildType = "ament_cmake";

  propagatedBuildInputs = with combinedPkgs; [
    rclcpp
    pcl-ros
    nav-msgs
    sensor-msgs
    std-msgs
    visualization-msgs
    ament-cmake
    wolf-ros2-node
    wolf-laser
  ];
  buildInputs = with combinedPkgs; [
    rclcpp
    pcl-ros
    nav-msgs
    sensor-msgs
    std-msgs
    visualization-msgs
    ament-cmake
    wolf-ros2-node
    wolf-laser
  ];

  nativeBuildInputs = with combinedPkgs; [
    rclcpp
  ];

  meta = {
    #description = '''';
    # license = with lib.licenses; [ bsdOriginal ];
  };
}
