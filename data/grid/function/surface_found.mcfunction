# Store detected surface height
scoreboard players operation @s Grid.surface_y = @s Grid.search_y

# Draw particle at the detected surface
function grid:draw_point with storage grid:point
