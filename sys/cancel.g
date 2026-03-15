; cancel.g
; called when a print is cancelled after a pause.

M221 S100        ; reset flow
M572 D0 S0.0     ; reset pressure advance
M290 R0 S0.00    ; Reset Z-babystepping

G1 Y210
G1 E2 F1000      ; Let it ooze a bit

M104 S0          ; turn off temperature
M140 S0          ; turn off heatbed
M107             ; turn off fan
M84              ; disable motors

; Reset triggers
M581 T7 P1 S1 R2 ; define trigger for filament auto load (trigger7.g), at any time (R0)
M581 T8 P1 S0 R1 ; define trigger for filament runout (trigger8.g), only while printing (R1)