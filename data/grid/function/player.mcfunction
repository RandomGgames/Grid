execute store result score @s Grid.x run data get entity @s Pos.[0]
execute store result score @s Grid.z run data get entity @s Pos.[2]

scoreboard players operation @s Grid.x /= *10 Grid
scoreboard players operation @s Grid.x *= *10 Grid
scoreboard players operation @s Grid.z /= *10 Grid
scoreboard players operation @s Grid.z *= *10 Grid

execute store result storage grid:align x int 1 run scoreboard players get @s Grid.x
execute store result storage grid:align z int 1 run scoreboard players get @s Grid.z

function grid:particle with storage grid:align
