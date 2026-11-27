.include scumm_codes.asm
.include object_ids.asm

; Reclaim two unused 1x1 garage door entries (obj[6]=$0095, obj[7]=$0096 in the
; top-left corner): $0095 ($1B37D) is only 50 bytes, so the 68-byte gas can
; spills into $0096 ($1B3AF). Repointing both entries to the gas can keeps
; objNum unchanged so we don't have to shift later room/object offsets.

; garage room ($1AE66) object image offsets table ($1AE66 + $1C = $1AE82)
; repoint obj[6] and obj[7] to the gas can object image data at $1AE66 + $01C7 = $1B02D
; (originally extra garage door segments $0095/$0096)
.PATCH 06:AE7E ; 1AE8E
  .data $01C7, $01C7

; obj[6] already points to object_gas_can $0517 ($1B37D)
; repoint obj[7] so both entries are the same
.PATCH 06:AEAC ; 1AEBC
  .data $17 ; low byte of $0517

; garage room object image data for can of gas (2x2 tiles)
; RLE nametable replacement triggered by setState08 when picked up
.PATCH 06:B01D ; 1B02D
  .data $02, $01 ; row 0: repeat tile $01 (blank background) x2
  .data $02, $64 ; row 1: repeat tile $64 (shelf background) x2
  .data $00      ; attribute data

; water faucet handle shrink and shift hitbox from 2x2 to 1x1 so it doesn't overlap
.PATCH 06:B227 ; 1B237
  .data $0D             ; x position
  .data $0A             ; y position + parent state
  .data $01             ; width
  .data $00             ; parent
  .data $0D             ; walk to x
  .data PREP_ON | $0C   ; preposition + walk to y
  .data ($01 << 3) | %001 ; height + actor facing dir

.PATCH 06:B36D ; 1B37D
; object can of gas
object_gas_can:
               ; size in bytes of object
.data end_object_gas_can - object_gas_can
.data $00, $00 ; unknown
               ; object number
.data OBJ_GASCAN_ID
.data $00      ; unknown
.data $0C      ; x position
.data $08      ; y position + parent state
.data $02      ; width
.data $00      ; parent
.data $0D      ; walk to x
.data PREP_IN | $0C ; preposition + walk to y
               ; height + actor facing dir (0xHHHHHDDD)
.data ($02 << 3) | %011
               ; offset to object name
.data <(gas_can_name - object_gas_can)
               ; object script offsets
.data VERB_USE,  <(gas_can_use  - object_gas_can)
.data VERB_READ, <(gas_can_read - object_gas_can)
.data VERB_GET,  <(gas_can_get  - object_gas_can)
.data END_VERBS
               ; object name
gas_can_name:
.data "can of gas", END_STRING
.data $00

gas_can_read:
.data ACTOR_SAY, "For chainsaw use only!", END_STRING, END_SCRIPT

gas_can_get:
.data PICKUP_OBJECT, VAR_ACTIVE_OBJECT1, END_SCRIPT

gas_can_use:
.data DO_SENTENCE, VERB_USE, VAR_ACTIVE_OBJECT2, VAR_ACTIVE_OBJECT1, $00, END_SCRIPT

end_object_gas_can:

; zero out unused remainder of replaced garage door objects ($1B3C1..$1B450)
.dsb $90, $00

; garage room decompressed nametable
; place 2x2 gas can tiles $F0-$F3 at (x=$0C, y=$08)
.PATCH 01:AE0C ; 06E1C
  .data $F0, $F1, $01 ; top row of gas can + clear adjacent tile at x=$0E

.PATCH 01:AE28 ; 06E38
  .data $F2, $F3      ; bottom row of gas can

; attribute palette update
.PATCH 01:AEF3 ; 06F03 ($6EF0 + $13)
  .data $0C, $DF

; initial object state ($2CA21 + OBJ_GASCAN_ID = $2CB03)
; $1F = present in room / unowned + interactable (state01)
.PATCH $2CB03
  .data $1F

; garage tileset ($08 at $493D0): 2bpp CHR graphics for tiles $F0-$F3 (64 bytes)
.PATCH 12:9CA0 ; 49CB0
.incbin "gas_can.chr"
