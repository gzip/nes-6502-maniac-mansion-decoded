.include scumm_codes.asm
.include object_ids.asm

.PATCH 05:A460 ; 16470
; object Rotted Stairs
object_rotted_stairs:
               ; size in bytes of object
.data end_object_rotted_stairs - object_rotted_stairs
.data $00, $00 ; unknown
               ; object number
.data OBJ_ROTTED_STAIRS_ID
.data $00      ; unknown
.data $19      ; x position
.data $0B      ; y position + parent state
.data $05      ; width
.data $00      ; parent
.data $1C      ; walk to x
.data $0E      ; walk to y
               ; height + actor facing dir (0xHHHHHDDD)
.data ($03 << 3) | ACTOR_BACK
               ; offset to object name
.data <(rotted_stairs_name - object_rotted_stairs)
               ; object script offsets

.data VERB_PULL,    <(rotted_stairs_pull - object_rotted_stairs)
.data VERB_USE,     <(rotted_stairs_use  - object_rotted_stairs)
.data END_VERBS
               ; object name
rotted_stairs_name:
.data "rotted stairs", END_STRING

rotted_stairs_pull:
.data ACTOR_SAY, "I don't want to hurt myself.", END_STRING, END_SCRIPT

rotted_stairs_use:
.data IF_EQ, VAR_ACTIVE_OBJECT2, OBJ_TOOLS_ID, (endif_is_tools - if_is_tools)
if_is_tools:
  .data IF_STATE_08, OBJ_ROTTED_STAIRS_ID, (endif_rot_removed - if_rot_removed)
  if_rot_removed:
    .data ACTOR_SAY, "I need some wood first.", END_STRING
    .data END_SCRIPT
  endif_rot_removed:
  .data ACTOR_SAY, "I don't have the right tool", LINE_BREAK, "to remove the rotted wood.", END_STRING
  .data END_SCRIPT
endif_is_tools:

.data IF_EQ, VAR_ACTIVE_OBJECT2, OBJ_BOARDS_ID, (endif_is_boards - if_is_boards)
if_is_boards:
  .data IF_STATE_08, OBJ_ROTTED_STAIRS_ID, (endif_rotted_stairs_ready - if_rotted_stairs_ready)
  if_rotted_stairs_ready:
    .data GET_OBJECT_OWNER, VAR_RESULT, OBJ_TOOLS_ID
    .data IF_EQ|$80, VAR_RESULT, VAR_EGO, (endif_has_tools - if_has_tools)
    if_has_tools:
      .data START_SCRIPT, $06
      .data END_SCRIPT
    endif_has_tools:
    .data ACTOR_SAY, "I need some tools.", END_STRING
    .data END_SCRIPT
  endif_rotted_stairs_ready:
  .data ACTOR_SAY, "I need to remove the rotted", LINE_BREAK, "wood first.", END_STRING
  .data END_SCRIPT
endif_is_boards:

.data ACTOR_SAY, "That won't work.", END_STRING
.data END_SCRIPT

end_object_rotted_stairs:


.PATCH 05:A580 ; 16590
; object Fixed Stairs
object_fixed_stairs:
               ; size in bytes of object
.data end_object_fixed_stairs - object_fixed_stairs
.data $00, $00 ; unknown
               ; object number
.data OBJ_FIXED_STAIRS_ID
.data $00      ; unknown
.data $19      ; x position
.data $0B      ; y position + parent state
.data $05      ; width
.data $00      ; parent
.data $1C      ; walk to x
.data $01      ; walk to y
               ; height + actor facing dir (0xHHHHHDDD)
.data ($03 << 3) | ACTOR_BACK
               ; offset to object name
.data <(fixed_stairs_name - object_fixed_stairs)
               ; object script offsets

.data VERB_WALK_TO,     <(fixed_stairs_walk_to  - object_fixed_stairs)
.data END_VERBS
               ; object name
fixed_stairs_name:
.data "fixed stairs", END_STRING

