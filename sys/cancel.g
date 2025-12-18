; cancel.g
; called when a print is cancelled after a pause.

M221 S100     ; reset flow
M572 D0 S0.0  ; reset pressure advance
M290 R0 S0.00 ; Reset Z-babystepping

M104 S0       ; turn off temperature
M140 S0       ; turn off heatbed
M116 H0 S2    ; Wait for the bed to hit 45-50C
M107          ; turn off fan

G1 Y210

M84           ; disable motors