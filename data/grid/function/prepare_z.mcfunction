# Initialize Z starting position: aligned position minus (count - 1) spacings
scoreboard players operation @s Grid.total_z = @s Grid.z_count
scoreboard players remove @s Grid.total_z 1
scoreboard players operation @s Grid.total_z *= @s Grid.z_spacing

scoreboard players operation @s Grid.point_z = @s Grid.calc_z
scoreboard players operation @s Grid.point_z -= @s Grid.total_z

# Set Z loop limit to count * 2 - 1
scoreboard players operation @s Grid.total_z = @s Grid.z_count
scoreboard players operation @s Grid.total_z += @s Grid.z_count
scoreboard players remove @s Grid.total_z 1

scoreboard players set @s Grid.loop_z 0

# Begin Z loop
function grid:loop_z
