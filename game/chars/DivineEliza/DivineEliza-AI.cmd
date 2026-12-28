
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s
 

[Defaults]

command.time = 15


command.buffer.time = 1
 

[Command]
name = "AI23"
command = DB,DF,D,U,F,x,y,UB,B,c,z,b,a
time = 0

[Command]
name = "AI22"
command = x,F,z,s,c,UF,y,B,DF
time = 0

[Command]
name = "AI21"
command = UB,DB,D,U,y,DF,s,x,F,z,b,c
time = 0

[Command]
name = "AI20"
command = x,DB,a,z,UF,b,UB,F,c,U,y,DF
time = 0

[Command]
name = "AI19"
command = DF,b,c,D,z,a,UF,x,y,s,B,U
time = 0

[Command]
name = "AI18"
command = F,a,D,z,b,B,U,y,s,UF,x,c,DF
time = 0

[Command]
name = "AI17"
command = y,F,DB,x,c,B,U,z,DF,D,b,UB,UF,s
time = 0

[Command]
name = "AI16"
command = z,F,DB,UB,c,U,s,a,DF,D,B,x,y,b,UF
time = 0

[Command]
name = "AI15"
command = UF,b,F,D,a,z,B,c,s,U,x,y,UB,DB,DF
time = 0

[Command]
name = "AI14"
command = U,DB,F,x,s,a,D,z,B,y,UB
time = 0

[Command]
name = "AI13"
command = s,UB,U,a,DF,D,B,c,UF,z
time = 0

[Command]
name = "AI12"
command = U,a,DB,s,z,b,B
time = 0

[Command]
name = "AI11"
command = UB,s,F,U,c,b,DF,z,B,y,x
time = 0

[Command]
name = "AI10"
command = x,UF,s,F,z,DB,DF,D
time = 0

[Command]
name = "AI9"
command = b,DF,c,U,UB,D,UF,x,a,B
time = 0

[Command]
name = "AI8"
command = b,UB,DF,c,U,y,UF,DB,a,B
time = 0

[Command]
name = "AI7"
command = y,DF,UB,F,b,x,U,c,DB
time = 0

[Command]
name = "AI6"
command = UF,D,B,U,DB,DF,z,UB
time = 0

[Command]
name = "AI5"
command = y,x,F,UF,b,B,s,a,z,UB,DB,U,DF
time = 0

[Command]
name = "AI4"
command = UB,b,B,DF,x,s,c
time = 0

[Command]
name = "AI3"
command = a,c,B,UB,F,D,U,y,s,x
time = 0

[Command]
name = "AI2"
command = y,D,b,DF,UB,x,F,DB,UF,z
time = 0

[Command]
name = "AI1"
command = c,DB,D,U,DF,z,UB,UF,F,x,y,b
time = 0

[Command]
name = "AI0"
command = s,z,UB,UF,D,U,y,DB,F,a
time = 0

[Command]
name = "up2"
command = U;$U
time = 1

[Command]
name = "back2"
command = B;$B
time = 1

[Command]
name = "down2"
command = D;$D
time = 1

[Command]
name = "fwd2"
command = F;$F
time = 1

[Command]
name = "start2"
command = s
time = 1

[Command]
name = "z2"
command = z
time = 1

[Command]
name = "y2"
command = y
time = 1

[Command]
name = "x2"
command = x
time = 1

[Command]
name = "c2"
command = c
time = 1

[Command]
name = "b2"
command = b
time = 1

[Command]
name = "a2"
command = a
time = 1

[Command]
name = "a"
command = a
time = 1
buffer.time = 1
 
[Command]
name = "b"
command = b
time = 1
buffer.time = 1
 
[Command]
name = "c"
command = c
time = 1
buffer.time = 1
 
[Command]
name = "x"
command = x
time = 1
buffer.time = 1
 
[Command]
name = "y"
command = y
time = 1
buffer.time = 1
 
[Command]
name = "z"
command = z
time = 1
buffer.time = 1
 
[Command]
name = "start"
command = s
time = 1
buffer.time = 1


