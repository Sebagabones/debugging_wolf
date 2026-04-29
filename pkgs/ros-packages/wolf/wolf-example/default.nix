{
  lib,
  buildRosPackage,
  fetchFromGitLab,
  pythonPackages,
  rosPackages,
  wolf-ros2-node,
  wolf-ros2-laser,
  wolf-laser,
}:
let
  combinedPkgs = (rosPackages // pythonPackages);
in
buildRosPackage {
  pname = "wolf-ros2-example";
  version = "0.0.1";

  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_ros2/demos";
    repo = "wolf_ros2_demo_laser2d";
    rev = "7a979165f973452a584792103dbeace38c9238e0";
    hash = "sha256-zFgeTnuzpiJyf0GXc3Z+4l5vn9B/Jz6G3fKfdbuSaO4=";
  };

  buildType = "ament_cmake";

  propagatedBuildInputs = with combinedPkgs; [
    ament-cmake
    wolf-ros2-node
    wolf-ros2-laser
    wolf-laser
    rviz2
    ros2bag
  ];

  buildInputs = with combinedPkgs; [
    ament-cmake
    wolf-ros2-node
    wolf-ros2-laser
    wolf-laser
  ];

  nativeBuildInputs = with combinedPkgs; [
    rclcpp
    wolf-laser

  ];

  meta = {
    #description = '''';
    # license = with lib.licenses; [ bsdOriginal ];
  };
}
