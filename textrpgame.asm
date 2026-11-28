;
; rpg_input.asm
; Desc : Mini RPG skeleton.
;   - Timer1 CTC gives a 10 ms tick that (a) drives the HP/MP LEDs and (b) counts down
;     the button debounce locks.
;   - INT0 (D2) = NEXT button, INT1 (D3) = SELECT button. Their ISRs only set a flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs        : A0 (PC0) = HP,  A1 (PC1) = MP
;   Buttons     : D2 (PD2) = NEXT, D3 (PD3) = SELECT   (each wired between pin and GND)
;   LCD D4-D7   : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;-------------------------------------------------------------------------------------------------

;
; rpg_input.asm
; Desc : Mini RPG skeleton.
;   - Timer1 CTC gives a 10 ms tick that (a) drives the HP/MP LEDs and (b) counts down
;     the button debounce locks.
;   - INT0 (D2) = NEXT button, INT1 (D3) = SELECT button. Their ISRs only set a flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs        : A0 (PC0) = HP,  A1 (PC1) = MP
;   Buttons     : D2 (PD2) = NEXT, D3 (PD3) = SELECT   (each wired between pin and GND)
;   LCD D4-D7   : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;-------------------------------------------------------------------------------------------------

;
; rpg_input.asm
; Desc : Mini RPG skeleton.
;   - Timer1 CTC gives a 10 ms tick that (a) drives the HP/MP LEDs and (b) counts down
;     the button debounce locks.
;   - INT0 (D2) = NEXT button, INT1 (D3) = SELECT button. Their ISRs only set a flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs        : A0 (PC0) = HP,  A1 (PC1) = MP
;   Buttons     : D2 (PD2) = NEXT, D3 (PD3) = SELECT   (each wired between pin and GND)
;   LCD D4-D7   : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;-------------------------------------------------------------------------------------------------

;
; rpg_input.asm
; Desc : Mini RPG skeleton.
;   - Timer1 CTC gives a 10 ms tick that (a) drives the HP/MP LEDs and (b) counts down
;     the button debounce locks.
;   - INT0 (D2) = NEXT button, INT1 (D3) = SELECT button. Their ISRs only set a flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs        : A0 (PC0) = HP,  A1 (PC1) = MP
;   Buttons     : D2 (PD2) = NEXT, D3 (PD3) = SELECT   (each wired between pin and GND)
;   LCD D4-D7   : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;-------------------------------------------------------------------------------------------------

;
; rpg_input.asm
; Desc : Mini RPG skeleton.
;   - Timer1 CTC gives a 10 ms tick that (a) drives the HP/MP LEDs and (b) counts down
;     the button debounce locks.
;   - INT0 (D2) = NEXT button, INT1 (D3) = SELECT button. Their ISRs only set a flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs        : A0 (PC0) = HP,  A1 (PC1) = MP
;   Buttons     : D2 (PD2) = NEXT, D3 (PD3) = SELECT   (each wired between pin and GND)
;   LCD D4-D7   : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;-------------------------------------------------------------------------------------------------

;
; rpg_input.asm
; Desc : Mini RPG skeleton.
;   - Timer1 CTC gives a 10 ms tick that (a) drives the HP/MP LEDs and (b) counts down
;     the button debounce locks.
;   - INT0 (D2) = NEXT button, INT1 (D3) = SELECT button. Their ISRs only set a flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs        : A0 (PC0) = HP,  A1 (PC1) = MP
;   Buttons     : D2 (PD2) = NEXT, D3 (PD3) = SELECT   (each wired between pin and GND)
;   LCD D4-D7   : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;-------------------------------------------------------------------------------------------------

;
; rpg_input.asm
; Desc : Mini RPG skeleton.
;   - Timer1 CTC gives a 10 ms tick that (a) drives the HP/MP LEDs and (b) counts down
;     the button debounce locks.
;   - INT0 (D2) = NEXT button, INT1 (D3) = SELECT button. Their ISRs only set a flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs        : A0 (PC0) = HP,  A1 (PC1) = MP
;   Buttons     : D2 (PD2) = NEXT, D3 (PD3) = SELECT   (each wired between pin and GND)
;   LCD D4-D7   : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;-------------------------------------------------------------------------------------------------
;
; rpg_keypad_test.asm
; Desc : STANDALONE keypad test (4x4 membrane keypad). Shows which key is pressed and its index.
;   Timer1 ticks every 10 ms; the keypad is scanned inside that interrupt. A key counts only
;   when two scans in a row (20 ms) agree, which is the debounce.
;
; Wiring:
;   keypad pins 1-4 (rows)     -> D4-D7  (PD4-PD7, inputs with pull-ups)
;   keypad pins 5-8 (columns)  -> A2-A5  (PC2-PC5, outputs)
;   LCD                        -> as before (D8-D13)
;-------------------------------------------------------------------------------------------------
;
; rpg_keypad.asm
; Desc : Mini RPG with a 4x4 membrane keypad as the input device.
;   - Timer1 CTC gives a 10 ms tick. Inside that interrupt we (a) drive the HP/MP LEDs and
;     (b) scan the keypad, debounce it, and turn "D" into a NEXT flag and "*" into a SELECT flag.
;   - The main loop reads the flags and runs a handler chosen by the current STATE.
;   - LCD1602 in 4-bit mode shows the current screen.
;
; Pins:
;   LEDs          : A0 (PC0) = HP,  A1 (PC1) = MP
;   Keypad rows   : keypad pins 1-4 -> D4-D7 (PD4-PD7, inputs with pull-ups)
;   Keypad columns: keypad pins 5-8 -> A2-A5 (PC2-PC5, outputs)
;   LCD D4-D7     : D8-D11 (PB0-PB3),  RS = D12 (PB4),  E = D13 (PB5),  RW = GND
;   Free          : D2, D3 (D3 is reserved for the buzzer)
;-------------------------------------------------------------------------------------------------

.equ LCD_RS = PB4
.equ LCD_E  = PB5

; ---- game states ----
.equ STATE_TITLE    = 0
.equ STATE_BATTLE   = 1        ; main battle menu: Attack / Magic / Item / Defend
.equ STATE_SPELL    = 2        ; spell submenu:    Fireball / Heal / Back
.equ STATE_GAMEOVER = 3
.equ STATE_MESSAGE  = 4        ; two lines of text, waits for SELECT, then goes to next_state
.equ STATE_ENEMY    = 5        ; not a screen: "next_state = ENEMY" means the enemy acts right now
.equ STATE_ITEM     = 6        ; item submenu: HP Potion / MP Potion / Back
.equ STATE_STAGE    = 7        ; the option menu of an ENCOUNTER or PUZZLE stage
.equ STATE_REWARD   = 8        ; not a screen: "next_state = REWARD" means give the stage's reward now
.equ STATE_NEXTSTAGE = 9       ; not a screen: "next_state = NEXTSTAGE" means move on to the next stage

; ---- stage types (first byte of every stage record) ----
.equ STAGE_ENCOUNTER = 0       ; intro, then Attack / Sneak past / Surroundings
.equ STAGE_PUZZLE    = 1       ; intro, then Use force / Use finesse / Leave
.equ STAGE_STORY     = 2       ; just a text page, then on to the next stage
.equ STAGE_END       = 3       ; the ending text, then back to the title

; ---- reward types (second byte of every stage record) ----
.equ REWARD_NONE      = 0
.equ REWARD_HP_POTION = 1      ; amount = how many potions
.equ REWARD_MP_POTION = 2
.equ REWARD_ATK       = 3      ; amount = how much attack goes up
.equ REWARD_DEF       = 4
.equ REWARD_MATK      = 5

