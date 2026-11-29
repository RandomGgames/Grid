# Reset configuration
scoreboard players enable @a Grid.reset_settings
execute as @a if score @s Grid.reset_settings matches 1.. run function grid:reset_settings

# Main
scoreboard players enable @a Grid
execute as @a if score @s Grid matches 2.. run scoreboard players set @s Grid 0
execute as @a if score @s Grid matches ..-1 run scoreboard players set @s Grid 0

# Grid spacing
execute as @a unless score @s Grid.x_spacing matches -2147483648.. run scoreboard players set @s Grid.x_spacing 10
scoreboard players enable @a Grid.x_spacing
execute as @a unless score @s Grid.z_spacing matches -2147483648.. run scoreboard players set @s Grid.z_spacing 10
scoreboard players enable @a Grid.z_spacing
execute as @a[scores={Grid.x_spacing=..0}] run scoreboard players set @s Grid.x_spacing 1
execute as @a[scores={Grid.z_spacing=..0}] run scoreboard players set @s Grid.z_spacing 1

# Grid offsets
execute as @a unless score @s Grid.x_offset matches -2147483648.. run scoreboard players set @s Grid.x_offset 0
scoreboard players enable @a Grid.x_offset
execute as @a unless score @s Grid.z_offset matches -2147483648.. run scoreboard players set @s Grid.z_offset 0
scoreboard players enable @a Grid.z_offset

# Grid dimensions
execute as @a unless score @s Grid.x_count matches -2147483648.. run scoreboard players set @s Grid.x_count 3
scoreboard players enable @a Grid.x_count
execute as @a unless score @s Grid.z_count matches -2147483648.. run scoreboard players set @s Grid.z_count 3
scoreboard players enable @a Grid.z_count
execute as @a[scores={Grid.x_count=..0}] run scoreboard players set @s Grid.x_count 0
execute as @a[scores={Grid.z_count=..0}] run scoreboard players set @s Grid.z_count 0

# Surface detection
execute as @a unless score @s Grid.z_above_player_to_search_surface_below matches -2147483648.. run scoreboard players set @s Grid.z_above_player_to_search_surface_below 2
scoreboard players enable @a Grid.z_above_player_to_search_surface_below
execute as @a unless score @s Grid.z_below_player_to_search_surface matches -2147483648.. run scoreboard players set @s Grid.z_below_player_to_search_surface 16
scoreboard players enable @a Grid.z_below_player_to_search_surface

# Generate grid for active players
execute as @a[scores={Grid=1}] at @s run function grid:player