fixed_stairs_walk_to:
.data LOAD_ROOM_WITH_EGO, OBJ_MODEL_ROOM_ENTRY_ID, ROOM_MODEL_ID, $80, $00
.data END_SCRIPT

end_object_fixed_stairs:


.PATCH 05:A5C0 ; 165D0
; object Top of Stairs
object_top_of_stairs:
               ; size in bytes of object
.data end_object_top_of_stairs - object_top_of_stairs
.data $00, $00 ; unknown
               ; object number
.data OBJ_TOP_OF_STAIRS_ID
.data $00      ; unknown
.data $17      ; x position
.data $00      ; y position + parent state
.data $06      ; width
.data $00      ; parent
.data $1C      ; walk to x
.data $01      ; walk to y
               ; height + actor facing dir (0xHHHHHDDD)
.data ($01 << 3) | ACTOR_BACK
               ; offset to object name
.data <(top_of_stairs_name - object_top_of_stairs)
               ; object script offsets

.data VERB_WALK_TO,     <(top_of_stairs_walk_to  - object_top_of_stairs)
.data END_VERBS
               ; object name
top_of_stairs_name:
.data "top of stairs", END_STRING

top_of_stairs_walk_to:
.data LOAD_ROOM_WITH_EGO, OBJ_MODEL_ROOM_ENTRY_ID, ROOM_MODEL_ID, $80, $00
.data END_SCRIPT
end_object_top_of_stairs:


; entrance script
.PATCH 05:A600 ; 16610
; existing entrance script
.data $42, $37               ; startScript(55);
.data $68, $01, $1F          ; VAR_RESULT = isScriptRunning(31)
.data $A8, $01, $02, $00     ; if (VAR_RESULT)
.data $42, $1F               ; startScript(31)
.data $68, $01, $20          ; VAR_RESULT = isScriptRunning(32)
.data $A8, $01, $02, $00     ; if (VAR_RESULT)
.data $42, $20               ; startScript(32)
; new addition to entrance script
.data IF_STATE_08, OBJ_FIXED_STAIRS_ID, (endif_stairs_fixed - if_stairs_fixed)
if_stairs_fixed:
  .data SET_BOX_FLAGS, $01, $00
endif_stairs_fixed:
.data END_SCRIPT


.PATCH 05:A670 ; 16680
fix_stairs_script:
.data end_fix_stairs_script - fix_stairs_script
.data $00, $00 ; unknown

.data CUTSCENE
.data START_SOUND, $2E
; hide sign and rotted stairs and show fixed stairs
.data SET_STATE_02, OBJ_SIGN_ID
.data SET_STATE_08, OBJ_SIGN_ID
.data SET_OWNER_OF, OBJ_BOARDS_ID, VAR_NO_ONE
.data DELAY, $A5, $FF, $FF

.data PUT_ACTOR,  VAR_EGO, $1B, $3A
.data FACE_ACTOR, VAR_EGO, $0087 ; door
.data DELAY, $95, $FF, $FF

.data PUT_ACTOR,  VAR_EGO, $1D, $3A
.data FACE_ACTOR, VAR_EGO,  $0088 ; phone
.data DELAY, $75, $FF, $FF

.data PUT_ACTOR,  VAR_EGO, $1D, $3D
.data FACE_ACTOR, VAR_EGO, $00, $00
.data DELAY, $A5, $FF, $FF

; hide rotted stairs and show fixed stairs
.data CLEAR_STATE_08, OBJ_ROTTED_STAIRS_ID
.data SET_STATE_02, OBJ_ROTTED_STAIRS_ID
.data SET_STATE_08, OBJ_FIXED_STAIRS_ID
.data CLEAR_STATE_02, OBJ_TOP_OF_STAIRS_ID

.data PUT_ACTOR,  VAR_EGO, $1C, $3A
.data DELAY, $75, $FF, $FF

