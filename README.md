# Grid

Grid is a Minecraft data pack that adds a customizable grid of particles around the player.

<img height="250" alt="2026-11-29_08 31 33" src="https://github.com/user-attachments/assets/7a369c8d-adb1-4623-8504-0582dbe4d786" /> <img height="250" alt="image" src="https://github.com/user-attachments/assets/430a3e62-279c-45c6-b30b-68ab2da83759" />
<img height="250" alt="2026-11-29_08 37 21" src="https://github.com/user-attachments/assets/847926ec-1be7-4cf0-bc49-fde24e052c90" /> <img height="250" alt="2026-11-29_08 40 10" src="https://github.com/user-attachments/assets/72882195-3a03-4c72-b3c3-c76bcaee0a4d" />

Also works underground!

Note: Particle is not customizable per-player, data pack files need to be modified to change it.

## How to use

Once the data pack is installed, run the command `/trigger Grid` to toggle the grid on/off. It is only visible to the players who have triggered the command.

Alternatively, you can run `trigger Grid set 0` or `trigger Grid set 1`. Running `/trigger Grid` simply adds 1 to this score, and any time the pack detects a value of 2 or higher, it reverts back to 0.

## How to customize:

Size:

- `/trigger Grid.x_count set #` (3 is the default value)
- `/trigger Grid.z_count set #` (3 is the default value)

Spacing: 

- `/trigger Grid.x_spacing set #` (10 is the default value)
- `/trigger Grid.z_spacing set #` (10 is the default value)

Offset from (0,0):

- `/trigger Grid.x_offset set #` (0 is the default value)
- `/trigger Grid.z_offset set #` (0 is the default value)

Height:

- `/trigger Grid.z_above_player_to_search_surface_below set #` (2 is the default value. Controls how high particles attempt to appear above you, searching downwards from this height)
- `/trigger Grid.z_below_player_to_search_surface set #` (16 is the default value. Controls how far below the player's feet particles appear. Most noticeable when on the top of a steep hill)