[Command]
name = "holdfwd"
command = /$F
time = 1

[Command]
name = "holdback"
command = /$B
time = 1

[Command]
name = "holdup" 
command = /$U
time = 1

[Command]
name = "holddown"
command = /$D
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1
 

[Command]
name = "hold_a"
command = /a
time = 1
buffer.time = 1
 
[Command]
name = "hold_b"
command = /b
time = 1
buffer.time = 1
 
[Command]
name = "hold_c"
command = /c
time = 1
buffer.time = 1
 
[Command]
name = "hold_x"
command = /x
time = 1
buffer.time = 1
 
[Command]
name = "hold_y"
command = /y
time = 1
buffer.time = 1
 
[Command]
name = "hold_z"
command = /z
time = 1
buffer.time = 1
 
[Command]
name = "hold_start"
command = /s
time = 1
buffer.time = 1


[Command]
name = "QFQB"
command = ~D, F, $D, B
time = 24

[Command]
name = "QBQF"
command = ~D, B, $D, F
time = 24

[Command]
name = "360"
command = ~$B, $D, $F, $U
time = 28

[Command]
name = "360"
command = ~$D, $F, $U, $B
time = 28

[Command]
name = "360"
command = ~$F, $U, $B, $D
time = 28

[Command]
name = "360"
command = ~$U, $B, $D, $F
time = 28

[Command]
name = "360"
command = ~$F, $D, $B, $U
time = 28

[Command]
name = "360"
command = ~$D, $B, $U, $F
time = 28

[Command]
name = "360"
command = ~$B, $U, $F, $D
time = 28

[Command]
name = "360"
command = ~$U, $F, $D, $B
time = 28

[Command]
name = "QCFx2"
command = ~D, DF, F, D, DF
time = 21

[Command]
name = "QCBx2"
command = ~D, DB, B, D, DB
time = 21












[command]
name = "HCB"
command = ~F, DF, $D, B
time = 32

[command]
name = "HCF"
command = ~B, DB, $D, F
time = 32
















[Command]
name = "DP"
command = ~F, D, DF
time = 12

[Command]
name = "RDP"
command = ~B, D, DB
time = 12

[Command]
name = "relf"
command = ~$F
time = 1
buffer.time = 8

[Command]
name = "relb"
command = ~$B
time = 1
buffer.time = 8

[Command]
name = "QCB"
command = ~D, DB, B
time = 15

[Command]
name = "QCF"
command = ~D, DF, F
time = 15

[Command]
name = "QCBD"
command = ~B, DB, D
time = 15

[Command]
name = "QCFD"
command = ~F, DF, D
time = 15


[Command]
name = "recovery"
command = x+y
time = 1


[Command]
name = "FF"     
command = F, F
time = 10

[Command]
name = "BB"     
command = B, B
time = 10
 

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
name = "fwd" 
command = F
time = 1

[Command]
name = "downfwd"
command = DF
time = 1

[Command]
name = "down" 
command = D
time = 1

[Command]
name = "downback"
command = DB
time = 1

[Command]
name = "back" 
command = B
time = 1

[Command]
name = "upback"
command = UB
time = 1

[Command]
name = "up" 
command = U
time = 1

[Command]
name = "upfwd"
command = UF
time = 1



[Command]
name = "rlsfwd"
command = ~$F
time = 1

[Command]
name = "rlsback"
command = ~$B
time = 1

[Command]
name = "rlsup"
command = ~$U
time = 1

[Command]
name = "rlsdown"
command = ~$D
time = 1



[Command]
name = "rlsx"
command = ~x
time = 1
buffer.time = 1

[Command]
name = "rlsy"
command = ~y
time = 1
buffer.time = 1

[Command]
name = "rlsz"
command = ~z
time = 1
buffer.time = 1

[Command]
name = "rlsa"
command = ~a
time = 1
buffer.time = 1

[Command]
name = "rlsb"
command = ~b
time = 1
buffer.time = 1

[Command]
name = "rlsc"
command = ~c
time = 1
buffer.time = 1

