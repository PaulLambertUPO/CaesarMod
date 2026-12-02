IMPORTANT NOTES BEFORE GETTING STARTED

Make sure HxD is configured to display 16 values per row.

To check passability directly in the game, use the "ToggleFD" function with the console: black squares are impassable points, white squares are passable and units can walk through them.

If you modify the ".PASS" files of existing entities, you have to use the map editor and open every map containing instances of such entities and move each of them individually (simply move it and place it back in the exact same position) in order to update the map's global ".PASS" file. It is extremely tedious, but there is no other way (unless you are brave enough to edit the map file directly).

PASSABILITY IN IMPERIVM

".PASS" files are hexadecimal files with a very specific structure and meaning and they are used to define terrain passability for units to prevent them from walking through buildings and decorations.

Their hexadecimal structure starts as follows:
44 49 52 47 10 00 00 00 01 00 00 00 00 08 00 00
00 08 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

The signature "DIRG" is the reverse of "GRID": as you might expect, ".PASS" files are read in reverse order vertically (from bottom to top), while horizontally they are readable from left to right, but individual values are also reversed because they are stored in little-endian format.

Each hexadecimal value corresponds to 8 squares visible in the game: 00 represents 8 white squares (passable), FF represents 8 black squares (impassable), while all other values represent different combinations of black and white squares according to the binary logic illustrated in the "reference.png" file (for example, 0F corresponds to 4 black squares followed by 4 white squares).

It is essential that the fifth value from the left is always 00 (otherwise, the game will crash and the only exception is the 10 value found in the first row), because it tells Imperivm where to start a new row, which means that a complete row of values starts at the sixth value and ends at the fourth value of the following one (so, the maximum horizontal area an entity can occupy and make impassable is 120 squares).