; Prusa i3 Y homing file for dc42 Duet firmware
; This version is for a homing switch at the low end of the axis
G92 Y0
G91
G1 Y-350 F3000 S1		; course home X and Y
G1 Y4 F600				; move 4mm away from the homing switches
G1 Y-10 S1				; fine home X and Y
G90
