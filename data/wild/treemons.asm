TreeMons:
; entries correspond to TREEMON_SET_* constants
	table_width 2
	dw TreeMonSet_None
	dw TreeMonSet_Canyon
	dw TreeMonSet_Town
	dw TreeMonSet_Route
	dw TreeMonSet_Kanto
	dw TreeMonSet_Lake
	dw TreeMonSet_Forest
	dw TreeMonSet_Rock
	assert_table_length NUM_TREEMON_SETS
	dw TreeMonSet_None ; unused

; Two tables each (common, rare).
; Structure:
;	db  %, species, level

TreeMonSet_None:
; no encounter data

TreeMonSet_Canyon: ; CSuika
; common
	dbbw 50, 18, PIDGEOTTO
	dbbw 15, 16, SMOOCHUM
	dbbw 15, 16, SMOOCHUM
	dbbw 10, 16, SMOOCHUM
	dbbw  5, 20, RATTATA
	dbbw  5, 20, RATTATA
	db -1
; rare
	dbbw 50, 18, PIDGEOTTO
	dbbw 15, 16, SMOOCHUM
	dbbw 15, 16, SMOOCHUM
	dbbw 10, 16, SMOOCHUM
	dbbw  5, 20, RATTATA
	dbbw  5, 20, RATTATA
	db -1

TreeMonSet_Town: ; Yuyuko
; common
	dbbw 50, 12, PIDGEY
	dbbw 15, 12, HOUNDOUR
	dbbw 15, 12, HOUNDOUR
	dbbw 10, 13, PIDGEY
	dbbw  5, 13, HOUNDOUR
	dbbw  5, 13, HOUNDOUR
	db -1
; rare
	dbbw 50, 12, PIDGEY
	dbbw 15, 12, HOUNDOUR
	dbbw 15, 12, HOUNDOUR
	dbbw 10, 13, PIDGEY
	dbbw  5, 13, HOUNDOUR
	dbbw  5, 13, HOUNDOUR
	db -1

TreeMonSet_Route: ; Kanako
; common
	dbbw 50, 12, PIDGEY
	dbbw 15, 12, MURKROW
	dbbw 15, 12, MURKROW
	dbbw 10, 13, PIDGEY
	dbbw  5, 13, MURKROW
	dbbw  5, 13, MURKROW
	db -1
; rare
	dbbw 50, 12, PIDGEY
	dbbw 15, 12, MURKROW
	dbbw 15, 12, MURKROW
	dbbw 10, 13, PIDGEY
	dbbw  5, 13, MURKROW
	dbbw  5, 13, MURKROW
	db -1

TreeMonSet_Kanto: ; Evolved Forms of Kanako, Yuyuko, Suika
; common
	dbbw 30, 40, GOLDEEN
	dbbw 30, 40, HOUNDOOM
	dbbw 15, 40, RATTATA
	dbbw 15, 40, RATTATA
	dbbw  5, 40, KINGDRA
	dbbw  5, 40, SEAKING
	db -1
; rare
	dbbw 30, 40, GOLDEEN
	dbbw 30, 40, HOUNDOOM
	dbbw 15, 40, RATTATA
	dbbw 15, 40, RATTATA
	dbbw  5, 40, KINGDRA
	dbbw  5, 40, SEAKING
	db -1

TreeMonSet_Lake: ; Chibis and Middles of Kanako, Yuyuko, Suikaa
; common
	dbbw 30, 20, HOUNDOUR
	dbbw 30, 20, MURKROW
	dbbw 15, 20, SMOOCHUM
	dbbw 15, 20, SMOOCHUM
	dbbw  5, 24, HOUNDOOM
	dbbw  5, 24, GOLDEEN
	db -1
; rare
	dbbw 30, 20, HOUNDOUR
	dbbw 30, 20, MURKROW
	dbbw 15, 20, SMOOCHUM
	dbbw 15, 20, SMOOCHUM
	dbbw  5, 24, HOUNDOOM
	dbbw  5, 24, GOLDEEN
	db -1

TreeMonSet_Forest: ; Fairies
; common 
	dbbw 40, 13, EEVEE
	dbbw 15, 12, WEEDLE
	dbbw 15, 12, WEEDLE
	dbbw 10, 15, VULPIX
	dbbw 10, 15, ZUBAT
	dbbw 10, 15, MAGIKARP
	db -1
; rare 
	dbbw 40, 13, EEVEE
	dbbw 15, 12, WEEDLE
	dbbw 15, 12, WEEDLE
	dbbw 10, 15, VULPIX
	dbbw 10, 15, ZUBAT
	dbbw 10, 15, MAGIKARP
	db -1

TreeMonSet_Rock: ; Tenshi
	dbbw 80, 20, GIRAFARIG
	dbbw 20, 24, PINECO
	db -1
