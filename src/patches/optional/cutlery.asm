; Kitchen cleaver / cutlery graphics & priority shuffle (Room $07)

; Swap obj[2] (flashlight) <-> obj[18] (very dull knives) so knives sit ahead of obj[3] (blood)
; without touching obj[3] or obj[16] (chainsaw)
.PATCH 05:AD08 ; 16D18 (img[2] -> very dull knives $03FA)
  .data $FA, $03

.PATCH 05:AD28 ; 16D38 (img[18] -> flashlight $0363)
  .data $63, $03

.PATCH 05:AD30 ; 16D40 (obj[2] -> very dull knives $0736)
  .data $36, $07

.PATCH 05:AD50 ; 16D60 (obj[18] -> flashlight $0480)
  .data $80, $04

; Kitchen decompressed nametable (layout entry $07 at $053D0, width 60)
; place cleaver blade tile $C1 at (x=22, y=9)
.PATCH 01:95F2 ; 05602
  .data $C1

; Kitchen tileset ($07 at $489F0): 2bpp CHR updates for cleaver / knives rack
.PATCH 12:8AE7 ; 48AF7 (tile $72)
  .data $66, $00, $44, $00, $00, $00, $00, $00, $00

.PATCH 12:8B4E ; 48B5E (tiles $78-$79)
  .data $7E, $7E, $FF, $00, $FF, $99, $BB, $22, $22, $22, $FF, $FF, $00, $66, $66, $66
  .data $66, $66

.PATCH 12:8C00 ; 48C10 (tile $84)
  .data $22, $22, $22, $22, $20, $20, $00, $00, $66, $66, $62, $62

.PATCH 12:8FD0 ; 48FE0 (tile $C1, cleaver blade)
  .data $FE, $FE, $FE, $FE, $FE, $00, $00, $00, $7E, $7E, $7E, $7A, $7E, $00
