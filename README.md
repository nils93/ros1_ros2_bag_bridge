# ros1_ros2_bag_bridge
Input:
```bash
source /opt/ros/noetic/setup.bash
rosbag info /bags/lio-sam-park_dataset.bag
```
```bash
path:        /bags/lio-sam-park_dataset.bag
version:     2.0
duration:    9:20s (560s)
start:       Jul 06 2020 00:44:36.22 (1593996276.22)
end:         Jul 06 2020 00:53:56.78 (1593996836.78)
size:        3.2 GB
messages:    576735
compression: none [3001/3001 chunks]
types:       bond/Status                     [eacc84bf5d65b6777d4c50f463dfb9c8]
             diagnostic_msgs/DiagnosticArray [60810da900de1dd6ddd437c3503511da]
             geometry_msgs/TwistStamped      [98d34b0043a2093cf9d9345ab6eef12e]
             rosgraph_msgs/Log               [acffd30cd6b6de30f120938c17c593fb]
             sensor_msgs/Imu                 [6a62c6daae103f4ff57a132d6f95cec2]
             sensor_msgs/NavSatFix           [2d3a8cd499b9b4a0249fb98fd05cfa48]
             sensor_msgs/PointCloud2         [1158d486dd51d683ce2f1be655c3c181]
             sensor_msgs/TimeReference       [fded64a0265108ba86c3d38fb11c0c16]
             velodyne_msgs/VelodyneScan      [50804fc9533a0e579e6322c04ae70566]
topics:      /diagnostics                       1090 msgs    : diagnostic_msgs/DiagnosticArray
             /gps/fix                           2757 msgs    : sensor_msgs/NavSatFix          
             /gps/time_reference                2757 msgs    : sensor_msgs/TimeReference      
             /gps/vel                           5514 msgs    : geometry_msgs/TwistStamped     
             /imu_correct                     275705 msgs    : sensor_msgs/Imu                
             /imu_raw                         275707 msgs    : sensor_msgs/Imu                
             /points_raw                        5467 msgs    : sensor_msgs/PointCloud2        
             /rosout                              27 msgs    : rosgraph_msgs/Log               (3 connections)
             /rosout_agg                          36 msgs    : rosgraph_msgs/Log               (2 connections)
             /velodyne_nodelet_manager/bond     2208 msgs    : bond/Status                    
             /velodyne_packets                  5467 msgs    : velodyne_msgs/VelodyneScan
```