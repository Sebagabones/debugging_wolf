{
  lib,
  buildRosPackage,
  fetchFromGitLab,
  pythonPackages,
  rosPackages,
  wolf-ros2-node,
  wolf-vision,
}:
let
  combinedPkgs = (rosPackages // pythonPackages);
in
buildRosPackage {
  pname = "wolf-ros2-vision";
  version = "0.0.1";

  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_ros2";
    repo = "wolf_ros2_vision";
    rev = "2a2265cc5899b9bede1f2a6f08533c01ce6516a3";
    hash = "sha256-SAzwsgoHk3f7y2xZPncgbctXyoRlkLSo1pmxNffHw+o=";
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
    wolf-vision
    cv-bridge
    image-transport
  ];

  nativeBuildInputs = with combinedPkgs; [
    rclcpp
  ];

  meta = {
    #description = '''';
    # license = with lib.licenses; [ bsdOriginal ];
  };
}