[Command]
name = "rlss"
command = ~s
time = 1
buffer.time = 1



[Command]
name = "highjump"
command = $D, $U
time = 15











[Statedef -1]

[State -1, Tick Fix]
type = CtrlSet
triggerall = var(59) <= 0
triggerall = RoundState = 2
triggerall = !ctrl
triggerall = movetype!=H
trigger1 = (stateno = 52 || stateno = 101 || stateno = 5120) && !AnimTime
trigger2 = (stateno = [200,299]) && !AnimTime
trigger3 = (stateno = [400,499]) && !AnimTime
trigger4 = (stateno = [700,715]) && !AnimTime
trigger5 = (stateno = [760,762]) && !AnimTime
value = 1

[State -1, CtrlSet For Helpers]
type = CtrlSet
trigger1 = IsHelper
value = 0

[State -1, Hit Count For Helpers]
type = ParentVarAdd
trigger1 = IsHelper
trigger1 = MoveHit = 1
trigger1 = !HitPauseTime 
trigger1 = !(HitDefAttr = SCA, AT)
var(13) = 1

[State -1, Juggle Count For Helpers]
type = ParentVarAdd
trigger1 = IsHelper
trigger1 = MoveHit = 1
trigger1 = !HitPauseTime 
trigger1 = !(HitDefAttr = SCA, AT)
var(15) = 1

[State -2, Ken's Hit Detection]
type = VarSet
trigger1 = IsHelper(6200)
trigger1 = MoveContact = 1 && var(30) < 0
var(30) = HitPauseTime
ignoreHitPause = 1

[State -2, Hit Sparks for Ken]
type = Helper
triggerall = IsHelper(6200)
triggerAll = MoveContact = 1 && var(30) = HitPauseTime
trigger1 = MoveHit = 1 && NumEnemy
trigger2 = MoveGuarded = 1 && NumEnemy
helperType = Normal
stateNo = ifElse(MoveGuarded, 8001, 8014)
ID = 8000
name = "Spark"
postype = P1
pos = ifElse(P2Dist x < 0, 0, ifElse(P2Dist x < var(35), ceil(P2Dist x), var(35))), var(36)
facing = -1
ownPal = 1
pauseMoveTime = 65535
superMoveTime = 65535
ignoreHitPause = 1

[State -2, Counter FX for Ken]
type = Helper
trigger1 = NumHelper(6200) && MoveHit = 1 && var(30) = HitPauseTime
trigger1 = NumEnemy && var(9)
trigger1 = !(HitDefAttr = SCA, AT) && (EnemyNear, MoveReversed != 1)
helperType = Normal
stateNo = 8290
ID = 8290
name = "Counter FX"
posType = P1
pos = ifElse(P2Dist x < 0, 0, ifElse(P2Dist x < var(35), ceil(P2Dist x), var(35))), var(36)
facing = -1
ownPal = 1
pauseMoveTime = 255
superMoveTime = 255
ignoreHitPause = 1

[State -2, Hit Detection for Ken]
type = VarSet
trigger1 = IsHelper(6200)
var(30) = -1

[State -2, Hit Detection for Ken]
type = VarRangeSet
trigger1 = IsHelper(6200)
trigger1 = MoveType = I
trigger2 = MoveType = H && Time
first = 30
last = 36
value = -1
ignoreHitPause = 1

[State -1, ProjContact]
type = VarSet
trigger1 = IsHelper
trigger1 = MoveContact = 1 && NumTarget
var(18) = 1

[State -1, Root ProjContact]
type = ParentVarSet
trigger1 = IsHelper
trigger1 = MoveContact = 1 && NumTarget
var(18) = 1

[State -1, Kappuru Shouryuken]
type = ChangeState
value = 3300
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(42)
triggerall = (helper(10371), var(0)) && (helper(10371), var(1)) || (helper(10371), var(1)) && (helper(10371), var(2)) || (helper(10371), var(0)) && (helper(10371), var(2))
triggerall = !NumHelper(6200)
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 3000, power >= 1000)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(6)

