M581 T8 P-1      ; Disable filament run out

M83              ; relative extruder moves
G91              ; relative positioning
G1 Z5 F360       ; lift Z by 5mm
G90              ; absolute positioning
G1 X0 Y0 F6000   ; go to X=0 Y=0

; Unload the filament (adapted from unload.g)
G1 E-5 F500
G1 E-110 F1200
M400             ; Wait for the moves to finish

M300 S600 P1200  ; Beep once
G4 P3000
M581 T7 P1 S1 R0 ; Enable the filament detected script