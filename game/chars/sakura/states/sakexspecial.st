; _________________________________
;| Sakura by Phantom.of.the.Server |
; ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
;============================================================================================
;===================================<EX SPECIAL STATES>======================================
;============================================================================================

;======================<EX HADOUKEN>=============================
[Statedef 1010]
type = S
physics = S
movetype = A
anim = 1010
ctrl = 0
velset = 0, 0
poweradd = -500
sprpriority = 1
facep2 = 1

[State 1010, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1010, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1010, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(-19 * const(size.xscale)), ceil(-63 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1010, Width]
type = width
trigger1 = anim = 1010 && animelemtime(5) = -1
value = ceil(30 * const(size.xscale))

[State 1010, focus]
type = helper
trigger1 = animelemtime(2) >= 0 && animelemtime(5) < 0 && !numhelper(1002)
helpertype = normal
stateno = 1002
ID = 1002
name = "Hadouken Charge"
postype = p1
ownpal = 1

[State 1010, Correct Projectile Trade]
type = hitby
trigger1 = anim = 1010 && animelem = 5
value = SCA, AA, AT
time = 1

[State 1010, Hadoushou]
type = helper
trigger1 = anim = 1010 && animelem = 5
helpertype = normal
stateno = 1015
ID = 1015
name = "Hadoushou"
postype = p1
size.xscale = 0.5
size.yscale = 0.5
ownpal = 1

[State 1010, Snd]
type = playsnd
trigger1 = anim = 1010 && animelem = 5
value = 3, 5
channel = 0
[State 1010, Snd]
type = playsnd
trigger1 = anim = 1010 && animelem = 5
value = 5, 0

[State 1010, End]
type = changeanim
triggerall = time >= 29
triggerall = anim = 1010 && animelemtime(5) >= 0
trigger1 = !numhelper(1015)
trigger2 = numhelper(1015)
trigger2 = helper(1015), animelemtime(13) >= 0
trigger3 = time >= 60
value = 1011

[State 1010, End]
type = changestate
trigger1 = anim = 1011 && !animtime
value = 0
ctrl = 1


;======================<EX TENGYOU HADOUKEN>=============================
[Statedef 1030]
type = S
physics = S
movetype = A
anim = 1030
ctrl = 0
velset = 0, 0
poweradd = -500
sprpriority = 1
facep2 = 1

[State 1030, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1030, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1030, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(-8 * const(size.xscale)), ceil(-57 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1030, focus]
type = helper
trigger1 = animelemtime(2) >= 0 && animelemtime(5) < 0 && !numhelper(1024)
helpertype = normal
stateno = 1024
ID = 1024
name = "Hadouken Charge"
postype = p1
ownpal = 1

[State 1030, Correct Projectile Trade]
type = hitby
trigger1 = anim = 1030 && animelem = 5
value = SCA, AA, AT
time = 1

[State 1030, Hadoushou]
type = helper
trigger1 = anim = 1030 && animelem = 5
helpertype = normal
stateno = 1015
ID = 1035
name = "Hadoushou"
postype = p1
size.xscale = 0.5
size.yscale = 0.5
ownpal = 1

[State 1030, Snd]
type = playsnd
trigger1 = anim = 1030 && animelem = 5
value = 3, 5
channel = 0
[State 1030, Snd]
type = playsnd
trigger1 = anim = 1030 && animelem = 5
value = 5, 0

[State 1030, End]
type = changeanim
triggerall = time >= 29
triggerall = anim = 1030 && animelemtime(5) >= 0
trigger1 = !numhelper(1035)
trigger2 = numhelper(1035)
trigger2 = helper(1035), animelemtime(13) >= 0
trigger3 = time >= 60
value = 1031

[State 1030, End]
type = changestate
trigger1 = anim = 1031 && !animtime
value = 0
ctrl = 1


;======================<EX SHOUOUKEN>=============================
[Statedef 1110]
type = S
physics = N
movetype = A
anim = 1110
ctrl = 0
velset = 0, 0
poweradd = -500
facep2 = 1
sprpriority = 1

[State 1110, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1110, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1110, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(-17 * const(size.xscale)), ceil(-67 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1110, Vel]
type = velset
trigger1 = anim = 1110 && animelem = 2
x = 7.50

[State 1110, Steps]
type = playsnd
trigger1 = anim = 1110
trigger1 = animelem = 3 || animelem = 6
value = 0, ifelse((animelem = 3), 103, 106)

[State 1110, HB]
type = hitby
trigger1 = numhelper(1115)
time = 1
value = SCA, AA, AT
ignorehitpause = 1

[State 1110, Shield]
type = helper
trigger1 = anim = 1110 && animelem = 2
helpertype = normal
stateno = 1115
ID = 1115
name = "Projectile Shield"
size.xscale = 0.75 * const(size.xscale)
size.yscale = 0.75 * const(size.yscale)
postype = p1
ownpal = 1

[State 1110, Snd]
type = playsnd
trigger1 = anim = 1110 && animelem = 2
value = 4, 12
channel = 0

[State 1110, hitrunning]
type = hitdef
trigger1 = var(15) < 2
trigger1 = animelem = 2 && anim = 1110
attr = S, SA
damage = 30, 4
animtype = Hard
guardflag = M
hitflag = MAF
priority = 4, Hit
pausetime = 4, 4
guard.pausetime = 8, 8
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 30) * (var(36) := 60), var(37) := -55
hitsound = -1 + 0 * (var(31) := 3)
guardsound = -1
ground.type = Low
ground.slidetime = 18
ground.hittime = 18
ground.velocity = 0, 0
air.type = Low
air.velocity = -2, 0
getpower = 0
givepower = 40, 40
forcestand = 1
envshake.time = 10
envshake.ampl = 1
envshake.freq = 180
yaccel = 0.4850
forcestand = 1

[State 1110, Anim]
type = changeanim
trigger1 = anim = 1110
trigger1 = animelemtime(2) >= 0
trigger1 = movecontact || movereversed
value = 1111

[State 1110, Hit Low]
type = hitdef
trigger1 = anim = 1111
trigger1 = animelem = 2 || animelem = 4
trigger1 = var(15) < 2
attr = S, SA
damage = 30, 4
animtype = Hard
guardflag = M
hitflag = MAF
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 30) * (var(36) := 60), var(37) := ifelse((animelem = 4), -61, -30)
hitsound = -1 + 0 * (var(31) := 3)
guardsound = -1
ground.type = Low
ground.slidetime = 18
ground.hittime = 18
ground.velocity = 0, 0
air.type = Low
air.velocity = -2, 0
getpower = 0
givepower = 40, 40
forcestand = 1
envshake.time = 10
envshake.ampl = 1
envshake.freq = 180
air.fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
forcestand = 1

[State 1100, Hit High]
type = hitdef
trigger1 = anim = 1111
trigger1 = animelem = 1 || animelem = 3
trigger1 = var(15) < 3
attr = S, SA
damage = 30, 4
animtype = Hard
guardflag = M
hitflag = MAF
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 30) * (var(36) := 60), var(37) := ifelse((animelem = 5), -61, -30)
hitsound = -1 + 0 * (var(31) := 3)
guardsound = -1
ground.type = High
ground.slidetime = 18
ground.hittime = 18
ground.velocity = 0, 0
air.type = Low
air.velocity = -2, 0
getpower = 0
givepower = 40, 40
forcestand = 1
envshake.time = 10
envshake.ampl = 1
envshake.freq = 180
air.fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
forcestand = 1

