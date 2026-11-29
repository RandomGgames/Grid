# Draw a marker at the current X/Z position
execute if score @s Grid.loop_z < @s Grid.total_z run function grid:point

# Advance to the next Z position
execute if score @s Grid.loop_z < @s Grid.total_z run scoreboard players operation @s Grid.point_z += @s Grid.z_spacing
execute if score @s Grid.loop_z < @s Grid.total_z run scoreboard players add @s Grid.loop_z 1

# Continue until all Z positions are generated
execute if score @s Grid.loop_z < @s Grid.total_z run function grid:loop_z
