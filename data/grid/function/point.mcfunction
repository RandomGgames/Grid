# Store the current coordinates for the particle function
execute store result storage grid:point x int 1 run scoreboard players get @s Grid.point_x
execute store result storage grid:point z int 1 run scoreboard players get @s Grid.point_z

function grid:draw_point with storage grid:point
