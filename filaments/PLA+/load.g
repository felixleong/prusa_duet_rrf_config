M292                                                                       ; Hide the message (Filament runout)
M291 P"Please wait while the nozzle is being heated up" R"Loading PLA+" T5 ; Display message
M109 S210                                                                  ; Set current tool temperature to 210C
M292                                                                       ; Hide the message (In case the  hotend is already heated)

M291 P"Feeding filament..." R"Loading PLA+" T10                            ; Display new message

M83                                                                        ; Extruder to relative mode
G1 E10 F200                                                                ; Feed 10mm of filament at 600mm/min
G1 E150 F600                                                               ; Feed 470mm of filament at 3000mm/min
G1 E20 F150                                                                ; Feed 20mm of filament at 300mm/min
G4 P1000                                                                   ; Wait one second
G1 E-10 F300                                                               ; Retract 10mm of filament at 1800mm/min

M400                                                                       ; Wait for moves to complete