[State 1110, Hit Final]
type = hitdef
trigger1 = anim = 1111
trigger1 = animelem = 5
trigger1 = var(15) < 4
ID = 1110
attr = S, SA
damage = 20, 4
animtype = Diagup
guardflag = M
hitflag = MAF
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 40) * (var(36) := 70), var(37) := -92
hitsound = -1 + 0 * (var(31) := 3)
guardsound = -1
ground.type = High
ground.slidetime = 18
ground.hittime = 18
ground.velocity = -2.5, -11.0
air.type = Low
air.velocity = -2.5, -11.0
ground.cornerpush.veloff = 0
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = 1
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
forcestand = 1

[State 1110, Type]
type = statetypeset
trigger1 = anim = 1111
statetype = S
physics = S

[State 1110, Missed]
type = changestate
trigger1 = anim = 1110 && animelemtime(2) >= 0 && !movehit
trigger1 = time >= 40
value = 1112

[State Idle]
type = statetypeset
trigger1 = anim = 1111 && animelemtime(6) >= 0
movetype = I

[State 1110, End]
type = changestate
trigger1 = anim = 1111 && !animtime
value = 0
ctrl = 1


;--- BRAKE ---
[Statedef 1112]
type = S
physics = S
movetype = I
anim = 1112
ctrl = 0
sprpriority = 1

