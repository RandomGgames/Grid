# Move search position down by one block
scoreboard players remove @s Grid.search_y 1

# Update stored search height
execute store result storage grid:point y int 1 run scoreboard players get @s Grid.search_y

# Continue searching
function grid:search_surface with storage grid:point
