#!/usr/bin/env python3

import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.actions import DeclareLaunchArgument, ExecuteProcess
from launch.actions import RegisterEventHandler, EmitEvent
from launch.event_handlers import OnProcessExit
from launch.events import Shutdown
from launch.conditions import IfCondition
from launch.substitutions import (
    LaunchConfiguration,
    PathJoinSubstitution,
    TextSubstitution,
)
from launch_ros.actions import Node


def generate_launch_description():
    # Launch arguments
    rviz_arg = DeclareLaunchArgument(
        "rviz", default_value="true", description="Enable RViz visualization"
    )

    speed_arg = DeclareLaunchArgument(
        "speed", default_value="1", description="Playback speed for rosbag"
    )

    yaml_arg = DeclareLaunchArgument(
        "yaml",
        default_value="demo_laser2d.yaml",
        description="YAML configuration file name (with the extension)",
    )

    bag_arg = DeclareLaunchArgument(
        "bag",
        default_value="advanced",
        description="Bag file name (basic, advanced, turtlebot)",
    )

    # Get package share directory
    wolf_demo_pkg_share = get_package_share_directory("wolf_ros2_demo_laser2d")

    # WOLF node - CORRECTED PARAMETER
    wolf_node = Node(
        package="wolf_ros2_node",
        executable="wolf_ros2_node",
        name="wolf_ros2_node",
        output="screen",
        parameters=[
            {
                "yaml_file_path": PathJoinSubstitution(
                    [wolf_demo_pkg_share, "yaml", LaunchConfiguration("yaml")]
                ),
                "use_sim_time": True,
            }
        ],
    )

    # RViz visualization
    rviz_node = Node(
        package="rviz2",
        executable="rviz2",
        name="rviz",
        arguments=[
            "-d",
            PathJoinSubstitution([wolf_demo_pkg_share, "rviz", "demo_laser2d.rviz"]),
        ],
        condition=IfCondition(LaunchConfiguration("rviz")),
    )

    # Rosbag play
    bag_play = ExecuteProcess(
        cmd=[
            "ros2",
            "bag",
            "play",
            "--clock",
            "-r",
            LaunchConfiguration("speed"),
            PathJoinSubstitution(
                [wolf_demo_pkg_share, "bag", LaunchConfiguration("bag")]
            ),
        ],
        output="screen",
    )

    # Event handler to shutdown when rosbag play completes
    shutdown_on_bag_complete = RegisterEventHandler(
        event_handler=OnProcessExit(
            target_action=bag_play, on_exit=[EmitEvent(event=Shutdown())]
        )
    )

    return LaunchDescription(
        [
            rviz_arg,
            speed_arg,
            yaml_arg,
            bag_arg,
            wolf_node,
            rviz_node,
            bag_play,
            shutdown_on_bag_complete,
        ]
    )
