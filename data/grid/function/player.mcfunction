scoreboard players set *2 Grid 2

# Get player coordinates in half-block units
execute store result score @s Grid.calc_x run data get entity @s Pos.[0] 2
execute store result score @s Grid.calc_z run data get entity @s Pos.[2] 2
scoreboard players remove @s Grid.calc_z 1

# X grid calculation
scoreboard players remove @s Grid.calc_x 1

scoreboard players operation @s Grid.spacing2 = @s Grid.x_spacing
scoreboard players operation @s Grid.spacing2 *= *2 Grid

scoreboard players operation @s Grid.point_x = @s Grid.x_offset
scoreboard players operation @s Grid.point_x *= *2 Grid

scoreboard players operation @s Grid.calc_x -= @s Grid.point_x

# Shift by half the grid spacing to find the nearest point
scoreboard players operation @s Grid.calc_x += @s Grid.x_spacing

scoreboard players operation @s Grid.rem = @s Grid.calc_x
scoreboard players operation @s Grid.rem %= @s Grid.spacing2
scoreboard players operation @s Grid.calc_x /= @s Grid.spacing2

# Correct negative X coordinates (floor instead of truncate)
execute if score @s Grid.rem matches ..-1 run scoreboard players remove @s Grid.calc_x 1

# Convert back to world coordinates
scoreboard players operation @s Grid.calc_x *= @s Grid.x_spacing
scoreboard players operation @s Grid.calc_x += @s Grid.x_offset

# Z grid calculation
scoreboard players operation @s Grid.spacing2 = @s Grid.z_spacing
scoreboard players operation @s Grid.spacing2 *= *2 Grid

scoreboard players operation @s Grid.point_z = @s Grid.z_offset
scoreboard players operation @s Grid.point_z *= *2 Grid

scoreboard players operation @s Grid.calc_z -= @s Grid.point_z

# Shift by half the grid spacing to find the nearest point
scoreboard players operation @s Grid.calc_z += @s Grid.z_spacing

scoreboard players operation @s Grid.rem = @s Grid.calc_z
scoreboard players operation @s Grid.rem %= @s Grid.spacing2
scoreboard players operation @s Grid.calc_z /= @s Grid.spacing2

# Correct negative Z coordinates (floor instead of truncate)
execute if score @s Grid.rem matches ..-1 run scoreboard players remove @s Grid.calc_z 1

# Convert back to world coordinates
scoreboard players operation @s Grid.calc_z *= @s Grid.z_spacing
scoreboard players operation @s Grid.calc_z += @s Grid.z_offset

# Generate the grid
function grid:generate