[State -1, MAX Rashoumon]
type = ChangeState
value = 3250
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(41)
triggerall = (helper(10371), var(3)) && (helper(10371), var(4)) || (helper(10371), var(4)) && (helper(10371), var(5)) || (helper(10371), var(3)) && (helper(10371), var(5)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 2000, power >= 1000)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(6) || var(7)

[State -1, MAX Total Annihilation]
type = ChangeState
value = 3150
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(40)
triggerall = (helper(10371), var(3)) && (helper(10371), var(4)) || (helper(10371), var(4)) && (helper(10371), var(5)) || (helper(10371), var(3)) && (helper(10371), var(5)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 2000, power >= 1000)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(6) || var(7)

[State -1, MAX Raising Storm]
type = ChangeState
value = 3050
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(40)
triggerall = (helper(10371), var(0)) && (helper(10371), var(1)) || (helper(10371), var(1)) && (helper(10371), var(2)) || (helper(10371), var(0)) && (helper(10371), var(2))
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 2000, power >= 1000)
triggerall = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101]) || var(6) || var(7)
trigger1 = NumHelper(3055) <= 0
trigger2 = NumHelper(3055) <= 1
trigger2 = Helper(3055),StateNo = 3007 || Helper(3055),StateNo = 1012

[State -1, Rashoumon]
type = ChangeState
value = 3200
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(41)
triggerall = (helper(10371), var(3)) || (helper(10371), var(4)) || (helper(10371), var(5)) || (helper(10371), var(10)) || (helper(10371), var(11)) || (helper(10371), var(12)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 1000, power >= 0)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(6)

[State -1, Total Annihilation]
type = ChangeState
value = 3100
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(40)
triggerall = (helper(10371), var(3)) || (helper(10371), var(4)) || (helper(10371), var(5)) || (helper(10371), var(10)) || (helper(10371), var(11)) || (helper(10371), var(12)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 1000, power >= 0)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(6)

[State -1, Raising Storm]
type = ChangeState
value = 3000
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(40)
triggerall = (helper(10371), var(0)) || (helper(10371), var(1)) || (helper(10371), var(2)) || (helper(10371), var(7)) || (helper(10371), var(8)) || (helper(10371), var(9))
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 1000, power >= 0)
triggerall = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101]) || var(6)
trigger1 = NumHelper(3005) <= 0
trigger2 = NumHelper(3005) <= 1
trigger2 = Helper(3005),StateNo = 3007 || Helper(3005),StateNo = 1012

[State -1, EX Jaeiken]
type = ChangeState
value = 1430
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(25)
triggerall = (helper(10371), var(3)) && (helper(10371), var(4)) || (helper(10371), var(4)) && (helper(10371), var(5)) || (helper(10371), var(3)) && (helper(10371), var(5)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 500, power >= 0)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, Jaeiken]
type = ChangeState
value = 1400
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(25)
triggerall = (helper(10371), var(3)) || (helper(10371), var(4)) || (helper(10371), var(5)) || (helper(10371), var(10)) || (helper(10371), var(11)) || (helper(10371), var(12))
triggerall = RoundState = 2 && StateType != A
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, EX Eliza Kick]
type = ChangeState
value = 1530
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(24)
triggerall = (helper(10371), var(3)) && (helper(10371), var(4)) || (helper(10371), var(4)) && (helper(10371), var(5)) || (helper(10371), var(3)) && (helper(10371), var(5)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 500, power >= 0)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, EX Genocide Cutter]
type = ChangeState
value = 1230
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(23)
triggerall = (helper(10371), var(3)) && (helper(10371), var(4)) || (helper(10371), var(4)) && (helper(10371), var(5)) || (helper(10371), var(3)) && (helper(10371), var(5)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 500, power >= 0)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, Shoryuken Counter]
type = ChangeState
value = 1330
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(22)
triggerall = (helper(10371), var(0)) && (helper(10371), var(1)) || (helper(10371), var(1)) && (helper(10371), var(2)) || (helper(10371), var(0)) && (helper(10371), var(2)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 500, power >= 0)
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, EX Air Eliza Kick]
type = ChangeState
value = 1630
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(22)
triggerall = (helper(10371), var(3)) && (helper(10371), var(4)) || (helper(10371), var(4)) && (helper(10371), var(5)) || (helper(10371), var(3)) && (helper(10371), var(5))
triggerall = RoundState = 2 && StateType = A
triggerall = ifelse(var(20) <= 0, power >= 500, power >= 0)
triggerall = var(3)!=[1,2]
trigger1 = ctrl && pos y <= -50
trigger2 = (stateno=600 && movecontact=[1,4]) || (stateno=610 && movecontact=[1,4]) || (stateno=630 && movecontact=[1,4])