.data SET_BOX_FLAGS, $01, $00
.data FACE_ACTOR, VAR_EGO, $00, $00
.data ACTOR_SAY, "Perfect fit!", END_STRING

.data END_CUTSCENE
.data END_SCRIPT
end_fix_stairs_script:


; blank out old entrance script
.PATCH 05:AA81
.dsb $15, $FF


; patch data for script 6 which was unused
.PATCH $3EA61
.data $05 ; bank

.PATCH $3EB14
.data <fix_stairs_script

.PATCH $3EBC7
.data >fix_stairs_script


; Library ($16391) room header, object tables, boxes, and palettes
.PATCH 05:A38B ; 1639B
  .data $B2 ; tile_index offset ($00B2, shifted for 3 added objects + box matrix)

.PATCH 05:A395 ; 163A5
  .data $0D        ; num objects (13, was 10)
  .data $54        ; num boxes offset
  .data $00        ; num sounds
  .data $04        ; num scripts
  .data $F9, $06   ; exit script offset ($06F9)
  .data $7F, $02   ; entry script offset ($027F -> 05:A600)
  .data $6F, $03   ; obj[0] (sign) image offset ($036F -> 05:A6F0)

.PATCH 05:A3B1 ; 163C1
  ; obj[1..9] image offsets (door, phone, tape, loose panel, lamps, plant, chair)
  .data $7F, $03   ; obj[10] (rotted stairs) image offset ($037F -> 05:A700)
  .data $9F, $03   ; obj[11] (fixed stairs)  image offset ($039F -> 05:A720)
  .data $BE, $EF   ; obj[12] (top of stairs) image offset ($EFBE)
  .data $9C, $06, $53, $04, $85, $04, $9A, $05, $64, $05, $DF, $05, $1A, $06, $55, $06, $66, $06, $86, $06 ; obj[0..9] code offsets
  .data $DF, $00   ; obj[10] (rotted stairs) code offset ($00DF -> 05:A460)
  .data $FF, $01   ; obj[11] (fixed stairs)  code offset ($01FF -> 05:A580)
  .data $3F, $02   ; obj[12] (top of stairs) code offset ($023F -> 05:A5C0)
  .data $23, $1F, $22, $21 ; unknown
  ; walk boxes (num_boxes = 6; box 1 starts invisible/locked with flag $80 until stairs are fixed)
  .data $06
  .data $39, $3E, $04, $1B, $01, $1B, $01, $00 ; box 0
  .data $08, $3A, $1C, $1D, $1C, $1D, $00, $80 ; box 1 (stairs, unlocked by fix_stairs_script)
  .data $35, $3E, $09, $17, $09, $17, $00, $00 ; box 2
  .data $3A, $3E, $18, $21, $18, $21, $00, $00 ; box 3
  .data $36, $3E, $22, $32, $22, $32, $00, $00 ; box 4
  .data $37, $3E, $33, $3A, $33, $3C, $00, $00 ; box 5
  ; box matrix offsets + box matrix
  .data $00, $06, $0C, $12, $1B, $21
  .data $00, $02, $02, $03, $03, $03
  .data $02, $04, $03, $03, $03, $03
  .data $00, $03, $02, $03, $03, $02
  .data $03, $01, $02, $03, $04, $04
  .data $01, $01, $03
  .data $03, $03, $03, $03, $05, $05
  .data $04, $04, $04, $04, $04, $05
  ; tiles entry index + 4 BG palettes
  .data $05
  .data $23, $0D, $17, $30
  .data $23, $0D, $27, $38
  .data $23, $0D, $17, $28
  .data $23, $0D, $2A, $20

; Library object image data (RLE nametable rows + attribute data on setState08)
; sign ($036F): 3x1 blank wall tiles + attributes
.PATCH 05:A6F0 ; 16700
  .data $83, $72, $72, $72, $00, $00, $00, $00, $00

