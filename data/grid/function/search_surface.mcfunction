# Check for a surface: solid block with air above
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #minecraft:blocks_motion unless block ~ ~1 ~ #minecraft:blocks_motion run function grid:surface_found

# Continue downward if no surface was found and we haven't reached the limit
execute unless score @s Grid.surface_y matches -2147483648.. if score @s Grid.search_y > @s Grid.search_min_y run function grid:search_step_down