[State -1, EX Shippuken]
type = ChangeState
value = 1130
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(22)
triggerall = (helper(10371), var(0)) && (helper(10371), var(1)) || (helper(10371), var(1)) && (helper(10371), var(2)) || (helper(10371), var(0)) && (helper(10371), var(2))
triggerall = RoundState = 2 && StateType = A
triggerall = ifelse(var(20) <= 0, power >= 500, power >= 0)
triggerall = ctrl && pos y <= -30 || var(5)
triggerall = var(3)!=[1,2]
trigger1 = NumHelper(1010) <= 0
trigger2 = NumHelper(1010) <= 1
trigger2 = Helper(1010),StateNo = 1011 || Helper(1010),StateNo = 1012 || Helper(1010),StateNo = 1114 || Helper(1010),StateNo = 1115

[State -1, EX Reppuken]
type = ChangeState
value = 1030
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(21)
triggerall = (helper(10371), var(0)) && (helper(10371), var(1)) || (helper(10371), var(1)) && (helper(10371), var(2)) || (helper(10371), var(0)) && (helper(10371), var(2))
triggerall = RoundState = 2 && StateType != A
triggerall = ifelse(var(20) <= 0, power >= 500, power >= 0)
triggerall = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101]) || var(5)
trigger1 = NumHelper(1010) <= 0
trigger2 = NumHelper(1010) <= 1
trigger2 = Helper(1010),StateNo = 1011 || Helper(1010),StateNo = 1012 || Helper(1010),StateNo = 1114 || Helper(1010),StateNo = 1115

[State -1, Eliza Kick]
type = ChangeState
value = 1500
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(24)
triggerall = (helper(10371), var(3)) || (helper(10371), var(4)) || (helper(10371), var(5)) || (helper(10371), var(10)) || (helper(10371), var(11)) || (helper(10371), var(12))
triggerall = RoundState = 2 && StateType != A
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, Genocide Cutter]
type = ChangeState
value = 1200
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(23)
triggerall = (helper(10371), var(3)) || (helper(10371), var(4)) || (helper(10371), var(5)) || (helper(10371), var(10)) || (helper(10371), var(11)) || (helper(10371), var(12))
triggerall = RoundState = 2 && StateType != A
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, Alpha Counter(Kick)]
type = ChangeState
value = 750
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(20)
triggerall = (helper(10371), var(3)) || (helper(10371), var(4)) || (helper(10371), var(5)) || (helper(10371), var(10)) || (helper(10371), var(11)) || (helper(10371), var(12))
trigger1 = StateNo = 150 || StateNo = 152
trigger1 = RoundState = 2 && StateType != A
trigger1 = power >= 1000 && !var(20)

[State -1, Alpha Counter(Punch)]
type = ChangeState
value = 750
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(20)
triggerall = (helper(10371), var(0)) || (helper(10371), var(1)) || (helper(10371), var(2)) || (helper(10371), var(7)) || (helper(10371), var(8)) || (helper(10371), var(9))
trigger1 = StateNo = 150 || StateNo = 152
trigger1 = RoundState = 2 && StateType != A
trigger1 = power >= 1000 && !var(20)

