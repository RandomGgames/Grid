scoreboard players enable @a Grid
scoreboard players set @a[scores={Grid=2..}] Grid 0
scoreboard players set @a[scores={Grid=..-1}] Grid 0

execute as @a[scores={Grid=1}] at @s run function grid:player
