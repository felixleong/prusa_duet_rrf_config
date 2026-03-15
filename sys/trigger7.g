; Custom trigger to auto-load filament
; Code adapted from filament load.g
;if heat.heaters[1].state != "active" || heat.heaters[1].current < 220
;    echo "Heating extruder to 220C first"
;    M109 S220
if state.status == "idle"
    M703             ; Load filament config
    M300 S1200 P1200 ; Beep to inform that print is starting

G4 S2                ; Pause for 3 seconds
M98 P"/macros/1_Load filament" L120