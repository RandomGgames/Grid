# Initialize X starting position: aligned position minus (count - 1) spacings
scoreboard players operation @s Grid.total_x = @s Grid.x_count
scoreboard players remove @s Grid.total_x 1
scoreboard players operation @s Grid.total_x *= @s Grid.x_spacing

scoreboard players operation @s Grid.point_x = @s Grid.calc_x
scoreboard players operation @s Grid.point_x -= @s Grid.total_x

# Set X loop limit to count * 2 - 1
scoreboard players operation @s Grid.total_x = @s Grid.x_count
scoreboard players operation @s Grid.total_x += @s Grid.x_count
scoreboard players remove @s Grid.total_x 1

scoreboard players set @s Grid.loop_x 0

# Begin X loop
function grid:loop_x
