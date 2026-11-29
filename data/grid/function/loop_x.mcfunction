# Generate all Z positions for this X position
execute if score @s Grid.loop_x < @s Grid.total_x run function grid:prepare_z

# Advance to the next X position
execute if score @s Grid.loop_x < @s Grid.total_x run scoreboard players operation @s Grid.point_x += @s Grid.x_spacing
execute if score @s Grid.loop_x < @s Grid.total_x run scoreboard players add @s Grid.loop_x 1

# Continue until all X positions are generated
execute if score @s Grid.loop_x < @s Grid.total_x run function grid:loop_x
