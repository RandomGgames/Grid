# Main trigger objective
scoreboard objectives add Grid trigger

# Grid configuration
scoreboard objectives add Grid.x_spacing trigger
scoreboard objectives add Grid.z_spacing trigger

scoreboard objectives add Grid.x_offset trigger
scoreboard objectives add Grid.z_offset trigger

scoreboard objectives add Grid.x_count trigger
scoreboard objectives add Grid.z_count trigger

scoreboard objectives add Grid.z_above_player_to_search_surface_below trigger
scoreboard objectives add Grid.z_below_player_to_search_surface trigger

# Reset configuration
scoreboard objectives add Grid.reset_settings trigger

# Internal grid calculations
scoreboard objectives add Grid.calc_x dummy
scoreboard objectives add Grid.calc_z dummy
scoreboard objectives add Grid.rem dummy
scoreboard objectives add Grid.spacing2 dummy

# Surface detection
scoreboard objectives add Grid.search_y dummy
scoreboard objectives add Grid.search_min_y dummy
scoreboard objectives add Grid.surface_y dummy

# Grid generation counters
scoreboard objectives add Grid.loop_x dummy
scoreboard objectives add Grid.loop_z dummy
scoreboard objectives add Grid.point_x dummy
scoreboard objectives add Grid.point_z dummy
scoreboard objectives add Grid.total_x dummy
scoreboard objectives add Grid.total_z dummy
