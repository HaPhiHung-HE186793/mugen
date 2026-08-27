;===========================================================================

[Command]
name = "FF"
command = F, F
time = 10

[Command]
name = "BB"
command = B, B
time = 10

[Command]
name = "recovery"
command = x+y
time = 1

[Command]
name = "recovery"
command = y+z
time = 1

[Command]
name = "recovery"
command = x+z
time = 1

[Command]
name = "recovery"
command = a+b
time = 1

[Command]
name = "recovery"
command = b+c
time = 1

[Command]
name = "recovery"
command = a+c
time = 1

[Command]
name = "back_x"
command = /$B,x
time = 1

[Command]
name = "back_y"
command = /$B,y
time = 1

[Command]
name = "back_z"
command = /$B,z
time = 1

[Command]
name = "down_x"
command = /$D,x
time = 1

[Command]
name = "down_y"
command = /$D,y
time = 1

[Command]
name = "down_z"
command = /$D,z
time = 1

[Command]
name = "fwd_x"
command = /$F,x
time = 1

[Command]
name = "fwd_y"
command = /$F,y
time = 1

[Command]
name = "fwd_z"
command = /$F,z
time = 1

[Command]
name = "up_x"
command = /$U,x
time = 1

[Command]
name = "up_y"
command = /$U,y
time = 1

[Command]
name = "up_z"
command = /$U,z
time = 1

[Command]
name = "back_a"
command = /$B,a
time = 1

[Command]
name = "back_b"
command = /$B,b
time = 1

[Command]
name = "back_c"
command = /$B,c
time = 1