; rotted stairs ($037F): 5x3 cleared-rot wall/stair tiles + attributes
.PATCH 05:A700 ; 16710
  .data $85, $85, $C0, $3D, $3D, $3D
  .data $85, $C5, $48, $3D, $3D, $3D
  .data $85, $3D, $E8
  .dsb $0B, $00

; fixed stairs ($039F): 5x3 repaired stair tiles + attributes
.PATCH 05:A720 ; 16730
  .data $85, $85, $E4, $72, $72, $72
  .data $85, $E5, $72, $72, $72, $72
  .data $85, $72, $72, $72, $72, $72
  .data $00, $00, $00, $00, $00, $00, $00, $00

; object_sign ($16A2D) position & walk-to tweak: move from (25,6) walk_x=$18 to (27,10) walk_x=$1C
.PATCH 05:AA24 ; 16A34
  .data $1B, $0A, $02, $00, $1C

; Library decompressed nametable updates (layout entry $05 at $04DF0, width 60)
; draws the staircase across rows y=0..13, x=19..30
.PATCH 01:8DF3 ; 04E03 (x=19, y=0)
  .data $E9, $65, $66, $67, $68, $E1, $E2, $E7
.PATCH 01:8E31 ; 04E41 (x=21, y=1)
  .data $E9, $65, $66, $67, $DF, $E0
.PATCH 01:8E6F ; 04E7F (x=23, y=2)
  .data $E9, $65, $DD, $DE
.PATCH 01:8EAD ; 04EBD (x=25, y=3)
  .data $DB, $DC
.PATCH 01:8EE9 ; 04EF9 (x=25, y=4)
  .data $9B, $9C
.PATCH 01:8F25 ; 04F35 (x=25, y=5)
  .data $9F, $A0
.PATCH 01:8F60 ; 04F70 (x=24, y=6)
  .data $DA, $A4, $7F
.PATCH 01:8F9C ; 04FAC (x=24, y=7)
  .data $78, $A8, $7F, $72, $72, $72, $78
.PATCH 01:8FD8 ; 04FE8 (x=24, y=8)
  .data $E6, $AC, $7F, $72, $72, $72, $E6
.PATCH 01:9014 ; 05024 (x=24, y=9)
  .data $E6, $7F, $85, $72, $72, $72, $E6
.PATCH 01:9050 ; 05060 (x=24, y=10)
  .data $E6, $7F, $B7, $77, $77, $72, $E6
.PATCH 01:908C ; 0509C (x=24, y=11)
  .data $E6, $85, $E4, $9D, $9E, $72, $E6
.PATCH 01:90C8 ; 050D8 (x=24, y=12)
  .data $E6, $E5, $9E, $72, $9D, $9E, $E6
.PATCH 01:9105 ; 05115 (x=25, y=13)
  .data $72, $9D, $9E, $72, $9D, $7A

; Library attribute table updates (layout $05 attr +$28 and +$38)
.PATCH 01:91C8 ; 051D8
  .data $00
.PATCH 01:91D8 ; 051E8
  .data $00

; Library tileset ($05 at $46DB0): upper stair rail/wall tweaks + 16 staircase CHR tiles ($DA-$E9)
.PATCH 11:ADB1 ; 46DC1 (tile $63)
  .data $3C
.PATCH 11:ADC4 ; 46DD4 (tile $64)
  .data $F0, $BC, $FF
.PATCH 11:AE71 ; 46E81 (tile $6F)
  .data $BC
.PATCH 11:AE84 ; 46E94 (tile $70)
  .data $F0
.PATCH 11:B138 ; 47148 (tile $9B)
  .data $0D
.PATCH 11:B520 ; 47530 (tiles $DA-$E9, 256 bytes / 16 tiles)
.incbin "stairs.chr"

; initial object states ($2CA21 + $01D4..$01D6)
; $0F = in room/unowned, $2F = in room/unowned + state02 (hidden until stairs fixed)
.PATCH $2CBF5
  .data $0F, $0F, $2F