[State -1, Joudan Yasha Gaeshi]
type = ChangeState
value = 1300
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(22)
triggerall = (helper(10371), var(0)) || (helper(10371), var(1)) || (helper(10371), var(2)) || (helper(10371), var(7)) || (helper(10371), var(8)) || (helper(10371), var(9))
triggerall = RoundState = 2 && StateType != A
trigger1 = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101])
trigger2 = var(5)

[State -1, Double Reppuken]
type = ChangeState
value = 1002
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(21)
triggerall = (helper(10371), var(2)) || (helper(10371), var(9)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101]) || var(5)
trigger1 = NumHelper(1010) <= 0
trigger2 = NumHelper(1010) <= 1
trigger2 = Helper(1010),StateNo = 1011 || Helper(1010),StateNo = 1012 || Helper(1010),StateNo = 1114 || Helper(1010),StateNo = 1115

[State -1, Med Reppuken]
type = ChangeState
value = 1001
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(21)
triggerall = (helper(10371), var(1)) || (helper(10371), var(8)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101]) || var(5)
trigger1 = NumHelper(1010) <= 0
trigger2 = NumHelper(1010) <= 1
trigger2 = Helper(1010),StateNo = 1011 || Helper(1010),StateNo = 1012 || Helper(1010),StateNo = 1114 || Helper(1010),StateNo = 1115

[State -1, Reppuken]
type = ChangeState
value = 1000
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(21)
triggerall = (helper(10371), var(0)) || (helper(10371), var(7)) 
triggerall = RoundState = 2 && StateType != A
triggerall = ctrl || StateNo = 40 || StateNo = 52 || (StateNo = [100,101]) || var(5)
trigger1 = NumHelper(1010) <= 0
trigger2 = NumHelper(1010) <= 1
trigger2 = Helper(1010),StateNo = 1011 || Helper(1010),StateNo = 1012 || Helper(1010),StateNo = 1114 || Helper(1010),StateNo = 1115

[State -1, Air Eliza Kick]
type = ChangeState
value = 1600
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(22)
triggerall = (helper(10371), var(3)) || (helper(10371), var(4)) || (helper(10371), var(5)) || (helper(10371), var(10)) || (helper(10371), var(11)) || (helper(10371), var(12)) 
triggerall = RoundState = 2 && StateType = A
triggerall = var(3)!=[1,2]
trigger1 = ctrl && pos y <= -30
trigger2 = (stateno=600 && movecontact=[1,4]) || (stateno=610 && movecontact=[1,4]) || (stateno=630 && movecontact=[1,4])

[State -1, Shippuken]
type = ChangeState
value = 1100
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(22)
triggerall = (helper(10371), var(0)) || (helper(10371), var(1)) || (helper(10371), var(2)) || (helper(10371), var(7)) || (helper(10371), var(8)) || (helper(10371), var(9)) 
triggerall = RoundState = 2 && StateType = A
triggerall = ctrl && pos y <= -30 || var(5)
triggerall = var(3)!=[1,2]
trigger1 = NumHelper(1010) <= 0
trigger2 = NumHelper(1010) <= 1
trigger2 = Helper(1010),StateNo = 1011 || Helper(1010),StateNo = 1012 || Helper(1010),StateNo = 1114 || Helper(1010),StateNo = 1115 

[State -1, Counter Movement]
type = ChangeState
value = 740
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(14)
triggerall = (helper(10371),command = "holdfwd") || (helper(10371),command = "holdback")
trigger1 = StateNo = 150 || StateNo = 152
trigger1 = RoundState = 2 && StateType != A
trigger1 = power >= 1000 && !var(20)

[State -1, Throw(Kick)]
type = ChangeState
value = 800
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = (helper(10371), var(3) && helper(10371), var(4)) || (helper(10371), var(4) && helper(10371), var(5)) || (helper(10371), var(3) && helper(10371), var(5))
trigger1 = (helper(10371),command = "holdfwd")|| (helper(10371),command = "holdback")
trigger1 = RoundState = 2 && StateType = S
trigger1 = ctrl

