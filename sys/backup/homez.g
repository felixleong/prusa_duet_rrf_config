; Z homing file for Prusa i3 or similar printer using a Z probe for Z homing
G92 Z0
G91
G1 Z-400 F400 S1		; course home X and Y
G1 Z4 F200				; move 4mm away from the homing switches
G1 Z-10 S1				; fine home X and Y
G90