[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

[Command]
name = "down_c"
command = /$D,c
time = 1

[Command]
name = "fwd_a"
command = /$F,a
time = 1

[Command]
name = "fwd_b"
command = /$F,b
time = 1

[Command]
name = "fwd_c"
command = /$F,c
time = 1

[Command]
name = "up_a"
command = /$U,a
time = 1

[Command]
name = "up_b"
command = /$U,b
time = 1

[Command]
name = "up_c"
command = /$U,c
time = 1

[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "s"
command = s
time = 1

[Command]
name = "fwd"
command = $F
time = 1

[Command]
name = "downfwd"
command = $DF
time = 1

[Command]
name = "down"
command = $D
time = 1

[Command]
name = "downback"
command = $DB
time = 1

[Command]
name = "back"
command = $B
time = 1

[Command]
name = "upback"
command = $UB
time = 1

[Command]
name = "up"
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1

[Command]
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_y"
command = /y
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_a"
command = /a
time = 1

[Command]
name = "hold_b"
command = /b
time = 1

[Command]
name = "hold_c"
command = /c
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

[Command]
name = "holdfwd"
command = /$F
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddown"
command = /$D
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdback"
command = /$B
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdup"
command = /$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1

[Command]
name = "super_jump"
command = ~D, U
time = 5

[command]
name = "super"
command = ~D,DF,F,D,DF,F,a+b
time = 30

[command]
name = "special_1"
command = ~D,DF,F,a
time = 15

[command]
name = "special_2"
command = ~D,DB,B,a
time = 15

[command]
name = "special_3"
command = ~D,DF,F,b
time = 15

[command]
name = "special_4"
command = ~D,DB,B,b
time = 15

[command]
name = "special_5"
command = ~D,DF,F,c
time = 15

[command]
name = "special_6"
command = ~D,DB,B,c
time = 15

;===========================================================================

[Statedef -1]

; Tactical AI layer. These decisions are evaluated before the original
; random move selection, but still leave punishable gaps and consume power.
[State Smart AI, Threat Guard]
type = ChangeState
triggerall = AILevel > 0 && RoundState = 2 && Alive && Ctrl
triggerall = (EnemyNear,MoveType = A && P2BodyDist x <= 120) || EnemyNear,NumProj > 0
trigger1 = Random < (AILevel * 110)
value = Cond(StateType = A,132,130)

[State Smart AI, Close Recovery Punish]
type = ChangeState
triggerall = AILevel > 0 && RoundState = 2 && Alive && Ctrl
triggerall = StateType != A && EnemyNear,MoveType = H && EnemyNear,StateType != L
triggerall = P2BodyDist x = [0,55] && P2BodyDist y = [-35,25]
trigger1 = Random < (AILevel * 110)
value = 300

[State Smart AI, Powered Recovery Punish]
type = ChangeState
triggerall = AILevel > 0 && RoundState = 2 && Alive && Ctrl
triggerall = StateType != A && Power >= 1000
triggerall = EnemyNear,MoveType = H && EnemyNear,StateType != L
triggerall = P2BodyDist x = [45,105] && P2BodyDist y = [-35,25]
trigger1 = Random < (AILevel * 100)/3
value = 1700

[State Smart AI, Anti Air Pursuit]
type = ChangeState
triggerall = AILevel > 0 && RoundState = 2 && Alive && Ctrl
triggerall = StateType != A && EnemyNear,StateType = A
triggerall = P2BodyDist x = [25,190] && P2BodyDist y < -35
trigger1 = Random < (AILevel * 100)/3
value = 45

[State Smart AI, Projectile Punish]
type = ChangeState
triggerall = AILevel > 0 && RoundState = 2 && Alive && Ctrl
triggerall = StateType != A && Power >= 100
triggerall = EnemyNear,NumProj > 0 && P2BodyDist x >= 130
trigger1 = Random < (AILevel * 100)/5
value = 400

[State Smart AI, Knockdown Pressure]
type = ChangeState
triggerall = AILevel > 0 && RoundState = 2 && Alive && Ctrl
triggerall = StateType != A && Power >= 500
triggerall = EnemyNear,StateType = L && P2BodyDist x = [45,180]
trigger1 = Random < (AILevel * 100)/4
value = 750

;---------------------------------------------------------------------------

[State -1]
type = AngleDraw
trigger1 = Vel X != 0 && movetype = H && time > 5 && statetype = A
value = -(atan(Vel Y/Vel X) * (const(size.air.back)*1.5)/PI)

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
triggerall = stateno != 100 && stateno != 105 && statetype != A && statetype != C && movetype != A && movetype != H && (roundstate=2) && (alive) && ctrl
value = 100
trigger1 = !AIlevel && command = "FF"
trigger2 = AILevel && P2BodyDist X > 100 && (EnemyNear,MoveType != A || P2BodyDist X > 220) && Random < (AILevel * 100)

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
triggerall = stateno != 100 && stateno != 105 && statetype != A && statetype != C && movetype != A && movetype != H && (roundstate=2) && (alive) && ctrl
value = 105
trigger1 = !(AIlevel) && (command = "BB")
trigger2 = AILevel && P2BodyDist x < 100 && P2MoveType = A && P2StateType != L && Random < (AILevel * 100)/4

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
trigger1 = AILevel && Random < (AILevel * 110) && RoundState = 2 && Ctrl && (((P2BodyDist x <= 100 && P2MoveType = A)) || Cond(NumEnemy > 0, ((P2BodyDist x <= 100 && EnemyNear,NumHelper && P2MoveType = A) || EnemyNear,NumProj),0))
value = cond(statetype = A,132,130)

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 500
triggerall = power < 3000 &&  statetype = S  && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !(AIlevel) && command = "s"
trigger2 = AILevel && P2BodyDist X > 160 && P2StateType = L && EnemyNear,MoveType != A

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 45
triggerall = statetype != A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "super_jump"
trigger2 = AIlevel && p2bodydist Y > 50

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 110
triggerall = statetype = A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "FF"
trigger2 = (AIlevel) && ((p2bodydist X > 160) && (p2bodydist Y < 30) && random%20=0)

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 115
triggerall = statetype = A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "BB"
trigger2 = (AIlevel) && (P2movetype = A) && (p2bodydist X <= 60) && random%20=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
triggerall = enemy,life <= lifemax/2
value = 3000
triggerall = teammode = single && power >= 3000 && statetype != A && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "super"
trigger2 = AILevel && P2BodyDist X <= 200 && (EnemyNear,MoveType = H || EnemyNear,StateType = L) && Random < (AILevel * 100)/3

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1600
triggerall = power >= 500 && statetype != A && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "special_1"
trigger2 = AIlevel && (p2bodydist X <= 80) && (p2bodydist Y < 20) && P2statetype != L && var(32) = 4 && random%8=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1700
triggerall = power >= 1000 && statetype != A && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "special_2"
trigger2 = AIlevel && (p2bodydist X <= 90) && (p2bodydist Y < 20) && P2statetype != L && var(32) = 4 && random%5=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1800
triggerall = power >= 1000 && statetype != A && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "special_3"
trigger2 = AIlevel && (p2bodydist X <= 40) && (p2bodydist Y < 20) && var(32) = 5 && random%8=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1500
triggerall = power >= 1000 && statetype != A && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "special_4"
trigger2 = AIlevel && (p2bodydist X <= 40) && (p2bodydist Y < 20) && var(32)=2 && random%8=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1200
triggerall = power >= 1000 && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "special_5"
trigger2 = AIlevel && random%300 = 0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1300
triggerall = power >= 1000 && statetype != A && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "special_6"
trigger2 = AIlevel && P2statetype != L && (p2statetype != A) && var(32)=3 && random%3=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 200
triggerall = statetype = S && statetype != A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "a" && numhelper(9995) = 0 && command != "holddown"
trigger2 = AIlevel && p2bodydist X <= 40 && P2statetype != A && (p2bodydist Y < 30) && P2statetype != L

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 300
triggerall = statetype = S &&  statetype != A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "b" && numhelper(9995) = 0 && command != "holddown"
trigger2 = AIlevel && p2bodydist X <= 50 && P2statetype != A && (p2bodydist Y < 30) && P2statetype != L

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 400
triggerall = power >= 100 && statetype != A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "c" && command != "holddown"
trigger2 = AIlevel && p2bodydist X >= 60 && (p2bodydist Y < 20) && var(32)=1 && random%5=0

;---------------------------------------------------------------------------



;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 750
triggerall = power >= 500 && prevstateno != 750 && statetype != C && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "y"
trigger2 = (AIlevel) && p2bodydist X >= 40 && (p2bodydist Y = [-30, 30]) && p2statetype != L && var(32) = 4

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1400
triggerall = power >= 500 && numhelper(9996) = 0 && statetype != A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "a" && command = "holddown" && statetype = C
trigger2 = AIlevel && p2bodydist X <= 30 && (p2bodydist Y = [-25, 25]) && P2statetype != L && random%5 = 0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1400
triggerall = power >= 500 && numhelper(9996) = 0 && statetype = A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "a" && command = "holddown"
trigger2 = AIlevel && p2bodydist X <= 30 && (p2bodydist Y = [-25, 25]) && P2statetype != L && random%5 = 0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 350
triggerall = statetype = C && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "b"
trigger2 = AIlevel && p2bodydist X < 90 && P2statetype != A && random%50=0 && P2statetype != L

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 230
triggerall = statetype = A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "a" && command != "holddown"
trigger2 = AIlevel && ((p2bodydist x <= 60) && (p2bodydist y = [-30, 20])) && (p2statetype != L) && random%5=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 240
triggerall = statetype = A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "b" && command != "holddown"
trigger2 = AIlevel && ((p2bodydist x <= 60) && (p2bodydist y = [-30, 20])) && (p2statetype != L) && random%5=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 620
triggerall = statetype = A && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "c" && command != "holddown"
trigger2 = AIlevel && ((p2bodydist x <= 60) && (p2bodydist y = [-30, 20])) && (p2statetype != L) && random%5=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 610
triggerall = power >= 250 && statetype = A && Pos Y < -50 && movetype != H && (roundstate=2) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "b" && command = "holddown"
trigger2 = AIlevel && (p2bodydist X > 20 && p2bodydist X < 160) && P2statetype != A && var(32) = 3

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1100
triggerall = power >= 750 && statetype = A && movetype != H && (roundstate=2) && (prevstateno != 1100) && (alive) && (ctrl||numhelper(9999)>0)
trigger1 = !AIlevel && command = "c" && command = "holddown"
trigger2 = AIlevel && (p2bodydist X = [0,90]) && p2movetype != A && random%10=0

;---------------------------------------------------------------------------

[State -1]
type = ChangeState
value = 1000
triggerall = power >= 500 && movetype != H && (roundstate=2) && (alive) && ctrl
trigger1 = !AIlevel && command = "c" && statetype = C
trigger2 = AIlevel && (p2bodydist Y < 20) && var(32)=2 && statetype != A && random%6=0

;===========================================================================

[Statedef -2]

; Broly learns repeated pressure. A new hit only counts once, and changing
; the attacker's StateNo resets the repeated-move chain.
[State Adaptive Armor, Reset Last Attack]
type = VarSet
trigger1 = RoundState != 2
trigger2 = MoveType != H && Ctrl
var(40) = -1
ignorehitpause = 1

[State Adaptive Armor, Reset Repeat Count]
type = VarSet
trigger1 = RoundState != 2
trigger2 = MoveType != H && Ctrl
var(41) = 0
ignorehitpause = 1

[State Adaptive Armor, Reset Processed Hit]
type = VarSet
trigger1 = RoundState != 2
trigger2 = MoveType != H && Ctrl
var(42) = 0
ignorehitpause = 1

[State Adaptive Armor, New Attack Starts Chain]
type = VarSet
triggerall = AILevel > 0 && RoundState = 2 && MoveType = H
triggerall = GetHitVar(HitCount) > 0 && GetHitVar(HitCount) != Var(42)
trigger1 = EnemyNear,StateNo != Var(40)
var(41) = 1
ignorehitpause = 1

[State Adaptive Armor, Same Attack Continues Chain]
type = VarAdd
triggerall = AILevel > 0 && RoundState = 2 && MoveType = H
triggerall = GetHitVar(HitCount) > 0 && GetHitVar(HitCount) != Var(42)
trigger1 = EnemyNear,StateNo = Var(40)
var(41) = 1
ignorehitpause = 1

[State Adaptive Armor, Remember Attack State]
type = VarSet
triggerall = AILevel > 0 && RoundState = 2 && MoveType = H
triggerall = GetHitVar(HitCount) > 0 && GetHitVar(HitCount) != Var(42)
trigger1 = 1
var(40) = EnemyNear,StateNo
ignorehitpause = 1

[State Adaptive Armor, Remember Processed Hit]
type = VarSet
triggerall = AILevel > 0 && RoundState = 2 && MoveType = H
triggerall = GetHitVar(HitCount) > 0 && GetHitVar(HitCount) != Var(42)
trigger1 = 1
var(42) = GetHitVar(HitCount)
ignorehitpause = 1

; From the fifth consecutive hit of one StateNo onward, that spam string can
; no longer retarget Broly. A mixed string resets the learned protection.
[State Adaptive Armor, Reject Repeated Attack]
type = NotHitBy
triggerall = AILevel > 0 && RoundState = 2 && Alive
triggerall = Var(41) >= 5
trigger1 = EnemyNear,StateNo = Var(40)
value = SCA,NA,SA,HA,NP,SP,HP,NT,ST,HT
time = 1
ignorehitpause = 1

; Slow battle growth: one step per ten seconds, capped after ninety seconds.
[State Adaptive Growth, Reset Timer]
type = VarSet
trigger1 = RoundState != 2
var(43) = 0

[State Adaptive Growth, Survive And Grow]
type = VarAdd
triggerall = AILevel > 0 && RoundState = 2 && Alive && Var(43) < 9
trigger1 = GameTime % 600 = 0
var(43) = 1

; Smart AI: spend meter to escape a sustained ground combo.
; This deliberately uses Broly's existing defensive state (1600), which
; already costs 500 power, instead of granting free armor or invincibility.
[State Smart AI, Powered Corner Combo Break]
type = ChangeState
triggerall = AILevel > 0 && RoundState = 2 && Alive
triggerall = MoveType = H && StateType != A
triggerall = StateNo = [5000,5011]
triggerall = GetHitVar(HitCount) >= 5 && Power >= 1000
trigger1 = BackEdgeBodyDist < 70 && Random < (AILevel * 85)
trigger2 = Life < LifeMax / 2 && Random < (AILevel * 65)
value = 1600
ignorehitpause = 1

; Mixed attacks correctly bypass the repeated-StateNo armor above, but an
; eight-hit air loop should not keep Broly suspended forever. This converts
; the hit state into the character's normal recoverable fall once per cooldown.
[State Smart AI, Arm Air Combo Escape]
type = VarSet
triggerall = AILevel > 0 && RoundState = 2 && Alive
triggerall = Var(44) = 0 && MoveType = H && StateType = A
trigger1 = GetHitVar(HitCount) >= 8
var(44) = 360
ignorehitpause = 1

[State Smart AI, Air Combo Escape]
type = SelfState
triggerall = AILevel > 0 && RoundState = 2 && Alive
triggerall = Var(44) = 360 && MoveType = H && StateType = A
trigger1 = GetHitVar(HitCount) >= 8
value = 5050
ignorehitpause = 1

[State Smart AI, Air Combo Escape Cooldown]
type = VarAdd
trigger1 = Var(44) > 0
var(44) = -1
ignorehitpause = 1

; Combo damage recovery. Track raw damage directly so the LifeMax/4 heal from
; either transformation cannot erase damage already suffered in the string.
; Var(45) accumulates damage, Var(46) marks an active string, Var(51) counts
; damage-free ticks, and Var(52) stores life from the previous tick.
[State Adaptive Recovery, Begin Damage Total]
type = VarSet
triggerall = RoundState = 2 && Alive && Var(46) = 0
trigger1 = Life < Var(52)
var(45) = Var(52) - Life
ignorehitpause = 1

[State Adaptive Recovery, Keep Safe Life Baseline]
type = VarSet
triggerall = RoundState = 2 && Alive && Var(46) = 0
trigger1 = Life >= Var(52)
var(52) = Life
ignorehitpause = 1

[State Adaptive Recovery, Accumulate More Damage]
type = VarAdd
triggerall = Var(46) = 1
trigger1 = Life < Var(52)
var(45) = Var(52) - Life
ignorehitpause = 1

[State Adaptive Recovery, Begin Combo Tracking]
type = VarSet
triggerall = RoundState = 2 && Alive && Var(46) = 0
trigger1 = Life < Var(52)
var(46) = 1
ignorehitpause = 1

[State Adaptive Recovery, Damage Extends Combo]
type = VarSet
triggerall = Var(46) = 1
trigger1 = Life < Var(52)
var(51) = 0
ignorehitpause = 1

[State Adaptive Recovery, Confirm Combo End]
type = VarAdd
triggerall = Var(46) = 1 && Alive && Var(51) < 15
trigger1 = Life >= Var(52)
var(51) = 1
ignorehitpause = 1

[State Adaptive Recovery, Remember Current Life]
type = VarSet
triggerall = Var(46) = 1
trigger1 = 1
var(52) = Life
ignorehitpause = 1

; A short green pulse makes the recovery readable without pausing or zooming.
[State Adaptive Recovery, Recovery Effect]
type = PalFX
triggerall = Var(46) = 1 && Var(51) >= 15 && Alive
trigger1 = Var(45) >= LifeMax / 10
time = 20
add = 0,48,0
mul = 256,256,256
color = 256
ignorehitpause = 1

[State Adaptive Recovery, Restore Half Combo Damage]
type = LifeAdd
triggerall = Var(46) = 1 && Var(51) >= 15 && Alive
trigger1 = Var(45) >= LifeMax / 10
value = Var(45) / 2
kill = 0
absolute = 1
ignorehitpause = 1

[State Adaptive Recovery, Finish Combo Tracking]
type = VarSet
triggerall = Var(46) = 1 && Var(51) >= 15
trigger1 = 1
var(46) = 0
ignorehitpause = 1

[State Adaptive Recovery, Reset Combo End Timer]
type = VarSet
triggerall = Var(46) = 0
trigger1 = 1
var(51) = 0
ignorehitpause = 1

[State Adaptive Recovery, Reset Between Rounds]
type = VarSet
trigger1 = RoundState != 2
var(45) = 0
ignorehitpause = 1

[State Adaptive Recovery, Clear Tracking Between Rounds]
type = VarSet
trigger1 = RoundState != 2
var(46) = 0
ignorehitpause = 1

[State Adaptive Recovery, Clear Timer Between Rounds]
type = VarSet
trigger1 = RoundState != 2
var(51) = 0
ignorehitpause = 1

[State Adaptive Recovery, Initialize Life Observer]
type = VarSet
trigger1 = RoundState != 2
var(52) = Life
ignorehitpause = 1

; Use Broly's existing legal recovery states automatically at high AI levels.
[State Smart AI, Ground Recovery]
type = ChangeState
triggerall = AILevel > 0 && StateNo = 5050 && Alive && CanRecover
triggerall = Vel Y > 0
triggerall = Pos Y >= Const(movement.air.gethit.groundrecover.ground.threshold)
trigger1 = Random < (AILevel * 115)
value = 5200
ignorehitpause = 1

[State Smart AI, Air Recovery]
type = ChangeState
triggerall = AILevel > 0 && StateNo = 5050 && Alive && CanRecover
triggerall = Vel Y > Const(movement.air.gethit.airrecover.threshold)
trigger1 = Random < (AILevel * 115)
value = 5210
ignorehitpause = 1

[State 0, PowerAdd]
type = PowerAdd
triggerall = !Var(8)
trigger1 = 1
value = 2
persistent = 10
[State 0, PowerAdd]
type = PowerAdd
triggerall = Var(8)
trigger1 = 1
value = 3
persistent = 10
[State 0, NotHitBy]
type = NotHitBy
trigger1 = stateno = 1700
trigger2 = stateno = 1600
trigger3 = stateno = 1200
trigger4 = stateno = 3000
value = SCA,NA,SA,HA,NP,SP,HP,NT,ST,HT

; Legendary form has eight frames of attack-startup armor. Broly can commit to
; a heavy swing without being interrupted immediately, but remains punishable
; after startup instead of becoming invulnerable for the whole move.
[State Legendary Form, Attack Startup Armor]
type = NotHitBy
triggerall = Var(8) = 2 && MoveType = A && Time <= 8
trigger1 = 1
value = SCA,NA,SA,HA,NP,SP,HP,NT,ST,HT
time = 1
ignorehitpause = 1

[State 0, DefenceMulSet]
type = DefenceMulSet
trigger1 =Var(8) = 1
value = .8

[State 0, DefenceMulSet]
type = DefenceMulSet
trigger1 =Var(8) = 2
value = .7

[State 0, AttackMulSet]
type = AttackMulSet
trigger1 = Var(8) != 2
value = 1.0 + (Var(43) / 3.0) * 0.05

[State 0, AttackMulSet]
type = AttackMulSet
trigger1 = Var(8) = 2
value = 1.4 + (Var(43) / 3.0) * 0.05

;---------------------------------------------------------------------------

[State -2]
type = null
triggerall = (time % 2 = 0) && (alive)
trigger1 = (var(32) := 1 + random % 6)
ignorehitpause = 1

;---------------------------------------------------------------------------

[State -2]
type = helper
trigger1 = ((var(50) = 1) && ((!ailevel) && (alive) && (numhelper(9900) = 0)))
stateno = 9900
id = 9900
pos = 0, 0
postype = p1
ownpal = 1
ignorehitpause = 1

;---------------------------------------------------------------------------
;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall = numhelper(9995)=0
trigger1 = (stateno=200) && movehit
trigger2 = (stateno=210) && movehit
trigger3 = (stateno=300) && movehit
trigger4 = (stateno=350) && movehit
stateno = 9995
ID = 9995
postype = p1
pos = 9999,9999

;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall = numhelper(9996)=0
trigger1 = (stateno=1400)
stateno = 9996
ID = 9996
postype = p1
pos = 9999,9999

;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall = numhelper(9999)=0
trigger1 = (stateno=200) && (animelemtime(8)>=0)
trigger2 = (stateno=230) && (animelemtime(4)>=0)
trigger3 = (stateno=240) && (animelemtime(4)>=0)
trigger4 = (stateno=600) && (animelemtime(6)>=0)
trigger5 = (stateno=300) && (animelemtime(8)>=0)
trigger6 = (stateno=310) && (animelemtime(35)>=0)
trigger7 = (stateno=320) && (animelemtime(35)>=0)
trigger8 = (stateno=330) && (animelemtime(35)>=0)
trigger9 = (stateno=340) && (animelemtime(35)>=0)
trigger10 = (stateno=350) && (animelemtime(25)>=0)
stateno = 9999
ID = 9999
postype = p1
pos = 9999,9999

;---------------------------------------------------------------------------

[State -2]
type = VarSet
trigger1 = (var(49) != 0)
var(47) = 0

[State -2]
type = VarSet
triggerall = statetype != L && cond(movetype=H,((stateno=[139,159])||(stateno=[4999,5100])),1) && (roundstate=2) && numexplod(900)=0 && ((p2bodydist X < 60 && cond(numenemy > 0, enemynear, backedgebodydist > 60,0)) || (p2bodydist X > 60 && cond(numenemy > 0, enemynear, backedgebodydist < 60, 0)) || (p2bodydist X > 60 && cond(numenemy > 0,enemynear, backedgebodydist > 60,0)))
trigger1 = !AIlevel && command = "z" && movetype != A && var(49)=0
trigger2 = AIlevel && (var(49) = 0) && (p2bodydist X < 90) && (P2statetype != A) && (backedgebodydist < 15)
var(47) = 1

[State -2]
type = PlaySnd
triggerall = (roundstate=2) && (alive)
trigger1 = var(47) = 1
value = S950,0
ignorehitpause = 0

[State -2]
type = Explod
triggerall = numexplod(100)= 0 && (roundstate=2) && (alive)
trigger1 = var(47) = 1
anim = 7059
ID = 100
pos = 0,-35
postype = p1
facing = -1
bindtime = -1
removetime = -2
pausemovetime = 999
supermovetime = 999
scale = .25,.25
sprpriority = 2
ownpal = 1
remappal = 3,cond(var(59)=4, 6, cond(var(59)=5, 7, cond(var(59)=6, 4, 1)))
ignorehitpause = 0

[State -2]
type = Explod
triggerall = numexplod(100)= 0 && (roundstate=2) && (alive)
trigger1 = var(47) = 1
anim = 7059
ID = 100
pos = 0,-35
postype = p1
facing = -1
bindtime = -1
removetime = -2
pausemovetime = 999
supermovetime = 999
scale = .25,.25
sprpriority = -5
ownpal = 1
remappal = 3,0
trans = sub
ignorehitpause = 0

[State -2]
type = Helper
triggerall = (roundstate=2) && (alive)
trigger1 = var(47) = 1
helpertype = normal
ID = 2000
stateno = 2000
pos = 50,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 999
pausemovetime = 999
size.xscale = 1
size.yscale = 1

[State -2]
type = VarSet
triggerall = (roundstate=2) && (alive)
trigger1 = var(47) = 1
v = 48
value = 0

[State -2]
type = VarSet
triggerall = (roundstate=2) && (alive)
trigger1 = var(47) = 1
v = 49
value = 1

;---------------------------------------------------------------------------

[State -2]
type = Explod
trigger1 = var(48) = 15 && var(49) = 1 && numexplod(900)=0 && (roundstate=2) && (alive) && statetype != L
anim = 7061
ID = 900
pos = 0,-30
postype = p1
facing = -1
bindtime = -1
removetime = -2
pausemovetime = 999
supermovetime = 999
scale = .25,.25
sprpriority = -1
ownpal = 1
remappal = 3,0

;---------------------------------------------------------------------------

[State -2]
type = PlaySnd
trigger1 = var(49) = 1 && numexplod(900)=1 && (roundstate=2) && (alive) && statetype != L 
value = S950,1
volumescale = 150

;---------------------------------------------------------------------------

[State -2]
type = PalFX
trigger1 = var(49) = 1 && numexplod(900)=1 && (roundstate=2) && (alive) && statetype != L
time = 5
add = 128,128,128

;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall = numhelper(6340) = 0
trigger1 = p2stateno = 6631
helpertype = normal
ID = 6340
stateno = 6340
pos = 0,-30
postype = p2
facing = 1
keyctrl = 0
ownpal = 1

;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall = numhelper(6808) = 0
trigger1 = p2stateno = 6806
helpertype = normal
ID = 6808
stateno = 6808
pos = 0,-30
postype = p2
facing = 1
keyctrl = 0
ownpal = 1

;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall= numhelper(6809)=0
trigger1 = p2stateno = [6805,6807]
helpertype = normal
ID = 6809
stateno = 6809
pos=0,0
postype=p1
facing=1
keyctrl=0
ownpal=1

;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall = numhelper(6950) = 0
trigger1 = stateno = 3000
helpertype = normal
ID = 6950
stateno = 6950
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1

;---------------------------------------------------------------------------

[State -2]
type = RemapPal
trigger1 = var(8)=0 && stateno != 5900 && stateno != 1200 && stateno != 1700 && stateno != 1701 && stateno != 3000 && stateno != 3001
source = 1,1
dest = 1,cond(var(59)!=0,var(59),palno)

;---------------------------------------------------------------------------

;---------------------------------------------------------------------------

[State -2]
type = StopSnd
trigger1 = stateno != 500
channel = 10
ignorehitpause = 1

;---------------------------------------------------------------------------

[State -2]
type = StopSnd
trigger1 = stateno != 500
channel = 12
ignorehitpause = 1

;---------------------------------------------------------------------------

[State -2]
type = StopSnd
trigger1 = stateno != 190 && stateno != 191
channel = 19
ignorehitpause = 1

;---------------------------------------------------------------------------

[State -2]
type = VarSet
trigger1 = var(1) > 0
trigger1 = stateno != 400
v = 1
value = 0

;---------------------------------------------------------------------------

[State -2]
type = VarSet
trigger1 = var(49) = 1 && var(48) = 15 && statetype != L && movetype != A && (roundstate=2) && (alive)
v = 49
value = 0

;---------------------------------------------------------------------------

[State -2]
type = VarAdd
trigger1 = (gametime%30 = 0) && (var(48) < 15) && (var(49)=1) && movetype != A && statetype != L && (roundstate=2) && (alive)
v = 48
value = 1

;---------------------------------------------------------------------------

[State -2]
type = Helper
triggerall = numhelper(7010) = 0
trigger1 = (stateno!=[190,191]) && (stateno!=3001) && (stateno!=[5000,5999]) && (movetype != H)
helpertype = normal
ID = 7010
stateno = 7010
pos = 0,0
postype = p1
facing = 1
keyctrl = 0
ownpal = 1
supermovetime = 999
pausemovetime = 999
size.xscale = 1
size.yscale = 1

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 3000 && stateno != 3001
id = 3300

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 3000 && stateno != 3001
id = 7900

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 210 && stateno != 1000
id = 211

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 210 && stateno != 1000
id = 212

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 220
id = 220

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 220
id = 221

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 600
id = 601

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 625
id = 625

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 500
trigger1 = stateno != 501
trigger1 = stateno != 220
id = 7009

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 500
trigger1 = stateno != 501
trigger1 = stateno != 220
id = 7010

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 500
trigger1 = stateno != 501
trigger1 = stateno != 220
id = 7015

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 500
trigger1 = stateno != 501
trigger1 = stateno != 220
id = 7017

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 500
trigger1 = stateno != 501
trigger1 = stateno != 220
id = 7018

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 400
id = 7019

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 191
trigger2 = stateno = 191 && time > 132
id = 7021

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 191
trigger2 = stateno = 191 && time > 132
id = 7022

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 191
trigger2 = stateno = 191 && time > 132
id = 7023

;---------------------------------------------------------------------------

[State -2]
type=RemoveExplod
trigger1=StateNo!=750
trigger2=AnimElem=3
id=7044
ignorehitpause = 1

;---------------------------------------------------------------------------

[State -2]
type=RemoveExplod
trigger1=StateNo!=750
id=750
ignorehitpause = 1

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 191
trigger2 = stateno = 191 && time > 128
id = 192

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 1700 && stateno != 1701
id = 7700

;---------------------------------------------------------------------------

[State -2]
type = RemoveExplod
trigger1 = stateno != 1700 && stateno != 1701
id = 7701

;===========================================================================
