#!/usr/bin/env bash
set -e

echo "=============================================="
echo " ROS1 → ROS2 BRIDGE (Noetic → Foxy)"
echo "=============================================="
echo ""

echo "[1/3] Build container"
docker compose build

echo ""
echo "[2/3] Start container"
docker compose up -d

echo ""
echo "[3/3] Container status"
docker compose ps

echo ""
echo "=============================================="
echo " NÄCHSTE SCHRITTE"
echo "=============================================="
echo ""

echo "Terminal 1 – ROS1 master:"
echo "----------------------------------------------"
echo "docker exec -it ros1_ros2_bridge bash"
echo "source /opt/ros/noetic/setup.bash"
echo "roscore"
echo ""

echo "Terminal 2 – ros1_bridge:"
echo "----------------------------------------------"
echo "docker exec -it ros1_ros2_bridge bash"
echo "source /opt/ros/noetic/setup.bash"
echo "source /opt/ros/foxy/setup.bash"
echo "ros2 run ros1_bridge dynamic_bridge"
echo ""

echo "Terminal 3 – ROS1 bag playback:"
echo "----------------------------------------------"
echo "docker exec -it ros1_ros2_bridge bash"
echo "source /opt/ros/noetic/setup.bash"
echo "rosbag play /bags/lio-sam-park_dataset.bag --pause"
echo ""

echo "Terminal 4 – ROS2 bag record (MCAP):"
echo "----------------------------------------------"
echo "docker exec -it ros1_ros2_bridge bash"
echo "source /opt/ros/foxy/setup.bash"
echo "ros2 bag record -a -x "/rosout" -o /bags/output_ros2_bag"
echo ""

echo "Terminal 5 – Check the recorded ROS2 bag:"
echo "----------------------------------------------"
echo "docker exec -it ros1_ros2_bridge bash"
echo "source /opt/ros/foxy/setup.bash"
echo "ros2 bag info /bags/output_ros2_rev01"
echo ""