; ---- keypad ----
; A key's number is row*4 + column, counting from the top-left key as 0.
; On the standard layout (1 2 3 A / 4 5 6 B / 7 8 9 C / * 0 # D) that makes "*" = 12 and "D" = 15.
.equ NOKEY    = 0xFF           ; "no key pressed" marker (real keys are 0-15)
.equ KEY_NEXT = 15             ; the key that moves the cursor:  "D"
.equ KEY_SEL  = 12             ; the key that confirms:          "*"

; ---- spell costs ----
.equ HEAL_COST     = 8         ; MP spent when casting Heal
.equ FIREBALL_COST = 10        ; MP spent when casting Fireball

; ---- starting player stats ----
.equ START_ATK  = 10           ; physical attack
.equ START_MATK = 12           ; magic attack
.equ START_DEF  = 4            ; physical defense

; ---- items ----
.equ POTION_HP      = 40       ; HP restored by an HP Potion
.equ POTION_MP      = 30       ; MP restored by an MP Potion
.equ START_POTIONS  = 2        ; how many of each potion the player starts with (keep it 0-9)

.dseg
hp:        .byte 1             ; player HP (0-100)
mp:        .byte 1             ; player MP (0-100)
hp_cnt:    .byte 1             ; tick counter for HP LED
mp_cnt:    .byte 1             ; tick counter for MP LED
state:     .byte 1             ; which screen we are on (STATE_*)
cursor:    .byte 1             ; highlighted menu entry
btn_next:  .byte 1             ; set to 1 by the keypad scan (timer ISR), cleared by the main loop
btn_sel:   .byte 1             ; same, for SELECT
key_prev:  .byte 1             ; the keypad reading from the previous tick
key_stable: .byte 1            ; the last reading confirmed by two ticks in a row
msg_ptr_l: .byte 1             ; address (in flash) of the message to show, low byte
msg_ptr_h: .byte 1             ; ... high byte
next_state: .byte 1            ; the state to enter when SELECT dismisses the message
p_atk:     .byte 1             ; player physical attack
p_matk:    .byte 1             ; player magic attack
p_def:     .byte 1             ; player physical defense
defending: .byte 1             ; 1 = Defend was chosen: the next enemy attack faces DEF x 1.5
hp_potions: .byte 1            ; HP Potions left
mp_potions: .byte 1            ; MP Potions left
stage:     .byte 1             ; which stage we are on (0 = first entry in stage_table)
stage_ptr_l: .byte 1           ; where the current stage's record is in flash (byte address)
stage_ptr_h: .byte 1
enemy_hp:  .byte 1             ; current enemy HP
e_atk:     .byte 1             ; enemy attack (used once the enemy gets its turn)
e_def:     .byte 1             ; enemy physical defense
e_mdef:    .byte 1             ; enemy magic defense
enemy_ptr_l: .byte 1           ; where the current enemy's record is in flash (for its name)
enemy_ptr_h: .byte 1
.cseg

; Vector table
.org 0x0000
          jmp       main
.org OC1Aaddr
          jmp       t1_ctc_isr
.org INT_VECTORS_SIZE

;-------------------------------------------------------------------------------------------------
main:
          ldi       r16,high(RAMEND)
          out       SPH,r16
          ldi       r16,low(RAMEND)
          out       SPL,r16

          ; LEDs on PC0 (HP) and PC1 (MP)
          sbi       DDRC,DDC0
          sbi       DDRC,DDC1

          ; keypad rows: PD4-PD7 as inputs with pull-ups (PD0-PD3 left as they are)
          in        r16,DDRD
          andi      r16,0x0F
          out       DDRD,r16
          in        r16,PORTD
          ori       r16,0xF0
          out       PORTD,r16

          ; keypad columns: PC2-PC5 as outputs, all high to start (PC0/PC1 are the LEDs: untouched)
          in        r16,DDRC
          ori       r16,0x3C
          out       DDRC,r16
          in        r16,PORTC
          ori       r16,0x3C
          out       PORTC,r16

          ; SRAM is NOT zeroed at power-up, so clear everything we rely on
          clr       r16
          sts       btn_next,r16
          sts       btn_sel,r16
          ldi       r16,NOKEY           ; the keypad starts out with "no key pressed"
          sts       key_prev,r16
          sts       key_stable,r16
          rcall     reset_game
          ldi       r16,STATE_TITLE
          sts       state,r16

          call      t1_init
          rcall     lcd_init
          rcall     draw_screen         ; show the title screen

          sei

main_loop:
          ; ---- NEXT pressed? ----
          lds       r16,btn_next
          tst       r16
          breq      ml_check_sel
          clr       r16
          sts       btn_next,r16        ; consume the press
          rcall     on_next
ml_check_sel:
          ; ---- SELECT pressed? ----
          lds       r16,btn_sel
          tst       r16
          breq      main_loop
          clr       r16
          sts       btn_sel,r16
          rcall     on_select
          rjmp      main_loop

;-------------------------------------------------------------------------------------------------
; reset_game: start-of-game values (used at power-up and when restarting)
reset_game:
          ldi       r16,100
          sts       hp,r16
          sts       mp,r16
          ldi       r16,START_ATK
          sts       p_atk,r16
          ldi       r16,START_MATK
          sts       p_matk,r16
          ldi       r16,START_DEF
          sts       p_def,r16
          ldi       r16,START_POTIONS
          sts       hp_potions,r16
          sts       mp_potions,r16
          clr       r16
          sts       hp_cnt,r16
          sts       mp_cnt,r16
          sts       cursor,r16
          sts       defending,r16
          sts       stage,r16           ; back to the first stage
          ret

;-------------------------------------------------------------------------------------------------
t1_init:
          clr       r16
          sts       TCNT1H,r16
          sts       TCNT1L,r16

          ldi       r16,high(2499)                ; 16 MHz / 64 / 2500 = 100 Hz (10 ms)
          sts       OCR1AH,r16
          ldi       r16,low(2499)
          sts       OCR1AL,r16

          clr       r16
          sts       TCCR1A,r16
          ldi       r16,(1<<WGM12)|(1<<CS11)|(1<<CS10)   ; CTC, clk/64
          sts       TCCR1B,r16

          ldi       r16,(1<<OCIE1A)
          sts       TIMSK1,r16
          ret

;-------------------------------------------------------------------------------------------------
; Timer1 tick (every 10 ms): drives the LEDs and counts down the debounce locks
t1_ctc_isr:
          push      r16
          in        r16,SREG
          push      r16
          push      r17

          ; ---- HP LED (PC0) ----
          lds       r16,hp
          cpi       r16,100
          brsh      hp_full
          tst       r16
          breq      hp_dead
          cpi       r16,5
          brsh      hp_ok
          ldi       r16,5
hp_ok:
          lds       r17,hp_cnt
          inc       r17
          cp        r17,r16
          brlo      hp_store
          clr       r17
          sbi       PINC,PINC0
          rjmp      hp_store
hp_full:
          sbi       PORTC,PC0
          clr       r17
          rjmp      hp_store
hp_dead:
          cbi       PORTC,PC0
          clr       r17
hp_store:
          sts       hp_cnt,r17

          ; ---- MP LED (PC1) ----
          lds       r16,mp
          cpi       r16,100
          brsh      mp_full
          tst       r16
          breq      mp_dead
          cpi       r16,5
          brsh      mp_ok
          ldi       r16,5
mp_ok:
          lds       r17,mp_cnt
          inc       r17
          cp        r17,r16
          brlo      mp_store
          clr       r17
          sbi       PINC,PINC1
          rjmp      mp_store
mp_full:
          sbi       PORTC,PC1
          clr       r17
          rjmp      mp_store
mp_dead:
          cbi       PORTC,PC1
          clr       r17
mp_store:
          sts       mp_cnt,r17

          ; ---- keypad: scan, debounce, and turn a key press into a NEXT or SELECT flag ----
          rcall     keypad_scan         ; r16 = key number now, or NOKEY
          lds       r17,key_prev
          sts       key_prev,r16        ; remember it for the next tick
          cp        r16,r17
          brne      kp_done             ; the reading changed since last tick: not stable yet
          lds       r17,key_stable
          cp        r16,r17
          breq      kp_done             ; same as the confirmed state: nothing new
          sts       key_stable,r16      ; two ticks in a row agree (20 ms): accept the new state
          cpi       r16,KEY_NEXT
          brne      kp_not_next
          ldi       r17,1
          sts       btn_next,r17        ; "D" pressed: NEXT
          rjmp      kp_done
kp_not_next:
          cpi       r16,KEY_SEL
          brne      kp_done             ; any other key, or a release, does nothing
          ldi       r17,1
          sts       btn_sel,r17         ; "*" pressed: SELECT
kp_done:

          pop       r17
          pop       r16
          out       SREG,r16
          pop       r16
          reti

;-------------------------------------------------------------------------------------------------
; keypad_scan: scan the 4x4 keypad.
;   returns r16 = key number (row*4 + column, 0-15), or NOKEY if nothing is pressed.
; Each column line is pulled LOW in turn. A pressed key connects its row line (which is pulled
; up, so it normally reads high) to that low column, so the row reads LOW.
; Only PC2-PC5 are changed, so the HP/MP LEDs on PC0/PC1 are left alone.
; Called from the timer ISR, so it never runs at the same time as the LED code.
keypad_scan:
          push      r17
          push      r18
          push      r19
          clr       r18                 ; r18 = column number 0-3
          ldi       r19,0xFB            ; r19 = mask with a 0 in this column's bit (PC2 first)
ks_col:
          in        r17,PORTC
          ori       r17,0x3C            ; all four columns high...
          and       r17,r19             ; ...then pull this column's bit low
          out       PORTC,r17
          ldi       r17,60              ; wait about 11 us for the lines to settle
ks_wait:
          dec       r17
          brne      ks_wait
          in        r17,PIND
          swap      r17                 ; the row pins (PD4-PD7) are now the low nibble
          andi      r17,0x0F
          cpi       r17,0x0F
          brne      ks_found            ; some row reads low: a key is down in this column
          sec
          rol       r19                 ; next column: move the 0 bit one place to the left
          inc       r18
          cpi       r18,4
          brne      ks_col
          ldi       r16,NOKEY           ; all four columns checked: nothing is pressed
          rjmp      ks_done
ks_found:
          clr       r16                 ; r16 = row number
ks_row:
          lsr       r17                 ; shift the lowest row bit into carry
          brcc      ks_row_found        ; carry clear = this row is the low one
          inc       r16
          rjmp      ks_row
ks_row_found:
          lsl       r16
          lsl       r16                 ; row * 4
          add       r16,r18             ; + column
ks_done:
          in        r17,PORTC
          ori       r17,0x3C            ; leave all columns high again
          out       PORTC,r17
          pop       r19
          pop       r18
          pop       r17
          ret

;=================================================================================================
; STATE HANDLERS
;=================================================================================================

; on_next: NEXT was pressed. In the menus it moves the cursor, wrapping at the menu length.
on_next:
          lds       r16,state
          cpi       r16,STATE_BATTLE
          brne      on1
          ldi       r17,4               ; battle menu has 4 entries
          rjmp      next_cycle
on1:
          cpi       r16,STATE_SPELL
          breq      next_three
          cpi       r16,STATE_ITEM
          breq      next_three
          cpi       r16,STATE_STAGE
          brne      next_ignore
next_three:
          ldi       r17,3               ; the spell and item menus both have 3 entries
next_cycle:
          lds       r16,cursor
          inc       r16
          cp        r16,r17
          brlo      nc_store
          clr       r16                 ; wrap back to the first entry
nc_store:
          sts       cursor,r16
          rcall     draw_screen
next_ignore:
          ret                           ; TITLE and GAMEOVER ignore NEXT

; on_select: SELECT was pressed. What it means depends on the current state.
on_select:
          lds       r16,state
          cpi       r16,STATE_TITLE
          brne      os1
          rjmp      sel_title
os1:
          cpi       r16,STATE_BATTLE
          brne      os2
          rjmp      sel_battle
os2:
          cpi       r16,STATE_SPELL
          brne      os3
          rjmp      sel_spell
os3:
          cpi       r16,STATE_MESSAGE
          brne      os4
          rjmp      sel_message
os4:
          cpi       r16,STATE_ITEM
          brne      os5
          rjmp      sel_item
os5:
          cpi       r16,STATE_STAGE
          brne      os6
          rjmp      sel_stage
os6:
          rjmp      sel_gameover        ; GAMEOVER: back to the title screen

; ---- TITLE: start a new game, beginning with an intro message ----
sel_title:
          rcall     reset_game
          rjmp      stage_enter         ; stage 0 is the opening story page

; ---- GAMEOVER: back to the title screen ----
sel_gameover:
          ldi       r16,STATE_TITLE
          sts       state,r16
          rcall     draw_screen
          ret

; ---- MESSAGE: SELECT dismisses it and moves on to whatever state was queued ----
sel_message:
          clr       r17
          sts       cursor,r17
          lds       r16,next_state
          cpi       r16,STATE_ENEMY
          brne      sm_chk_reward
          rjmp      enemy_turn          ; ENEMY has no screen of its own: the enemy just acts now
sm_chk_reward:
          cpi       r16,STATE_REWARD
          brne      sm_chk_next
          rjmp      give_reward         ; likewise: hand out the stage's reward
sm_chk_next:
          cpi       r16,STATE_NEXTSTAGE
          brne      sm_normal
          rjmp      stage_advance       ; likewise: move on to the next stage
sm_normal:
          sts       state,r16
          rcall     draw_screen
          ret

; show_message: Z = byte address of a message (two 16-byte lines), r16 = state to go to afterwards
show_message:
          sts       msg_ptr_l,ZL
          sts       msg_ptr_h,ZH
          sts       next_state,r16
          ldi       r16,STATE_MESSAGE
          sts       state,r16
          rcall     draw_screen
          ret

; ---- BATTLE menu: 0 Attack, 1 Magic, 2 Item, 3 Defend ----
; TEMPORARY effects so we can watch the LEDs react. Real combat replaces these later.
sel_battle:
          lds       r16,cursor
          cpi       r16,0
          breq      sb_attack
          cpi       r16,1
          brne      sb_not_magic
          rjmp      sb_magic            ; rjmp reaches farther than a conditional branch
sb_not_magic:
          cpi       r16,3
          breq      sb_defend
          rjmp      sb_item             ; cursor 2 = Item: open the item submenu

sb_attack:
          lds       r16,p_atk           ; damage = max(player ATK - enemy DEF, 1)
          lds       r17,e_def
          rcall     calc_dmg
          rcall     damage_enemy        ; Z flag set = the enemy is now at 0 HP
          brne      sb_enemy            ; still alive: the enemy takes its turn
          rjmp      enemy_defeated      ; decision based on stored state: enemy HP == 0
sb_enemy:
          rjmp      enemy_turn

sb_defend:
          ldi       r16,1
          sts       defending,r16       ; the next enemy attack faces DEF x 1.5
          rjmp      enemy_turn

; player_died: show the "You died..." message, then the GAME OVER screen.
; Reusable: the enemy's attack will call this too once combat exists.
player_died:
          ldi       ZH,high(msg_died<<1)
          ldi       ZL,low(msg_died<<1)
          ldi       r16,STATE_GAMEOVER  ; state to enter after the message
          rcall     show_message
          ret

; enemy_defeated: show the victory message, then give the stage's reward and move on.
enemy_defeated:
          ldi       ZH,high(msg_victory<<1)
          ldi       ZL,low(msg_victory<<1)
          ldi       r16,STATE_REWARD    ; after the message: reward, then the next stage
          rcall     show_message
          ret

;-------------------------------------------------------------------------------------------------
; COMBAT HELPERS
;-------------------------------------------------------------------------------------------------
; calc_dmg: r16 = attack stat, r17 = defense stat  ->  r16 = max(attack - defense, 1)
; The minimum of 1 means a strong defense can never make an attack do nothing,
; and it also stops the subtraction from wrapping around to a huge number.
calc_dmg:
          sub       r16,r17
          brcs      cd_min              ; carry set = defense was bigger (went negative)
          brne      cd_done             ; result is above zero: keep it
cd_min:
          ldi       r16,1
cd_done:
          ret

; damage_enemy: r16 = damage. Subtracts it from enemy_hp, clamped at 0.
; On return the Z flag is SET if the enemy is dead (HP == 0), so callers can branch on it.
damage_enemy:
          lds       r17,enemy_hp
          sub       r17,r16
          brcc      de_store            ; no borrow: result is valid
          clr       r17                 ; would go below zero: clamp at 0
de_store:
          sts       enemy_hp,r17
          tst       r17                 ; sets Z if enemy_hp is 0
          ret

; load_enemy: Z = byte address of an enemy record in flash.
; Copies its four stat bytes (HP, ATK, DEF, MDEF) into SRAM and remembers where the
; record lives so the screen can print its name later.
load_enemy:
          sts       enemy_ptr_l,ZL
          sts       enemy_ptr_h,ZH
          lpm       r16,Z+
          sts       enemy_hp,r16
          lpm       r16,Z+
          sts       e_atk,r16
          lpm       r16,Z+
          sts       e_def,r16
          lpm       r16,Z+
          sts       e_mdef,r16
          ret

; enemy_turn: the enemy attacks the player.
;   damage = max(enemy ATK - player DEF, 1)
;   If the player chose Defend, the DEF used is DEF + DEF/2 (x1.5), which needs no multiply:
;   one shift right halves it and one add puts it back on top.
; Then: if HP reached 0 the player dies, otherwise a message tells the player what happened
; (the exact HP is hidden on purpose: the LED blink rate is the only gauge).
enemy_turn:
          lds       r17,p_def
          lds       r19,defending       ; r19 remembers whether we were defending (for the message)
          tst       r19
          breq      et_calc
          mov       r16,r17
          lsr       r16                 ; DEF / 2
          add       r17,r16             ; DEF + DEF/2
et_calc:
          clr       r16
          sts       defending,r16       ; Defend only lasts for one enemy attack
          lds       r16,e_atk
          rcall     calc_dmg            ; r16 = max(enemy ATK - DEF, 1)
          lds       r17,hp
          sub       r17,r16
          brcc      et_store            ; no borrow: result is valid
          clr       r17                 ; would go below zero: clamp at 0
et_store:
          sts       hp,r17
          tst       r17
          brne      et_alive
          rjmp      player_died         ; decision based on stored state: HP == 0
et_alive:
          ldi       ZH,high(msg_hit<<1)
          ldi       ZL,low(msg_hit<<1)
          tst       r19
          breq      et_show
          ldi       ZH,high(msg_guard<<1)
          ldi       ZL,low(msg_guard<<1)
et_show:
          ldi       r16,STATE_BATTLE    ; after the message, back to the battle menu
          rcall     show_message
          ret

sb_item:
          ldi       r16,STATE_ITEM      ; open the item submenu
          sts       state,r16
          clr       r16
          sts       cursor,r16
          rcall     draw_screen
          ret

sb_magic:
          ldi       r16,STATE_SPELL     ; open the submenu
          sts       state,r16
          clr       r16
          sts       cursor,r16
          rcall     draw_screen
          ret

; ---- SPELL menu: 0 Fireball, 1 Heal, 2 Back ----
sel_spell:
          lds       r16,cursor
          cpi       r16,0
          brne      ss1
          lds       r16,mp              ; Fireball: is there enough MP?
          cpi       r16,FIREBALL_COST
          brlo      ss_fizzle           ; not enough: the turn is wasted
          subi      r16,FIREBALL_COST   ; pay the cost
          sts       mp,r16
          lds       r16,p_matk          ; damage = max(player MATK - enemy MDEF, 1)
          lds       r17,e_mdef
          rcall     calc_dmg
          rcall     damage_enemy
          brne      ss_enemy            ; enemy still alive: it takes its turn
          rjmp      enemy_defeated
ss1:
          cpi       r16,1
          brne      ss_back             ; cursor 2 = Back
          lds       r16,mp              ; Heal costs MP: is there enough?
          cpi       r16,HEAL_COST
          brlo      ss_fizzle           ; not enough: the turn is wasted
          subi      r16,HEAL_COST       ; pay the cost
          sts       mp,r16
          lds       r16,hp              ; TEMP Heal: HP += 20, capped at 100
          subi      r16,-20
          cpi       r16,100
          brlo      ss_heal_store
          ldi       r16,100
ss_heal_store:
          sts       hp,r16
ss_enemy:
          rjmp      enemy_turn          ; a successful spell uses up the turn
ss_back:
          ldi       r16,STATE_BATTLE    ; every spell-menu choice returns to the battle menu
          sts       state,r16
          clr       r16
          sts       cursor,r16
          rcall     draw_screen
          ret
ss_fizzle:
          ; Not enough MP: the spell fails and the turn is wasted. Show a message, then
          ; return to the battle menu (later, the enemy will get its turn at this point).
          ldi       ZH,high(msg_nomp<<1)
          ldi       ZL,low(msg_nomp<<1)
          ldi       r16,STATE_ENEMY     ; after the message, the enemy gets its free turn
          rcall     show_message
          ret

; ---- ITEM menu: 0 HP Potion, 1 MP Potion, 2 Back ----
; The potion counts are shown on the menu, so picking an empty slot is the player's own
; mistake: it shows a message but does NOT use up the turn (unlike a fizzled spell, where
; the MP shortage is hidden). To make it cost the turn, change STATE_ITEM to STATE_ENEMY
; in si_none.
sel_item:
          lds       r16,cursor
          cpi       r16,0
          brne      si1
          ; ---- HP Potion ----
          lds       r16,hp_potions
          tst       r16
          breq      si_none             ; none left
          dec       r16
          sts       hp_potions,r16      ; use one up
          lds       r16,hp
          subi      r16,-POTION_HP      ; HP += POTION_HP, capped at 100
          cpi       r16,100
          brlo      si_hp_store
          ldi       r16,100
si_hp_store:
          sts       hp,r16
          rjmp      si_used
si1:
          cpi       r16,1
          brne      si_back             ; cursor 2 = Back
          ; ---- MP Potion ----
          lds       r16,mp_potions
          tst       r16
          breq      si_none
          dec       r16
          sts       mp_potions,r16
          lds       r16,mp
          subi      r16,-POTION_MP      ; MP += POTION_MP, capped at 100
          cpi       r16,100
          brlo      si_mp_store
          ldi       r16,100
si_mp_store:
          sts       mp,r16
si_used:
          rjmp      enemy_turn          ; using a potion uses up the turn
si_back:
          ldi       r16,STATE_BATTLE    ; back to the battle menu, no turn used
          sts       state,r16
          clr       r16
          sts       cursor,r16
          rcall     draw_screen
          ret
si_none:
          ldi       ZH,high(msg_noitem<<1)
          ldi       ZL,low(msg_noitem<<1)
          ldi       r16,STATE_ITEM      ; after the message, back to the item menu
          rcall     show_message
          ret

;=================================================================================================
; STAGE ENGINE
;
; The story is a list of STAGES stored in flash (see "stage_table" at the bottom of the file).
; `stage` says which entry we are on. Each entry points at a STAGE RECORD, a block of bytes
; with this layout (offsets from the start of the record):
;
;   all types:   +0 type        +1 reward type   +2 reward amount   +3 spare
;                +4,5 intro message (a pointer)
;   ENCOUNTER:   +6,7  enemy (pointer)
;                +8    sneak works? (0/1)        +9  surroundings works? (0/1)
;                +10   enemy HP lost if surroundings works    +11 player HP lost if it fails
;                +12,13 sneak-worked msg   +14,15 sneak-failed msg
;                +16,17 surroundings-worked msg   +18,19 surroundings-failed msg
;   PUZZLE:      +6  force works? (0/1)   +7 finesse works? (0/1)
;                +8  player HP lost when an attempt fails
;                +10,11 force-worked msg   +12,13 force-failed msg
;                +14,15 finesse-worked msg +16,17 finesse-failed msg
;   STORY / END: only the common part (the intro message is the text shown)
;
; A "pointer" is written with .dw label (the assembler stores the label's word address).
;=================================================================================================

; stage_byte: r16 = offset into the current stage record  ->  r16 = the byte stored there
stage_byte:
          lds       ZL,stage_ptr_l
          lds       ZH,stage_ptr_h
          add       ZL,r16
          clr       r16
          adc       ZH,r16
          lpm       r16,Z
          ret

; stage_ptr: r16 = offset of a pointer field in the current stage record
;            ->  Z = the address that pointer holds, as a BYTE address (ready for show_message or LPM)
; (a .dw field holds a WORD address; LPM and our text routines want a byte address, so double it)
stage_ptr:
          lds       ZL,stage_ptr_l
          lds       ZH,stage_ptr_h
          add       ZL,r16
          clr       r16
          adc       ZH,r16
          lpm       r16,Z+              ; low byte of the stored word address
          lpm       r17,Z               ; high byte
          mov       ZL,r16
          mov       ZH,r17
          lsl       ZL                  ; word address * 2 = byte address
          rol       ZH
          ret

; stage_enter: look up stage number `stage`, remember where its record is, and show its intro.
; What happens after the intro depends on the stage type.
stage_enter:
          ldi       ZH,high(stage_table<<1)
          ldi       ZL,low(stage_table<<1)
          lds       r16,stage
          lsl       r16                 ; each table entry is a 2-byte word address
          add       ZL,r16
          clr       r16
          adc       ZH,r16
          lpm       r16,Z+
          lpm       r17,Z
          mov       ZL,r16
          mov       ZH,r17
          lsl       ZL
          rol       ZH                  ; Z = byte address of this stage's record
          sts       stage_ptr_l,ZL
          sts       stage_ptr_h,ZH

          clr       r16                 ; offset 0 = type
          rcall     stage_byte
          mov       r19,r16             ; r19 = stage type
          ldi       r18,STATE_STAGE     ; default: after the intro, show the option menu
          cpi       r19,STAGE_STORY
          brne      se1
          ldi       r18,STATE_REWARD    ; story page: after it, (optional) reward, then next stage
          rjmp      se_go
se1:
          cpi       r19,STAGE_END
          brne      se_go
          ldi       r18,STATE_TITLE     ; the end: back to the title
se_go:
          ldi       r16,4               ; offset 4 = the intro message
          rcall     stage_ptr
          mov       r16,r18             ; r16 = state to enter after the intro
          rcall     show_message
          ret

; stage_advance: move on to the next stage in the table
stage_advance:
          lds       r16,stage
          inc       r16
          sts       stage,r16
          rjmp      stage_enter

; load_stage_enemy: load the enemy named in the current stage record (pointer at offset 6)
load_stage_enemy:
          ldi       r16,6
          rcall     stage_ptr
          rcall     load_enemy
          ret

; start_battle: load the stage's enemy and open the battle menu
start_battle:
          rcall     load_stage_enemy
          ldi       r16,STATE_BATTLE
          sts       state,r16
          clr       r16
          sts       cursor,r16
          rcall     draw_screen
          ret

; hurt_player_min1: r16 = damage. HP -= damage, but never below 1
; (scripted events hurt you; only a real fight can kill you).
hurt_player_min1:
          lds       r17,hp
          sub       r17,r16
          brcs      hp1_min             ; went negative
          brne      hp1_store           ; still above zero
hp1_min:
          ldi       r17,1
hp1_store:
          sts       hp,r17
          ret

; weaken_enemy_min1: r16 = damage. enemy_hp -= damage, but never below 1
weaken_enemy_min1:
          lds       r17,enemy_hp
          sub       r17,r16
          brcs      we_min
          brne      we_store
we_min:
          ldi       r17,1
we_store:
          sts       enemy_hp,r17
          ret

;-------------------------------------------------------------------------------------------------
; sel_stage: SELECT in the stage option menu
sel_stage:
          clr       r16
          rcall     stage_byte          ; r16 = stage type
          cpi       r16,STAGE_PUZZLE
          brne      stg_enc
          rjmp      stg_puzzle

; ---- ENCOUNTER options: 0 Attack, 1 Sneak past, 2 Surroundings ----
stg_enc:
          lds       r16,cursor
          cpi       r16,0
          brne      stg_e1
          rjmp      start_battle        ; Attack: straight into the fight
stg_e1:
          cpi       r16,1
          brne      stg_e_env

          ; Sneak past: the outcome is scripted by the sneak flag (offset 8)
          ldi       r16,8
          rcall     stage_byte
          tst       r16
          breq      stg_sneak_fail
          ldi       r16,12              ; offset 12 = "sneak worked" message
          rcall     stage_ptr
          ldi       r16,STATE_NEXTSTAGE ; fight skipped: move on, no reward
          rcall     show_message
          ret
stg_sneak_fail:
          rcall     load_stage_enemy    ; the fight is on
          ldi       r16,14              ; offset 14 = "sneak failed" message
          rcall     stage_ptr
          ldi       r16,STATE_BATTLE
          rcall     show_message
          ret

stg_e_env:
          ; Surroundings: the outcome is scripted by the surroundings flag (offset 9)
          rcall     load_stage_enemy
          ldi       r16,9
          rcall     stage_byte
          tst       r16
          breq      stg_env_fail
          ldi       r16,10              ; success: the enemy starts with less HP
          rcall     stage_byte
          rcall     weaken_enemy_min1
          ldi       r16,16              ; offset 16 = "surroundings worked" message
          rjmp      stg_env_msg
stg_env_fail:
          ldi       r16,11              ; failure: the player starts the fight hurt
          rcall     stage_byte
          rcall     hurt_player_min1
          ldi       r16,18              ; offset 18 = "surroundings failed" message
stg_env_msg:
          rcall     stage_ptr
          ldi       r16,STATE_BATTLE
          rcall     show_message
          ret

; ---- PUZZLE options: 0 Use force, 1 Use finesse, 2 Leave ----
stg_puzzle:
          lds       r16,cursor
          cpi       r16,2
          brne      stg_p01
          rjmp      stage_advance       ; Leave: just move on
stg_p01:
          mov       r19,r16             ; r19 = 0 (force) or 1 (finesse)
          ldi       r16,6
          add       r16,r19             ; offset 6 + cursor = this option's "works?" flag
          rcall     stage_byte
          tst       r16
          breq      stg_p_fail

          mov       r16,r19             ; it worked: message at 10 + cursor*4, then the reward
          lsl       r16
          lsl       r16
          subi      r16,-10
          rcall     stage_ptr
          ldi       r16,STATE_REWARD
          rcall     show_message
          ret
stg_p_fail:
          ldi       r16,8               ; it failed: lose HP (offset 8)
          rcall     stage_byte
          rcall     hurt_player_min1
          mov       r16,r19             ; message at 12 + cursor*4, then on to the next stage
          lsl       r16
          lsl       r16
          subi      r16,-12
          rcall     stage_ptr
          ldi       r16,STATE_NEXTSTAGE
          rcall     show_message
          ret

;-------------------------------------------------------------------------------------------------
; give_reward: hand out the current stage's reward, tell the player, then move on.
; Reward types add `amount` to one value in SRAM, with a cap so it can never wrap around.
give_reward:
          ldi       r16,1               ; offset 1 = reward type
          rcall     stage_byte
          mov       r19,r16
          ldi       r16,2               ; offset 2 = reward amount
          rcall     stage_byte
          mov       r22,r16             ; r22 = amount
          ldi       r23,99              ; r23 = cap (99 for stats)

          cpi       r19,REWARD_HP_POTION
          brne      gr2
          ldi       ZH,high(hp_potions) ; Z = the SRAM byte to raise
          ldi       ZL,low(hp_potions)
          ldi       r23,9               ; potion counts are shown as one digit
          ldi       r24,low(msg_rw_hpp<<1)
          ldi       r25,high(msg_rw_hpp<<1)
          rjmp      gr_apply
gr2:
          cpi       r19,REWARD_MP_POTION
          brne      gr3
          ldi       ZH,high(mp_potions)
          ldi       ZL,low(mp_potions)
          ldi       r23,9
          ldi       r24,low(msg_rw_mpp<<1)
          ldi       r25,high(msg_rw_mpp<<1)
          rjmp      gr_apply
gr3:
          cpi       r19,REWARD_ATK
          brne      gr4
          ldi       ZH,high(p_atk)
          ldi       ZL,low(p_atk)
          ldi       r24,low(msg_rw_atk<<1)
          ldi       r25,high(msg_rw_atk<<1)
          rjmp      gr_apply
gr4:
          cpi       r19,REWARD_DEF
          brne      gr5
          ldi       ZH,high(p_def)
          ldi       ZL,low(p_def)
          ldi       r24,low(msg_rw_def<<1)
          ldi       r25,high(msg_rw_def<<1)
          rjmp      gr_apply
gr5:
          cpi       r19,REWARD_MATK
          brne      gr_done             ; REWARD_NONE (or an unknown code): nothing to give
          ldi       ZH,high(p_matk)
          ldi       ZL,low(p_matk)
          ldi       r24,low(msg_rw_matk<<1)
          ldi       r25,high(msg_rw_matk<<1)
gr_apply:
          rcall     add_capped          ; raise the value (Z) by r22, capped at r23
          movw      ZL,r24              ; Z = the reward message
          ldi       r16,STATE_NEXTSTAGE
          rcall     show_message
          ret
gr_done:
          rjmp      stage_advance       ; no reward: go straight to the next stage

; add_capped: Z = address of an SRAM byte, r22 = amount to add, r23 = cap
add_capped:
          ld        r16,Z
          add       r16,r22
          brcs      ac_cap              ; carry = the sum wrapped past 255
          cp        r16,r23
          brlo      ac_store            ; below the cap: fine
ac_cap:
          mov       r16,r23             ; at or above the cap: stop at the cap
ac_store:
          st        Z,r16
          ret

;=================================================================================================
; DRAWING
;=================================================================================================
; draw_screen: redraw the whole LCD for the current state and cursor
draw_screen:
          rcall     lcd_clear
          lds       r18,state
          cpi       r18,STATE_MESSAGE
          brne      ds_normal
          rjmp      draw_message        ; MESSAGE has its own drawing (its ret returns to our caller)
ds_normal:

          ; ---------- line 1: depends on the state ----------
          clr       r16
          clr       r17
          rcall     lcd_goto
          cpi       r18,STATE_TITLE
          brne      ds_l1_battle
          ldi       ZH,high(str_title<<1)
          ldi       ZL,low(str_title<<1)
          rjmp      ds_l1_print
ds_l1_battle:
          cpi       r18,STATE_BATTLE
          brne      ds_l1_spell
          rcall     draw_enemy_line     ; enemy name and HP
          rjmp      ds_line2
ds_l1_spell:
          cpi       r18,STATE_SPELL
          brne      ds_l1_item
          ldi       ZH,high(str_spellhdr<<1)
          ldi       ZL,low(str_spellhdr<<1)
          rjmp      ds_l1_print
ds_l1_item:
          cpi       r18,STATE_ITEM
          brne      ds_l1_stage
          ldi       ZH,high(str_itemhdr<<1)
          ldi       ZL,low(str_itemhdr<<1)
          rjmp      ds_l1_print
ds_l1_stage:
          cpi       r18,STATE_STAGE
          brne      ds_l1_over
          ldi       ZH,high(str_whatdo<<1)
          ldi       ZL,low(str_whatdo<<1)
          rjmp      ds_l1_print
ds_l1_over:
          ldi       ZH,high(str_dead<<1)
          ldi       ZL,low(str_dead<<1)
ds_l1_print:
          rcall     lcd_print_p

          ; ---------- line 2: a menu entry, or "Press Select" ----------
ds_line2:
          clr       r16
          ldi       r17,1
          rcall     lcd_goto
          cpi       r18,STATE_BATTLE
          brne      ds_l2_spell
          ldi       ZH,high(tbl_battle<<1)
          ldi       ZL,low(tbl_battle<<1)
          rjmp      ds_l2_menu
ds_l2_spell:
          cpi       r18,STATE_SPELL
          brne      ds_l2_item
          ldi       ZH,high(tbl_spell<<1)
          ldi       ZL,low(tbl_spell<<1)
          rjmp      ds_l2_menu
ds_l2_item:
          cpi       r18,STATE_ITEM
          brne      ds_l2_stage
          ldi       ZH,high(tbl_item<<1)
          ldi       ZL,low(tbl_item<<1)
          rjmp      ds_l2_menu
ds_l2_stage:
          cpi       r18,STATE_STAGE
          brne      ds_l2_press
          clr       r16                 ; offset 0 = the stage type
          rcall     stage_byte
          ldi       ZH,high(tbl_enc<<1) ; default: the encounter options
          ldi       ZL,low(tbl_enc<<1)
          cpi       r16,STAGE_ENCOUNTER
          breq      ds_l2_menu
          ldi       ZH,high(tbl_puz<<1) ; otherwise: the puzzle options
          ldi       ZL,low(tbl_puz<<1)
ds_l2_menu:
          ; every menu entry is exactly 16 bytes, so entry address = table + cursor * 16
          lds       r16,cursor
          swap      r16                 ; swapping nibbles = multiply by 16 (for values 0-15)
          andi      r16,0xF0
          add       ZL,r16
          clr       r16
          adc       ZH,r16
          rjmp      ds_l2_print
ds_l2_press:
          ldi       ZH,high(str_press<<1)
          ldi       ZL,low(str_press<<1)
ds_l2_print:
          rcall     lcd_print_p
          cpi       r18,STATE_ITEM
          breq      ds_item_count       ; the item menu shows how many potions are left
          cpi       r18,STATE_SPELL
          brne      ds_end              ; only the spell and item menus add numbers
          lds       r16,cursor
          cpi       r16,0
          brne      ds_cost_heal
          ldi       r22,FIREBALL_COST
          rjmp      ds_cost_show
ds_cost_heal:
          cpi       r16,1
          brne      ds_end              ; "Back" has no cost
          ldi       r22,HEAL_COST
ds_cost_show:
          ldi       r16,11              ; column 11: the cost fills the last 5 columns (11-15)
          ldi       r17,1
          rcall     lcd_goto
          mov       r16,r22
          rcall     lcd_print_dec2      ; two digits in columns 11-12
          ldi       ZH,high(str_mp<<1)
          ldi       ZL,low(str_mp<<1)
          rcall     lcd_print_p         ; " MP" in columns 13-15
ds_end:
          ret

; ds_item_count: print "x" in column 14 and the potion count (one digit) in column 15
ds_item_count:
          lds       r16,cursor
          cpi       r16,0
          brne      ds_ic_mp
          lds       r22,hp_potions
          rjmp      ds_ic_show
ds_ic_mp:
          cpi       r16,1
          brne      ds_end              ; "Back" shows no count
          lds       r22,mp_potions
ds_ic_show:
          ldi       r16,14
          ldi       r17,1
          rcall     lcd_goto
          ldi       r16,'x'
          rcall     lcd_data
          mov       r16,r22
          ori       r16,0x30            ; a digit 0-9 OR 0x30 = its ASCII character
          rcall     lcd_data
          ret

; draw_enemy_line: top line of the battle screen.
; The enemy's name is on the left and "HP:xx" fills the last 5 columns.
draw_enemy_line:
          lds       ZL,enemy_ptr_l
          lds       ZH,enemy_ptr_h
          adiw      ZL,4                ; skip the 4 stat bytes: the name comes right after
          rcall     lcd_print_p
          ldi       r16,11              ; column 11, top row
          ldi       r17,0
          rcall     lcd_goto
          ldi       ZH,high(str_hp<<1)
          ldi       ZL,low(str_hp<<1)
          rcall     lcd_print_p         ; "HP:" in columns 11-13
          lds       r16,enemy_hp
          rcall     lcd_print_dec2      ; two digits in columns 14-15
          ret

; draw_message: a message is two fixed 16-byte lines stored back to back in flash.
; msg_ptr points at line 1, and line 2 is exactly 16 bytes further on.
draw_message:
          clr       r16
          clr       r17
          rcall     lcd_goto            ; top-left
          lds       ZL,msg_ptr_l
          lds       ZH,msg_ptr_h
          rcall     lcd_print_p

          clr       r16
          ldi       r17,1
          rcall     lcd_goto            ; start of line 2
          lds       ZL,msg_ptr_l
          lds       ZH,msg_ptr_h
          adiw      ZL,16               ; skip over line 1
          rcall     lcd_print_p
          ret

;=================================================================================================
; LCD1602 DRIVER (4-bit mode, write-only)
; These routines clobber r16, r20, r24, r25. They do not touch PORTC/PORTD, so they
; never interfere with the LED timer ISR or the buttons.
;=================================================================================================

; ---- delays (16 MHz) ----------------------------------------------------------------------
; delay_ms: r20 = milliseconds (1-255)
delay_ms:
dms_outer:
          ldi       r24,low(4000)       ; 4000 iterations * 4 cycles = 16000 cycles = 1 ms
          ldi       r25,high(4000)
dms_inner:
          sbiw      r24,1
          brne      dms_inner
          dec       r20
          brne      dms_outer
          ret

; delay_50us: about 47 us (enough for most LCD commands)
delay_50us:
          ldi       r24,250             ; 250 * 3 cycles = 750 cycles
d50_loop:
          dec       r24
          brne      d50_loop
          ret

; ---- low-level -----------------------------------------------------------------------------
; lcd_pulse_e: pulse the Enable pin so the LCD latches what is on D4-D7
lcd_pulse_e:
          sbi       PORTB,LCD_E
          nop
          nop
          nop
          nop
          nop
          nop
          nop
          nop
          cbi       PORTB,LCD_E
          ret

; lcd_nibble: send the LOW 4 bits of r16 on D4-D7 (RS and E left as they are)
lcd_nibble:
          push      r17
          andi      r16,0x0F
          in        r17,PORTB
          andi      r17,0xF0            ; keep RS/E and the unused upper pins, clear data
          or        r17,r16
          out       PORTB,r17
          rcall     lcd_pulse_e
          pop       r17
          ret

; lcd_cmd: r16 = command byte (RS = 0)
lcd_cmd:
          cbi       PORTB,LCD_RS
          rjmp      lcd_send

; lcd_data: r16 = character code (RS = 1)
lcd_data:
          sbi       PORTB,LCD_RS

; lcd_send: send r16 as two nibbles, high nibble first
lcd_send:
          push      r16
          swap      r16                 ; high nibble now in the low 4 bits
          rcall     lcd_nibble
          pop       r16
          rcall     lcd_nibble          ; low nibble
          rcall     delay_50us
          ret

; ---- initialization ------------------------------------------------------------------------
lcd_init:
          ; PB0-PB5 as outputs (PB6/PB7 are the crystal, left alone), all low
          in        r16,DDRB
          ori       r16,0x3F
          out       DDRB,r16
          in        r16,PORTB
          andi      r16,0xC0
          out       PORTB,r16

          ldi       r20,50              ; wait >40 ms after power-up
          rcall     delay_ms

          ; the "wake up" sequence: 0x3, 0x3, 0x3, then 0x2 to switch to 4-bit mode
          ldi       r16,0x03
          rcall     lcd_nibble
          ldi       r20,5
          rcall     delay_ms

          ldi       r16,0x03
          rcall     lcd_nibble
          ldi       r20,1
          rcall     delay_ms

          ldi       r16,0x03
          rcall     lcd_nibble
          ldi       r20,1
          rcall     delay_ms

          ldi       r16,0x02
          rcall     lcd_nibble
          ldi       r20,1
          rcall     delay_ms

          ; from here on, normal two-nibble commands work
          ldi       r16,0x28            ; function set: 4-bit, 2 lines, 5x8 font
          rcall     lcd_cmd
          ldi       r16,0x08            ; display off
          rcall     lcd_cmd
          ldi       r16,0x01            ; clear display
          rcall     lcd_cmd
          ldi       r20,2               ; clear needs ~1.5 ms
          rcall     delay_ms
          ldi       r16,0x06            ; entry mode: move cursor right, no shift
          rcall     lcd_cmd
          ldi       r16,0x0C            ; display on, cursor off
          rcall     lcd_cmd
          ret

;=================================================================================================
; LCD TEXT ENGINE
;=================================================================================================

; lcd_clear: wipe the screen and put the cursor at the top-left
lcd_clear:
          ldi       r16,0x01
          rcall     lcd_cmd
          ldi       r20,2               ; clear needs ~1.5 ms
          rcall     delay_ms
          ret

; lcd_goto: r16 = column (0-15), r17 = row (0 or 1)
lcd_goto:
          tst       r17
          breq      lg_go
          ori       r16,0x40            ; row 1 starts at address 0x40
lg_go:
          ori       r16,0x80            ; "set DDRAM address" command bit
          rcall     lcd_cmd
          ret

; lcd_print_p: print a zero-terminated string stored in FLASH.
; Z (r31:r30) must point to the string as a byte address (label<<1).
lcd_print_p:
lpp_loop:
          lpm       r16,Z+
          tst       r16
          breq      lpp_done            ; zero byte = end of string
          rcall     lcd_data
          rjmp      lpp_loop
lpp_done:
          ret

; lcd_print_dec2: print r16 (0-99) as exactly two characters.
; A leading zero is shown as a space, so 7 prints as " 7" and 10 prints as "10".
; The AVR has no divide, so the tens digit is found by subtracting 10 repeatedly.
lcd_print_dec2:
          push      r19
          push      r21
          mov       r19,r16             ; r19 = the value left over after taking out the tens
          clr       r21                 ; r21 = tens digit
pd_tens:
          cpi       r19,10
          brlo      pd_tens_done
          subi      r19,10
          inc       r21
          rjmp      pd_tens
pd_tens_done:
          ldi       r16,' '
          tst       r21
          breq      pd_tens_print       ; tens digit is 0: print a space instead
          mov       r16,r21
          ori       r16,0x30            ; digit 0-9 OR 0x30 = ASCII '0'-'9'
pd_tens_print:
          rcall     lcd_data
          mov       r16,r19
          ori       r16,0x30
          rcall     lcd_data
          pop       r21
          pop       r19
          ret

;=================================================================================================
; TEXT (lives in flash, never copied to SRAM)
; Single strings end in 0. The menu tables use FIXED 16-byte entries (15 characters + 0)
; so that entry n is at table + n*16. The assembler may warn about padding: that is harmless.
;=================================================================================================
str_title:    .db "Mini RPG",0
str_press:    .db "Press Select",0
str_itemhdr:  .db "Use an item",0
str_whatdo:   .db "What do you do?",0
str_hp:       .db "HP:",0
str_mp:       .db " MP",0
str_spellhdr: .db "Choose a spell",0
str_dead:     .db "GAME OVER",0

tbl_battle:
          .db "> Attack       ",0
          .db "> Magic        ",0
          .db "> Item         ",0
          .db "> Defend       ",0
tbl_spell:
          .db "> Fireball     ",0
          .db "> Heal         ",0
          .db "> Back         ",0
tbl_item:
          .db "> HP Potion    ",0
          .db "> MP Potion    ",0
          .db "> Back         ",0
tbl_enc:
          .db "> Attack       ",0
          .db "> Sneak past   ",0
          .db "> Surroundings ",0
tbl_puz:
          .db "> Use force    ",0
          .db "> Use finesse  ",0
          .db "> Leave        ",0

; ---- messages: two lines of 15 characters + 0 each (32 bytes per message) ----
msg_nomp:
          .db "Not enough MP! ",0
          .db "Turn wasted... ",0
msg_died:
          .db "You died...    ",0
          .db "Your tale ends.",0
msg_victory:
          .db "Victory!       ",0
          .db "Enemy defeated!",0
msg_noitem:
          .db "None left!     ",0
          .db "Turn not used. ",0
msg_hit:
          .db "Enemy attacks! ",0
          .db "You are hit!   ",0
msg_guard:
          .db "Enemy attacks! ",0
          .db "Guard! Less dmg",0

; ---- enemies: 4 stat bytes (HP, ATK, DEF, MDEF) followed by a zero-terminated name ----
enemy_goblin:
          .db 30, 14, 3, 1
          .db "Goblin",0,0

;=================================================================================================
; REWARD MESSAGES (generic: shown after any stage that gives that kind of reward)
;=================================================================================================
msg_rw_hpp:
          .db "You found a    ",0
          .db "HP Potion!     ",0
msg_rw_mpp:
          .db "You found a    ",0
          .db "MP Potion!     ",0
msg_rw_atk:
          .db "Strength grows!",0
          .db "Attack up!     ",0
msg_rw_def:
          .db "Tougher body!  ",0
          .db "Defense up!    ",0
msg_rw_matk:
          .db "Magic surges!  ",0
          .db "Magic up!      ",0

;=================================================================================================
; THE STORY
; Step 1: write the TEXT for a stage (each message = 2 lines, EXACTLY 15 characters each).
; Step 2: write the stage RECORD (the numbers and which messages it uses).
; Step 3: add the record's label to stage_table at the very bottom, in the order you want.
;=================================================================================================

; ---------- stage texts: opening ----------
msg_intro:
          .db "You wake in a  ",0
          .db "dark cave...   ",0

; ---------- stage texts: the locked chest (puzzle) ----------
msg_chest_intro:
          .db "A locked chest ",0
          .db "bars the way.  ",0
msg_chest_force_ok:
          .db "You smash it   ",0
          .db "open!          ",0
msg_chest_force_fail:
          .db "The lock holds.",0
          .db "Ouch! You slip.",0
msg_chest_fin_ok:
          .db "Click! It opens",0
          .db "A bracelet!    ",0
msg_chest_fin_fail:
          .db "The pick snaps.",0
          .db "Still locked.  ",0

; ---------- stage texts: the goblin (encounter) ----------
msg_gob_intro:
          .db "A Goblin blocks",0
          .db "your way!      ",0
msg_gob_sneak_ok:
          .db "You slip past  ",0
          .db "unseen.        ",0
msg_gob_sneak_fail:
          .db "It spots you!  ",0
          .db "Get ready!     ",0
msg_gob_env_ok:
          .db "Rocks hit it!  ",0
          .db "It is weakened.",0
msg_gob_env_fail:
          .db "You trip loudly",0
          .db "and get hurt!  ",0

; ---------- stage texts: the ending ----------
msg_end:
          .db "Your journey   ",0
          .db "has just begun.",0

;=================================================================================================
; STAGE RECORDS (layout is explained in the STAGE ENGINE comment block above)
;=================================================================================================

; STORY: a page of text. Needs only the common part.
rec_opening:
          .db STAGE_STORY, REWARD_NONE      ; +0 type, +1 reward type
          .db 0, 0                          ; +2 reward amount, +3 spare
          .dw msg_intro                     ; +4 the text shown

; PUZZLE: a locked chest. Force fails, finesse works (flip the 0/1 flags to test the others).
rec_chest:
          .db STAGE_PUZZLE, REWARD_MATK     ; +0 type, +1 reward type (given if an attempt works)
          .db 2, 0                          ; +2 reward amount (+2 magic attack), +3 spare
          .dw msg_chest_intro               ; +4  intro text
          .db 0, 1                          ; +6  force works?   +7 finesse works?
          .db 10, 0                         ; +8  HP lost on a failed attempt,  +9 spare
          .dw msg_chest_force_ok            ; +10
          .dw msg_chest_force_fail          ; +12
          .dw msg_chest_fin_ok              ; +14
          .dw msg_chest_fin_fail            ; +16

; ENCOUNTER: a goblin. Sneaking fails, using the surroundings works.
rec_goblin:
          .db STAGE_ENCOUNTER, REWARD_HP_POTION ; +0 type, +1 reward type (given after WINNING the fight)
          .db 1, 0                          ; +2 reward amount (1 potion), +3 spare
          .dw msg_gob_intro                 ; +4  intro text
          .dw enemy_goblin                  ; +6  which enemy fights you
          .db 0, 1                          ; +8  sneak works?   +9 surroundings works?
          .db 10, 15                        ; +10 enemy HP lost if surroundings works, +11 your HP lost if it fails
          .dw msg_gob_sneak_ok              ; +12
          .dw msg_gob_sneak_fail            ; +14
          .dw msg_gob_env_ok                ; +16
          .dw msg_gob_env_fail              ; +18

; END: the ending text, then back to the title.
rec_end:
          .db STAGE_END, REWARD_NONE
          .db 0, 0
          .dw msg_end

;=================================================================================================
; STAGE TABLE: the ORDER the stages are played in. Stage 0 is the first line.
; To reorder, move lines. To add a stage, add its record label. The LAST entry must be a STAGE_END.
;=================================================================================================
stage_table:
          .dw rec_opening                   ; stage 0
          .dw rec_chest                     ; stage 1: puzzle first...
          .dw rec_goblin                    ; stage 2: ...then the encounter
          .dw rec_end                       ; stage 3