[State 1112, Snd]
type = playsnd
trigger1 = animelem = 2
value = 3, 7
channel = 0

[State 1112, Snd]
type = playsnd
trigger1 = animelem = 2
value = 0, 101

[State 1112, Dust]
type = explod
trigger1 = animelem = 2
anim = 7103
ID = 7103
sprpriority = 3
postype = p1
pos = ceil(18 * const(size.xscale)), 0
vel = 2, 0
removetime = -2
ownpal = 1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1

[State 1112, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX SHUNPUUKYAKU>=============================
[Statedef 1210]
type = S
physics = S
movetype = A
anim = 1200
ctrl = 0
velset = 0, 0
poweradd = -500
facep2 = 1
sprpriority = 1

[State 1210, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1210, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1210, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(-2 * const(size.xscale)), ceil(-24 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1210, Snd]
type = playsnd
trigger1 = anim = 1200 && animelem = 5
value = 4, 15
channel = 0

[State 1210, Snd]
type = playsnd
trigger1 = anim = 1200 && animelem = 5
value = 0, 40
persistent = 0
[State 1210, Dust]
type = helper
trigger1 = anim = 1200 && animelem = 5
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1
persistent = 0

[State 1210, Anim]
type = changeanim
trigger1 = anim = 1200 && !animtime
value = 1210

[State 1210, Vel]
type = velset
trigger1 = anim = 1200 && animelem = 5
x = 4.5
y = -8.0

[State 1210, Type]
type = statetypeset
trigger1 = anim = 1200 && animelemtime(5) >= 0
trigger2 = anim = 1210
statetype = A
physics = N

[State 1210, Accel]
type = veladd
trigger1 = anim = 1200 && animelemtime(5) >= 0
trigger2 = anim = 1210
y = 0.50

[State 1210, Snd]
type = playsnd
trigger1 = anim = 1210
trigger1 = animelem = 2 || animelem = 6 || animelem = 10 || animelem = 14 || animelem = 18
value = 1, 5
channel = 1

[State 1210, Hit]
type = hitdef
trigger1 = var(15) < 5
trigger1 = anim = 1210 && animelem = 3 || animelem = 7 || animelem = 11 || animelem = 15 || animelem = 19
attr = A, SA
damage = 34, 7
animtype = Hard
guardflag = MA
hitflag = MAF
priority = 4, Hit
pausetime = 8, 8
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 40) * (var(36) := 82), var(37) := -44
hitsound = -1 + 0 * (var(31) := 6)
guardsound = -1
ground.type = High
ground.slidetime = 18
ground.hittime = 18
ground.velocity = -7, 0
air.type = Low
air.velocity = -5, -5
getpower = 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = 1
envshake.freq = 180
air.fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
forcestand = 1

[State 1210, EX Renkyaku]
type = changestate
trigger1 = var(1) = 1
trigger1 = command = "214kk+"
trigger1 = power >= 500 && var(20) <= 60
trigger1 = anim = 1210
trigger1 = vel y > 0 && (pos y > -vel y)
value = 1230

[State 1210, Renkyaku]
type = changestate
trigger1 = var(1) = 1
trigger1 = command = "214k+"
trigger1 = anim = 1210
trigger1 = vel y > 0 && (pos y > -vel y)
value = 1220

[State 1210, End]
type = changeanim
trigger1 = anim = 1210
trigger1 = vel y > 0 && (pos y > -vel y)
value = 1205

[State 1210, Vel]
type = velset
trigger1 = anim = 1205
x = 0
y = 0

[State 1210, Pos]
type = posset
trigger1 = anim = 1205
y = 0

[State 1210, Type]
type = statetypeset
trigger1 = anim = 1205
statetype = S
physics = S

[State 1210, Snd]
type = playsnd
trigger1 = anim = 1205
value = 0, 52
persistent = 0
[State 1210, Dust]
type = explod
trigger1 = anim = 1205
anim = 7102
ID = 7102
sprpriority = -2
postype = p1
scale = 0.5, 0.5
ownpal = 1
persistent = 0
pausemovetime = -1
supermovetime = -1

[State Idle]
type = statetypeset
trigger1 = anim = 1205
movetype = I

[State 1210, End]
type = changestate
trigger1 = anim = 1205 && !animtime
value = 0
ctrl = 1


;======================<EX SHUNPUU RENKYAKU>=============================
[Statedef 1230]
type = S
physics = S
movetype = A
anim = 1220
ctrl = 0
velset = 0, 0
poweradd = -500
sprpriority = 1

[State 1230, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1230, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1230, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(48 * const(size.xscale)), ceil(-48 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1230, Width]
type = width
trigger1 = animelemtime(4) = -1
value = ceil(25 * const(size.xscale)), 0

[State 1230, Snd]
type = playsnd
trigger1 = time = 1
value = 0, 52

[State 1230, Dust]
type = explod
trigger1 = !time
anim = 7102
ID = 7102
sprpriority = -2
postype = p1
pos = ceil(15 * const(size.xscale)), 0
scale = 0.5, 0.5
ownpal = 1
pausemovetime = -1
supermovetime = -1

[State 1230, Stop]
type = velset
trigger1 = 1
y = 0
[State 1230, Pos]
type = posset
trigger1 = 1
y = 0

[State 1230, Snd]
type = playsnd
trigger1 = animelem = 4
value = 3, 6
channel = 0
[State 1230, Snd]
type = playsnd
trigger1 = animelem = 4
value = 1, 6
channel = 1

[State 1230, Hit]
type = hitdef
trigger1 = var(15) < 2
trigger1 = animelem = 4
ID = 1230
attr = S, SA
damage = 21, 7
animtype = Back
guardflag = M
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 55) * (var(36) := 115), var(37) := -57
hitsound = -1 + 0 * (var(31) := 6)
guardsound = -1
ground.type = High
ground.slidetime = 18
ground.hittime = 18
ground.velocity = -12, -4.25
air.type = Low
air.velocity = -12, -4.25
ground.cornerpush.veloff = 0
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = 6
fall = 1
fall.recover = 1
fall.recovertime = 120
airguard.ctrltime = 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
forcestand = 1
yaccel = 0.4850

[State 1230, Wall Bounce]
type = targetstate
trigger1 = movehit && numtarget(1230)
trigger1 = (target(1230), stateno = 5000) || (target(1230), stateno = 5010) || (target(1230), stateno = 5020)
value = 1111230
ID = 1230
ignorehitpause = 1

[State 1230, Juggle Reset]
type = varset
trigger1 = movehit = 1
trigger1 = numtarget(1230)
trigger1 = target(1230), stateno = 1111230
var(15) = 0
ignorehitpause = 1

[State Idle]
type = statetypeset
trigger1 = animelemtime(5) >= 0
movetype = I

[State 1230, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;========================<KICKED by EX SHUNPUU R.K.>=============================
;--- Hit Pause ---
[Statedef 1111230]
type = A
movetype = H
physics = N
velset = 0, 0

[State 1111230, Anim]
type = changeanim
trigger1 = 1
value = 5012

[State 1111230, End]
type = changestate
trigger1 = hitshakeover
value = 1111231


;--- Falling ---
[Statedef 1111231]
type = A
movetype = H
physics = N

[State 1111231, Accel]
type = veladd
trigger1 = 1
y = gethitvar(yaccel) * 0.67

[State 1111231, Vel]
type = hitvelset
trigger1 = !time
x = 1
y = 1

[State 1111231, screen]
type = screenbound
trigger1 = 1
value = 1
movecamera = (vel y < 0), 0

[State 1111231, Push]
type = playerpush
trigger1 = 1
value = 0

[State 1111231, Anim]
type = changeanim
trigger1 = !time
value = 5030

[State 1111231, Bounce]
type = changestate
trigger1 = time >= 4
trigger1 = backedgebodydist <= 0 || frontedgebodydist <= 0
value = 1111232

[State 1111231, End]
type = selfstate
trigger1 = vel y > 0 && (pos y > -vel y)
value = 5100


;--- Hitting Wall ---
[Statedef 1111232]
type = A
movetype = H
physics = N

[State 1111232, turn]
type = turn
trigger1 = !time
trigger1 = frontedgedist < backedgedist

[State 1111232, Pos]
type = posadd
trigger1 = 1
x = -backedgebodydist

[State 1111232, Pos]
type = posfreeze
trigger1 = 1
x = 1
y = 1

[State 1111232, screen]
type = screenbound
trigger1 = 1
value = 1
movecamera = 0, 0

[State 1111232, Push]
type = playerpush
trigger1 = 1
value = 0

[State 1111232, Anim]
type = changeanim
trigger1 = 1
value = 5000

[State 1111232, Snd]
type = playsnd
trigger1 = !time
value = f7, 2

[State 1111232, FX]
type = explod
trigger1 = !time
anim = f72
postype = p1
pos = -const(size.air.back), const(size.mid.pos.y)
sprpriority = -5
ownpal = 1

[State 1111232, End]
type = changestate
trigger1 = time >= 4
value = 1111233


;--- Falling ---
[Statedef 1111233]
type = A
movetype = H
physics = N

[State 1111233, turn]
type = turn
trigger1 = !time

[State 1111233, Vel]
type = velset
trigger1 = !time
x = ((enemynear, pos x - pos x) * facing + 40) / 36.0
y = (pos y + 0.5 * 0.4850 * 36 ** 2) / -36.0

[State 1111233, Accel]
type = veladd
trigger1 = 1
y = 0.4850;yaccel
[State 1111233, Vel]
type = velset
trigger1 = !time
trigger1 = vel x != [-9, 0]
x = ifelse(vel x < -9, -9, 0)

[State 1111233, Anim]
type = changeanim
trigger1 = !time
value = ifelse(selfanimexist(5051), 5051, 5030)
[State 1111233, Anim]
type = changeanim
trigger1 = anim = 5030 && !animtime
value = 5050
[State 1111233, Anim]
type = changeanim
trigger1 = vel y > -3 && anim = 5051
value = 5061

[State 1111233, screen]
type = screenbound
trigger1 = 1
value = 1
movecamera = 0, 0

[State 1111233, Recover]
type = selfstate
trigger1 = alive
trigger1 = command = "recovery"
trigger1 = vel y > 0 && pos y >= const(movement.air.gethit.groundrecover.ground.threshold)
value = 5200

[State 1111233, End]
type = selfstate
trigger1 = vel y > 0 && (pos y > -vel y)
value = 5100


;======================<EX KUUCHUU SHUNPUUKYAKU>=============================
[Statedef 1260]
type = A
physics = N
movetype = A
anim = 1260
ctrl = 0
velset = (vel x + 2.0), (vel y)
poweradd = -500
sprpriority = 1

[State 1260, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1260, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1260, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(8 * const(size.xscale)), ceil(-48 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1260, Snd]
type = playsnd
trigger1 = animelem = 1
value = ifelse(vel y < 0, 4, 3), ifelse(vel y < 0, 15, 5)
channel = 0

[State 1260, Accel]
type = veladd
trigger1 = 1
y = ifelse(animelemtime(15) >= 0 || vel y < 0, 0.50, 0.25)

[State 1260, Snd]
type = playsnd
trigger1 = animelem = 3 || animelem = 7 || animelem = 11
value = 1, 5
channel = 1

[State 1260, Hit]
type = hitdef
trigger1 = var(15) < 3
trigger1 = animelem = 4 || animelem = 8 || animelem = 12
attr = A, SA
damage = ifelse(movehit, 35, 80), 7
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 40) * (var(36) := 82), var(37) := -44
hitsound = -1 + 0 * (var(31) := 6)
guardsound = -1
ground.type = High
ground.slidetime = 18
ground.hittime = 18
ground.velocity = -4, -4
air.type = Low
air.velocity = -4, -4
ground.cornerpush.veloff = 0
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = 1
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
forcestand = 1

[State 1260, posfix]
type = posadd
trigger1 = animelem = 15
x = ceil(10 * const(size.xscale))
y = -5
[State 1260, Type]
type = statetypeset
trigger1 = animelemtime(13) >= 0
movetype = I

[State 1260, End]
type = changestate
trigger1 = vel y > 0 && pos y > -vel y
value = 1259


;========<EX TAUNT>==========
[Statedef 1195]
type = S
movetype = A
physics = S
anim = 1195
velset = 0, 0
sprpriority = 1
poweradd = -500
ctrl = 0
sprpriority = 1

[State 1195, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1195, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1195, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(5 * const(size.xscale)), ceil(-67 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1195, Hit]
type = hitdef
trigger1 = var(15) < 5
trigger1 = animelem = 4
attr = S, SA
damage = 25, 0
animtype = Hard
guardflag = M
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (var(33) := 8012)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 0) * (var(36) := 30), var(37) := -79
hitsound = -1 + 0 * (var(31) := 11)
guardsound = -1
ground.type = High
ground.slidetime = 18
ground.hittime = 18
ground.velocity = -20, 0
air.velocity = -9, -5
getpower = 0
givepower = 40, 40
forcestand = 1
ground.cornerpush.veloff = 0
air.cornerpush.veloff = 0
airguard.cornerpush.veloff = 0

[State 1195, Snd]
type = playsnd
trigger1 = animelem = 4
value = 4, 4
channel = 0

[State Idle]
type = statetypeset
trigger1 = animelemtime(13) >= 0
movetype = I

[State 1195, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX OUKA KYAKU>=============================
[Statedef 1410]
type = A
physics = N
movetype = A
anim = 1400
ctrl = 0
velset = 0, 0
poweradd = -500
sprpriority = 1

[State 1410, Custom Combo End]
type = palfx
trigger1 = !time
trigger1 = var(20) > 0
trigger1 = (var(20) := 0) || (var(15) := 0) || 1
time = 1

[State 1410, Strength]
type = varset
trigger1 = var(10) != 4
var(10) = 4
ignorehitpause = 1

[State 1410, ExFX]
type = explod
trigger1 = !time
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(25 * const(size.xscale)), ceil(-42 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1410, Snd]
type = playsnd
trigger1 = animelem = 3
value = 3, 2
channel = 0
[State 1410, Snd]
type = playsnd
trigger1 = animelem = 3
value = 1, 6
channel = 1

[State 1410, Freeze]
type = velset
trigger1 = animelemtime(3) < 0
x = 0
y = 0
[State 1410, Vel]
type = velset
trigger1 = animelem = 3
x = 10
y = 8

[State 1410, Hit]
type = hitdef
trigger1 = var(15) < 2
trigger1 = animelem = 3
attr = A, SA
damage = 84, 7
animtype = Hard
guardflag = HA
hitflag = MAFD
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (var(33) := 8013)
guard.sparkno = -1 + 0 * (var(34) := 8001)
sparkxy = -10 + 0 * (var(35) := 25) * (var(36) := 63), var(37) := -16
hitsound = -1 + 0 * (var(31) := 6)
guardsound = -1
ground.type = High
ground.slidetime = 18
ground.hittime = 18
ground.velocity = -10, 0
air.type = Low
air.velocity = -4, 2
down.velocity = 0, 0
getpower = 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = 1
envshake.freq = 180
air.fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
forcestand = 1

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0 && (pos y > -vel y)
value = 1405
