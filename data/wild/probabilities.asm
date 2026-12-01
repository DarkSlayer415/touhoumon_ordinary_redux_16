MACRO mon_prob
; percent, index
	db \1, \2 * 3
ENDM

GrassMonProbTable:
	table_width 2, GrassMonProbTable
	mon_prob 25,  0 ; 25% chance
	mon_prob 50,  1 ; 25% chance
	mon_prob 65,  2 ; 15% chance
	mon_prob 80,  3 ; 15% chance
	mon_prob 86,  4 ;  6% chance
	mon_prob 92,  5 ;  6% chance
	mon_prob 98,  6 ;  6% chance
	mon_prob 100, 7 ;  2% chance
	assert_table_length NUM_GRASSMON

WaterMonProbTable:
	table_width 2, WaterMonProbTable
	mon_prob 35,  0 ; 35% chance
	mon_prob 70,  1 ; 35% chance
	mon_prob 85,  2 ; 15% chance
	mon_prob 100, 3 ; 15 % chance
	assert_table_length NUM_WATERMON
