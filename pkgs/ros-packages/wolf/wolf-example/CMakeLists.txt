cmake_minimum_required(VERSION 3.18)
project(wolf_ros2_demo_laser2d)

find_package(ament_cmake REQUIRED)

## DOWNLOAD bags
message(STATUS "Downloading ros2 bags...")
if (NOT EXISTS ${CMAKE_SOURCE_DIR}/bag/advanced)
  message(STATUS "Downloading advanced...")
  make_directory(${CMAKE_SOURCE_DIR}/bag/advanced)
  file(DOWNLOAD
    https://gitlab.iri.upc.edu/mobile_robotics/wolf_projects/wolf_ros2/demos/bags_and_datasets/-/raw/main/bags/laser2d/advanced/metadata.yaml
    ${CMAKE_SOURCE_DIR}/bag/advanced/metadata.yaml
    SHOW_PROGRESS)
  file(DOWNLOAD
    https://gitlab.iri.upc.edu/mobile_robotics/wolf_projects/wolf_ros2/demos/bags_and_datasets/-/raw/main/bags/laser2d/advanced/advanced.db3
    ${CMAKE_SOURCE_DIR}/bag/advanced/advanced.db3
    SHOW_PROGRESS)
endif()
if (NOT EXISTS ${CMAKE_SOURCE_DIR}/bag/basic)
  message(STATUS "Downloading basic...")
  make_directory(${CMAKE_SOURCE_DIR}/bag/basic)
  file(DOWNLOAD
    https://gitlab.iri.upc.edu/mobile_robotics/wolf_projects/wolf_ros2/demos/bags_and_datasets/-/raw/main/bags/laser2d/basic/metadata.yaml
    ${CMAKE_SOURCE_DIR}/bag/basic/metadata.yaml
    SHOW_PROGRESS)
  file(DOWNLOAD
    https://gitlab.iri.upc.edu/mobile_robotics/wolf_projects/wolf_ros2/demos/bags_and_datasets/-/raw/main/bags/laser2d/basic/basic.db3
    ${CMAKE_SOURCE_DIR}/bag/basic/basic.db3
    SHOW_PROGRESS)
endif()
if (NOT EXISTS ${CMAKE_SOURCE_DIR}/bag/turtlebot)
  message(STATUS "Downloading turtlebot...")
  make_directory(${CMAKE_SOURCE_DIR}/bag/turtlebot)
  file(DOWNLOAD
    https://gitlab.iri.upc.edu/mobile_robotics/wolf_projects/wolf_ros2/demos/bags_and_datasets/-/raw/main/bags/laser2d/turtlebot/metadata.yaml
    ${CMAKE_SOURCE_DIR}/bag/turtlebot/metadata.yaml
    SHOW_PROGRESS)
  file(DOWNLOAD
    https://gitlab.iri.upc.edu/mobile_robotics/wolf_projects/wolf_ros2/demos/bags_and_datasets/-/raw/main/bags/laser2d/turtlebot/turtlebot.db3
    ${CMAKE_SOURCE_DIR}/bag/turtlebot/turtlebot.db3
    SHOW_PROGRESS)
endif()

install(DIRECTORY  
  bag 
  launch
  rviz
  yaml
  DESTINATION share/${PROJECT_NAME}
)

ament_package()
