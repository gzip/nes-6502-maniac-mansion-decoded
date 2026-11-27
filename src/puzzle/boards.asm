.include scumm_codes.asm
.include object_ids.asm

; Wire Room ($1AABF) header, object tables, boxes, palettes, and boards image data
.PATCH 06:AAB9 ; 1AAC9
  .data $59 ; tile_index offset ($0059, shifted for added boards object)

.PATCH 06:AAC3 ; 1AAD3
  .data $06 ; num objects (6, was 5)
  .data $34 ; num boxes offset ($34, was $30)

.PATCH 06:AACF ; 1AADF
  .data $A1, $01 ; obj[2] (boarded up window) image offset ($01A1 -> 06:AC50)
  .data $E0, $01 ; obj[3] (light) image offset ($01E0)
  .data $E0, $01 ; obj[4] (wires) image offset ($01E0)
  .data $6F, $00 ; obj[5] (boards) image offset ($006F -> 06:AB1E)
  .data $E0, $01 ; obj[0] (hatch) code offset ($01E0 -> 06:AC9F)
  .data $23, $02 ; obj[1] (wires) code offset ($0223 -> 06:ACE2)
  .data $10, $03 ; obj[2] (boarded up window) code offset ($0310 -> 06:ADCF)
  .data $76, $03 ; obj[3] (light) code offset ($0376 -> 06:AE35)
  .data $FA, $02 ; obj[4] (wires) code offset ($02FA -> 06:ADB9)
  .data $71, $00 ; obj[5] (boards) code offset ($0071 -> 06:AB20)
  ; walk boxes (num_boxes = 3)
  .data $03, $32, $39, $04, $18, $01, $1B, $00, $00
  .data $3B, $3E, $01, $0C, $01, $0C, $00, $00
  .data $3B, $3E, $12, $1B, $12, $1B, $00, $00
  ; box matrix offsets + box matrix
  .data $00, $03, $06
  .data $00, $01, $02, $00, $01, $00, $00, $00, $02
  ; tiles entry index + 4 BG palettes
  .data $0D
  .data $3D, $0D, $17, $22
  .data $3D, $0D, $1C, $3C
  .data $3D, $0D, $18, $28
  .data $3D, $0D, $11, $20
  ; unused cleared nametable padding ($1AB29..$1AB2D)
  .dsb $05, $FF
  ; obj[5] (boards) image data ($006F -> 06:AB1E / 1AB2E)
  .data $81, $00

.PATCH 06:AB20 ; 1AB30
; object boards
object_boards:
               ; size in bytes of object
.data end_object_boards - object_boards
.data $00, $00 ; unknown
               ; object number
.data OBJ_BOARDS_ID
.data $00      ; unknown
.data $FF      ; x position
.data $00      ; y position + parent state
.data $01      ; width
.data $00      ; parent
.data $12      ; walk to x
.data PREP_WITH | $1D ; preposition + walk to y
               ; height + actor facing dir (0xHHHHHDDD)
.data ($01 << 3) | ACTOR_FRONT
               ; offset to object name
.data <(boards_name - object_boards)
               ; object script offsets
.data VERB_USE, <(boards_use - object_boards)
.data VERB_GET, <(boards_get - object_boards)
.data END_VERBS
               ; object name
boards_name:
.data "boards", END_STRING

boards_get:
.data PICKUP_OBJECT, VAR_ACTIVE_OBJECT1, END_SCRIPT

boards_use:
.data DO_SENTENCE, VERB_USE, VAR_ACTIVE_OBJECT2, VAR_ACTIVE_OBJECT1, $00, END_SCRIPT

end_object_boards:

; boarded up window ($01A1) image data: 5x6 RLE nametable + attributes on setState08
.PATCH 06:AC50 ; 1AC60
  .data $85, $B5, $B6, $B7, $B8, $B9 ; row 0
  .data $85, $BE, $00, $00, $00, $C2 ; row 1
  .data $85, $C6, $00, $00, $00, $CA ; row 2
  .data $85, $D0, $00, $00, $00, $D4 ; row 3
  .data $85, $D7, $00, $00, $00, $DB ; row 4
  .data $85, $B5, $B6, $B7, $B8, $B9 ; row 5
  .data $0A, $0A, $0A                ; attribute data

; remap hatch object ID from $00DF to $01D3 (freeing $00DF for OBJ_BOARDS_ID)
.PATCH 06:AC93 ; 1ACA3 (Room $0F hatch object header ID)
  .data $D3, $01

.PATCH 08:9977 ; 21987 (Room $1B obj[0] door: setState08/clearState08 hatch ID)
  .data $D3, $01, $00, $42, $0B, $47, $D3, $01

.PATCH 08:9985 ; 21995 (Room $1B obj[0] door: loadRoomWithEgo target object ID)
  .data $D3, $01

; initial object state for remapped hatch ($2CA21 + $01D3 = $2CBF4)
; $0F = present in room / unowned
.PATCH $2CBF4
  .data $0F