[State -1, Throw(Punch)]
type = ChangeState
value = 800
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = (helper(10371), var(0) && helper(10371), var(1)) || (helper(10371), var(1) && helper(10371), var(2)) || (helper(10371), var(0) && helper(10371), var(2))
trigger1 = (helper(10371),command = "holdfwd")|| (helper(10371),command = "holdback")
trigger1 = RoundState = 2 && StateType = S
trigger1 = ctrl

[State -1, Air Throw]
type = ChangeState
value = 900
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = (helper(10371), var(0) && helper(10371), var(1)) || (helper(10371), var(1) && helper(10371), var(2)) || (helper(10371), var(0) && helper(10371), var(2))
trigger1 = (command = "holdfwd" || command = "holdback")
trigger1 = RoundState = 2 && StateType = A
trigger1 = ctrl && pos y <= -30
trigger1 = statetype != S

[State -1, Roll Forward]
type = ChangeState
value = 710
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(14) 
triggerall = RoundState = 2 && StateType != A
trigger1 = (ctrl || (StateNo = [100,101])) && command = "holdfwd"







[State -1, Roll Back]
type = ChangeState
value = 715
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(14) 
triggerall = RoundState = 2 && StateType != A
trigger1 = (ctrl || (StateNo = [100,101])) && command = "holdback"

[State -1, Power Charge]
type = ChangeState
value = 730
trigger1 = command = "hold_b" && command = "hold_y"
trigger1 = RoundState = 2 && StateType != A
trigger1 = power < const(data.power) && power < PowerMax && !var(20)
trigger1 = ctrl || (StateNo = [100,101])



[State -1, MAX Mode]
type = ChangeState
value = 770
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(16) 
triggerall = RoundState = 2 && StateType != A
triggerall = var(20) <= 0 && Power >= 1000
trigger1 = ctrl || (Stateno = [100,101])

[State -1, Dodge]
type = ChangeState
value = 700
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(14) 
triggerall = RoundState = 2 && StateType != A
trigger1 = (ctrl || (StateNo = [100,101]))

[State -1, Falling Arc]
type = Changestate
value = 242
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(4) 
triggerall = (helper(10371),command != "holddown")
triggerall = command = "holdfwd"
triggerall = statetype != A
trigger1 = statetype = S
trigger1 = ctrl || (stateno=[100,101])

[State -1, Fudou Sakkatsu Uraken]
type = Changestate
value = 222
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(2) 
triggerall = (helper(10371),command != "holddown")
triggerall = command = "holdfwd"
triggerall = statetype != A
trigger1 = statetype = S
trigger1 = ctrl || (stateno=[100,101])

[State -1, Fudou Sakkatsu Uraken v2]
type = Changestate
value = 223
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371)
triggerall = helper(10371), var(2) 
triggerall = (helper(10371),command != "holddown")
triggerall = command = "holdfwd"
triggerall = statetype != A
trigger1 = statetype = S
trigger1 = ctrl || (stateno=[100,101])
trigger2 = var(4)

[State -1, Run Fwd]
type = ChangeState
value = 100
triggerall = var(59) <= 0
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

[State -1, Run Back]
type = ChangeState
value = 105
triggerall = var(59) <= 0
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl


