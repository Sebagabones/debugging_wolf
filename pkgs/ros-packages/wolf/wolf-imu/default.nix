{
  lib,
  buildRosPackage,
  fetchFromGitLab,
  pythonPackages,
  rosPackages,
  wolf-ros2-node,
  wolf-imu,
}:
let
  combinedPkgs = (rosPackages // pythonPackages);
in
buildRosPackage {
  pname = "wolf-ros2-imu";
  version = "0.0.1";

  src = fetchFromGitLab {
    domain = "gitlab.iri.upc.edu";
    owner = "mobile_robotics/wolf_projects/wolf_ros2";
    repo = "wolf_ros2_imu";
    rev = "644aa828d2e2e6ac132d60986a0b520ae35ad30e";
    hash = "sha256-vGJUyeJpHY9+dye4gpSOn6k85yO+fRvCafRNOpjO1FY=";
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
    wolf-imu
  ];

  nativeBuildInputs = with combinedPkgs; [
    rclcpp
  ];

  meta = {
    #description = '''';
    # license = with lib.licenses; [ bsdOriginal ];
  };
}
