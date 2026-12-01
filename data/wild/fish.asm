DEF TIME_GROUP EQU 0 ; use the nth TimeFishGroups entry

; TODO: Reformat encounter tables.
; Old Rod: Hina (SLOWPOKE, SLOWBRO, MAGMAR)
; Shore: Chiyuri (CHINCHOU, LANTURN, SUDOWOODO)
; Ocean: Murasa (CMURASA, MURASA, EMURASA)
; Lake: Suwako (MARILL, AZUMARILL, POLITOED
; Pond: Nitori (PICHU, PIKACHU, RAICHU)
; Remoraid (River): Komachi (POLIWAG, POLIWHIRL, POLIWRATH)
; Dratini: Iku (ONIX, DROWZEE, HYPNO)
; Gyarados (Generic): Hina
; Qwilfish: Eirin swarms (TOTODILE)
; Whirl Islands: Chiyuri + Murasa

MACRO fishgroup
; chance, old rod, good rod, super rod
	db \1
	dw \2, \3, \4
ENDM

FishGroups:
; entries correspond to FISHGROUP_* constants
	table_width FISHGROUP_DATA_LENGTH
	fishgroup 50 percent + 1, .Shore_Old,            .Shore_Good,            .Shore_Super
	fishgroup 50 percent + 1, .Ocean_Old,            .Ocean_Good,            .Ocean_Super
	fishgroup 50 percent + 1, .Lake_Old,             .Lake_Good,             .Lake_Super
	fishgroup 50 percent + 1, .Pond_Old,             .Pond_Good,             .Pond_Super
	fishgroup 50 percent + 1, .Dratini_Old,          .Dratini_Good,          .Dratini_Super
	fishgroup 50 percent + 1, .Qwilfish_Swarm_Old,   .Qwilfish_Swarm_Good,   .Qwilfish_Swarm_Super
	fishgroup 50 percent + 1, .Remoraid_Swarm_Old,   .Remoraid_Swarm_Good,   .Remoraid_Swarm_Super
	fishgroup 50 percent + 1, .Gyarados_Old,         .Gyarados_Good,         .Gyarados_Super
	fishgroup 50 percent + 1, .Dratini_2_Old,        .Dratini_2_Good,        .Dratini_2_Super
	fishgroup 50 percent + 1, .WhirlIslands_Old,     .WhirlIslands_Good,     .WhirlIslands_Super
	fishgroup 50 percent + 1, .Qwilfish_Old,         .Qwilfish_Good,         .Qwilfish_Super
	fishgroup 50 percent + 1, .Remoraid_Old,         .Remoraid_Good,         .Remoraid_Super
	fishgroup 50 percent + 1, .Qwilfish_NoSwarm_Old, .Qwilfish_NoSwarm_Good, .Qwilfish_NoSwarm_Super
	assert_table_length NUM_FISHGROUPS

.Shore_Old: ; Chiyuri
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, CHINCHOU
	dbbw 100 percent,     10, CHINCHOU
.Shore_Good:
	dbbw  35 percent,     20, SLOWPOKE
	dbbw  70 percent,     20, CHINCHOU
	dbbw  90 percent + 1, 20, SLOWBRO
	dbbw 100 percent,     0, TIME_GROUP
.Shore_Super:
	dbbw  40 percent,     40, MAGMAR
	dbbw  70 percent,     1, TIME_GROUP
	dbbw  90 percent + 1, 40, SUDOWOODO
	dbbw 100 percent,     40, SUDOWOODO

.Ocean_Old: ; Murasa
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, CMURASA
	dbbw 100 percent,     10, CMURASA
.Ocean_Good:
	dbbw  35 percent,     20, SLOWPOKE
	dbbw  70 percent,     20, CMURASA
	dbbw  90 percent + 1, 20, SLOWBRO
	dbbw 100 percent,     2, TIME_GROUP
.Ocean_Super:
	dbbw  40 percent,     40, MAGMAR
	dbbw  70 percent,     3, TIME_GROUP
	dbbw  90 percent + 1, 40, EMURASA
	dbbw 100 percent,     40, EMURASA

.Lake_Old: ; Suwako
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, MARILL
	dbbw 100 percent,     10, MARILL
.Lake_Good:
	dbbw  35 percent,     20, MARILL
	dbbw  70 percent,     20, ONIX
	dbbw  90 percent + 1, 20, SLOWPOKE
	dbbw 100 percent,     4, TIME_GROUP
.Lake_Super:
	dbbw  40 percent,     40, AZUMARILL
	dbbw  70 percent,     5, TIME_GROUP
	dbbw  90 percent + 1, 40, POLITOED
	dbbw 100 percent,     40, HYPNO

.Pond_Old: ; Nitori
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, PICHU
	dbbw 100 percent,     10, PICHU
.Pond_Good:
	dbbw  35 percent,     20, SLOWPOKE
	dbbw  70 percent,     20, PICHU
	dbbw  90 percent + 1, 20, PIKACHU
	dbbw 100 percent,     6, TIME_GROUP
.Pond_Super:
	dbbw  40 percent,     40, PIKACHU
	dbbw  70 percent,     7, TIME_GROUP
	dbbw  90 percent + 1, 40, RAICHU
	dbbw 100 percent,     40, POLITOED

.Dratini_Old: ; Iku
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, ONIX
	dbbw 100 percent,     10, ONIX
.Dratini_Good:
	dbbw  35 percent,     24, ONIX
	dbbw  70 percent,     24, ONIX
	dbbw  90 percent + 1, 28, DROWZEE
	dbbw 100 percent,     8, TIME_GROUP
.Dratini_Super:
	dbbw  40 percent,     40, DROWZEE
	dbbw  70 percent,     9, TIME_GROUP
	dbbw  90 percent + 1, 40, DROWZEE
	dbbw 100 percent,     40, DROWZEE

.Qwilfish_Swarm_Old: ; Eirin 
	dbbw  70 percent + 1, 10, TOTODILE
	dbbw  90 percent + 1, 10, TOTODILE
	dbbw 100 percent,     10, TOTODILE
.Qwilfish_Swarm_Good:
	dbbw  35 percent,     17, TOTODILE
	dbbw  70 percent,     17, TOTODILE
	dbbw  90 percent + 1, 17, TOTODILE
	dbbw 100 percent,     10, TIME_GROUP
.Qwilfish_Swarm_Super:
	dbbw  40 percent,     20, TOTODILE
	dbbw  70 percent,     11, TIME_GROUP
	dbbw  90 percent + 1, 20, TOTODILE
	dbbw 100 percent,     20, TOTODILE

.Remoraid_Swarm_Old: ; Komachi
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, POLIWAG
	dbbw 100 percent,     10, POLIWAG
.Remoraid_Swarm_Good:
	dbbw  35 percent,     20, SLOWBRO
	dbbw  70 percent,     20, POLIWAG
	dbbw  90 percent + 1, 20, POLIWAG
	dbbw 100 percent,     12, TIME_GROUP
.Remoraid_Swarm_Super:
	dbbw  40 percent,     40, POLIWRATH
	dbbw  70 percent,     13, TIME_GROUP
	dbbw  90 percent + 1, 40, POLIWHIRL
	dbbw 100 percent,     40, POLIWHIRL

.Gyarados_Old: ; Hina
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, SLOWPOKE
	dbbw 100 percent,     10, SLOWPOKE
.Gyarados_Good:
	dbbw  35 percent,     20, SLOWPOKE
	dbbw  70 percent,     20, SLOWPOKE
	dbbw  90 percent + 1, 20, SLOWBRO
	dbbw 100 percent,     14, TIME_GROUP
.Gyarados_Super:
	dbbw  40 percent,     40, MAGMAR
	dbbw  70 percent,     15, TIME_GROUP
	dbbw  90 percent + 1, 40, MAGMAR
	dbbw 100 percent,     40, MAGMAR

.Dratini_2_Old: ; Iku
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, ONIX
	dbbw 100 percent,     10, ONIX
.Dratini_2_Good:
	dbbw  35 percent,     20, ONIX
	dbbw  70 percent,     20, ONIX
	dbbw  90 percent + 1, 20, ONIX
	dbbw 100 percent,     16, TIME_GROUP
.Dratini_2_Super:
	dbbw  40 percent,     35, HYPNO
	dbbw  70 percent,     17, TIME_GROUP
	dbbw  90 percent + 1, 35, HYPNO
	dbbw 100 percent,     35, HYPNO

.WhirlIslands_Old: ; Chiyuri + Murasa
	dbbw  50 percent + 1, 10, CMURASA
	dbbw  75 percent + 1, 10, CHINCHOU
	dbbw 100 percent,     10, CHINCHOU
.WhirlIslands_Good:
	dbbw  25 percent,     20, CMURASA
	dbbw  50 percent,     24, MURASA
	dbbw  75 percent + 1, 24, LANTURN
	dbbw 100 percent,     18, TIME_GROUP
.WhirlIslands_Super:
	dbbw  25 percent,     40, KRABBY
	dbbw  50 percent,     19, TIME_GROUP
	dbbw  75 percent + 1, 40, KINGLER
	dbbw 100 percent,     40, SEADRA

.Qwilfish_NoSwarm_Old:
.Qwilfish_Old:
	dbbw  70 percent + 1, 10, SLOWPOKE
	dbbw  85 percent + 1, 10, SLOWPOKE
	dbbw 100 percent,     10, TOTODILE
.Qwilfish_NoSwarm_Good:
.Qwilfish_Good:
	dbbw  35 percent,     20, SLOWPOKE
	dbbw  70 percent,     20, SLOWBRO
	dbbw  90 percent + 1, 17, TOTODILE
	dbbw 100 percent,     20, TIME_GROUP
.Qwilfish_NoSwarm_Super:
.Qwilfish_Super:
	dbbw  40 percent,     17, TOTODILE
	dbbw  70 percent,     21, TIME_GROUP
	dbbw  90 percent + 1, 17, TOTODILE
	dbbw 100 percent,     17, TOTODILE

.Remoraid_Old: ; Unused
	dbbw  70 percent + 1, 10, MAGIKARP
	dbbw  85 percent + 1, 10, MAGIKARP
	dbbw 100 percent,     10, POLIWAG
.Remoraid_Good:
	dbbw  35 percent,     20, MAGIKARP
	dbbw  70 percent,     20, POLIWAG
	dbbw  90 percent + 1, 20, POLIWAG
	dbbw 100 percent,     6, TIME_GROUP
.Remoraid_Super:
	dbbw  40 percent,     40, POLIWAG
	dbbw  70 percent,     7, TIME_GROUP
	dbbw  90 percent + 1, 40, MAGIKARP
	dbbw 100 percent,     40, REMORAID

TimeFishGroups:
	;     day             nite
	dbwbw 24, LANTURN,    24, LANTURN    ; 0
	dbwbw 40, SUDOWOODO,  40, SUDOWOODO  ; 1
	dbwbw 20, MURASA,     20, MURASA     ; 2
	dbwbw 40, EMURASA,    40, EMURASA    ; 3
	dbwbw 20, SLOWBRO,    20, SLOWBRO    ; 4
	dbwbw 40, MAGMAR,     40, MAGMAR     ; 5
	dbwbw 20, SLOWBRO,    20, SLOWBRO    ; 6
	dbwbw 40, MAGMAR,     40, MAGMAR     ; 7
	dbwbw 20, DROWZEE,    24, DROWZEE    ; 8
	dbwbw 40, HYPNO,      40, HYPNO      ; 9
	dbwbw 17, TOTODILE,   17, TOTODILE   ; 10
	dbwbw 20, TOTODILE,   20, TOTODILE   ; 11
	dbwbw 24, POLIWHIRL,  24, POLIWHIRL  ; 12
	dbwbw 40, POLIWHIRL,  40, POLIWHIRL  ; 13
	dbwbw 20, SLOWBRO,    20, SLOWBRO    ; 14
	dbwbw 40, MAGMAR,     40, MAGMAR     ; 15
	dbwbw 28, DRATINI,    28, DRATINI    ; 16
	dbwbw 35, HYPNO,      35, HYPNO      ; 17
	dbwbw 20, CHINCHOU,   20, CHINCHOU   ; 18
	dbwbw 40, SUDOWOODO,  40, SUDOWOODO  ; 19
	dbwbw 17, TOTODILE,   17, TOTODILE   ; 20
	dbwbw 17, TOTODILE,   17, TOTODILE    ; 21
