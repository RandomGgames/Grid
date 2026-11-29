# Grid spacing
execute as @a unless score @s Grid.x_spacing matches -2147483648.. run scoreboard players set @s Grid.x_spacing 10
execute as @a unless score @s Grid.y_spacing matches -2147483648.. run scoreboard players set @s Grid.y_spacing 10

# Grid offsets
execute as @a unless score @s Grid.x_offset matches -2147483648.. run scoreboard players set @s Grid.x_offset 0
execute as @a unless score @s Grid.y_offset matches -2147483648.. run scoreboard players set @s Grid.y_offset 0

# Grid dimensions
execute as @a unless score @s Grid.x_count matches -2147483648.. run scoreboard players set @s Grid.x_count 3
execute as @a unless score @s Grid.y_count matches -2147483648.. run scoreboard players set @s Grid.y_count 3

# Surface detection
execute as @a unless score @s Grid.z_above_player_to_search_surface_below matches -2147483648.. run scoreboard players set @s Grid.z_above_player_to_search_surface_below 4

scoreboard players enable @a Grid
scoreboard players enable @a Grid.x_spacing
scoreboard players enable @a Grid.y_spacing
