# Store the grid intersection coordinates
execute store result storage grid:point x int 1 run scoreboard players get @s Grid.point_x
execute store result storage grid:point z int 1 run scoreboard players get @s Grid.point_z

# Calculate search starting height
execute store result score @s Grid.search_y run data get entity @s Pos.[1]
scoreboard players operation @s Grid.search_y += @s Grid.z_above_player_to_search_surface_below

# Calculate minimum search height
scoreboard players operation @s Grid.search_min_y = @s Grid.search_y
scoreboard players operation @s Grid.search_min_y -= @s Grid.z_above_player_to_search_surface_below
scoreboard players operation @s Grid.search_min_y -= @s Grid.z_below_player_to_search_surface

# Reset surface result
scoreboard players reset @s Grid.surface_y

# Store initial search height
execute store result storage grid:point y int 1 run scoreboard players get @s Grid.search_y

# Check starting position and begin searching only if unobstructed
function grid:check_search_start with storage grid:point
