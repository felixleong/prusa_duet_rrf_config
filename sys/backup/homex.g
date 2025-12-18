; Prusa i3 X homing file for dc42 Duet firmware
; This version is for a homing switch at the low end of the axis
G92 X0
G91
G1 X-350 F3000 S1		; course home X and Y
G1 X4 F600				; move 4mm away from the homing switches
G1 X-10 S1				; fine home X and Y
G90