[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(0) 
triggerall = (helper(10371),command != "holddown")

trigger1 = statetype != A
trigger1= ctrl || (stateno=[100,101])
trigger2= (StateNo = 200 || StateNo = 400 || StateNo = 430) && Time >=5

[State -1, Stand Medium Punch]
type = ChangeState
value = 210 + (Abs(P2BodyDist X) <= 15) * 1
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(1) 
triggerall = (helper(10371),command != "holddown")  
trigger1 = StateType != A
trigger1 = ctrl || (StateNo = [100,101])

[State -1, Stand Strong Punch]
type = ChangeState
value = 220 + (Abs(P2BodyDist X) <= 15) * 1
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(2) 
triggerall = (helper(10371),command != "holddown")
triggerall = command != "holdfwd" 
trigger1 = StateType != A
trigger1 = ctrl || (StateNo = [100,101])

[State -1, Stand Light Kick]
type = ChangeState
value = 230 + (Abs(P2BodyDist X) <= 15) * 1
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(3) 
triggerall = (helper(10371),command != "holddown")
trigger1 = statetype != A
trigger1= ctrl || (stateno=[100,101])

[State -1, Stand Medium Kick]
type = ChangeState
value = 240 + (Abs(P2BodyDist X) <= 18) * 1
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(4) 
triggerall = (helper(10371),command != "holddown")
triggerall = command != "holdfwd"
trigger1 = statetype != A
trigger1= ctrl || (stateno=[100,101])

[State -1, Standing Strong Kick]
type = ChangeState
value = 250 + (Abs(P2BodyDist X) <= 18) * 1
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(5) 
triggerall = (helper(10371),command != "holddown")
trigger1 = statetype != A
trigger1= ctrl || (stateno=[100,101])

[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(0) 
triggerall = (helper(10371),command = "holddown")
triggerAll = StateType != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2= (StateNo = 200 || StateNo = 400 || StateNo = 430) && Time >=5

[State -1, Crouching Medium Punch]
type = ChangeState
value = 410
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(1) 
triggerall = (helper(10371),command = "holddown")
triggerAll = StateType != A
trigger1 = ctrl || (StateNo = [100,101])

[State -1, Crouching Strong Punch]
type = ChangeState
value = 420
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(2) 
triggerall = (helper(10371),command = "holddown")
triggerAll = StateType != A
trigger1 = ctrl || (StateNo = [100,101])

[State -1, Crouching Light Kick]
type = ChangeState
value = 430
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(3) 
triggerall = (helper(10371),command = "holddown")
triggerAll = StateType != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2= (StateNo = 200 || StateNo = 400 || StateNo = 430) && Time >=5

[State -1, Crouching Medium Kick]
type = ChangeState
value = 440
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(4) 
triggerall = (helper(10371),command = "holddown")
triggerAll = StateType != A
trigger1 = ctrl || (StateNo = [100,101])

[State -1, Crouching Strong Kick]
type = ChangeState
value = 450
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(5) 
triggerall = (helper(10371),command = "holddown")
triggerAll = StateType != A
trigger1 = ctrl || (StateNo = [100,101])

[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(0) 
triggerall = vel x != 0
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Light Punch(Neutral)]
type = ChangeState
value = 601
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(0) 
triggerall = vel x = 0
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Med Punch]
type = ChangeState
value = 610
triggerall = var(59) <= 0
triggerall = !IsHelper(10371) 
triggerall = numhelper(10371) 
triggerall = helper(10371), var(1) 
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Strong Punch]
type = ChangeState
value = 620
triggerall = !IsHelper(10371) ;Always add this as well!
triggerall = numhelper(10371) ;Prevent debug flood.
triggerall = helper(10371), var(2) ; The buffered version of HP
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Light Kick]
type = ChangeState
value = 630
triggerall = !IsHelper(10371) ;Always add this as well!
triggerall = numhelper(10371) ;Prevent debug flood.
triggerall = helper(10371), var(3) ; The buffered version of LK
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Med Kick]
type = ChangeState
value = 640
triggerall = !IsHelper(10371) ;Always add this as well!
triggerall = numhelper(10371) ;Prevent debug flood.
triggerall = helper(10371), var(4) ; The buffered version of MK
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Jump Strong Kick]
type = ChangeState
value = 650
triggerall = !IsHelper(10371) ;Always add this as well!
triggerall = numhelper(10371) ;Prevent debug flood.
triggerall = helper(10371), var(5) ; The buffered version of HK
trigger1 = statetype = A
trigger1 = ctrl

[State -1, Taunt]
type = ChangeState
value = 195
triggerall = !IsHelper(10371) ;Always add this as well!
triggerall = numhelper(10371) ;Prevent debug flood.
triggerall = helper(10371), var(6) ; The buffered version of Start
triggerall = StateType != A
triggerall = StateNo != [200,699]
trigger1 = ctrl || (StateNo = [100,101])
trigger2 = var(5)
