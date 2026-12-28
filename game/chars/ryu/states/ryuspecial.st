; ______________________________
;| Ryu by Phantom.of.the.Server |
; ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
;============================================================================================
;=====================================<SPECIAL STATES>=======================================
;============================================================================================

;======================<HADOU KEN>=============================
[Statedef 1000]
type = S
physics = S
movetype = A
anim = 1000
ctrl = 0
velset = 0, 0
poweradd = 50 * map(meterscaling)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1000, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_z), 2, ifelse(map(str_y), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1000, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(p2statetype = L, 0, ifelse((p2movetype = H || random < 500), 2, ifelse(random < 500, 1, 0)))
ignorehitpause = 1

[State 1000, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1000, Width]
type = width
trigger1 = animelemtime(5) = -1
value = 20, 0

[State 1000, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 5
value2 = SCA, AA, AT
time = 1

[State 1000, Hadouken]
type = helper
trigger1 = animelem = 5
helpertype = normal
stateno = 1005
ID = 1005
name = "Hadouken"
postype = p1
pos = 80, -67
size.xscale = 0.5
size.yscale = 0.5
ownpal = 1

[State 1000, Sound]
type = playsnd
trigger1 = animelem = 3
value = ifelse(var(1) = 2, 14, 4), ifelse(var(1) = 2, 0, 0)
channel = 0
freqmul = 0.98 + (random / 25000.0)

[State 1000, Sound]
type = playsnd
trigger1 = animelem = 5
value = 6, ifelse(var(1) = 2, 8, 0)

[State 1000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX HADOU KEN>=============================
[Statedef 1010]
type = S
physics = S
movetype = A
anim = 1010
ctrl = 0
velset = 0, 0
poweradd = -500
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1010, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1010, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 1010, EX FX]
type = playsnd
trigger1 = !time
value = 7, 6

[State 1010, EX FX]
type = explod
trigger1 = !time
trigger1 = 1 || map(exflash) := 30
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(-16 * const(size.xscale)), ceil(-67 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1010, Width]
type = width
trigger1 = animelemtime(5) = -1
value = 20, 0

[State 1010, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 5
value2 = SCA, AA, AT
time = 1

[State 1010, Hadouken]
type = helper
trigger1 = animelem = 5
helpertype = normal
stateno = 1015
ID = 1015
name = "Hadouken"
postype = p1
pos = 80, -67
size.xscale = 0.5
size.yscale = 0.5
ownpal = 1

[State 1010, Sound]
type = playsnd
trigger1 = animelem = 3
value = ifelse(var(1) = 2, 14, 4), ifelse(var(1) = 2, 0, 3)
channel = 0

[State 1010, Sound]
type = playsnd
trigger1 = animelem = 5
value = 6, ifelse(var(1) = 2, 8, 0)

[State 1010, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<SHAKUNETSU HADOU KEN>=============================
[Statedef 1020]
type = S
physics = S
movetype = A
anim = 1020
ctrl = 0
velset = 0, 0
poweradd = 50 * map(meterscaling)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1020, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_z), 2, ifelse(map(str_y), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1020, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(ai_combowindow) = [14, 19], 0, ifelse(map(ai_combowindow) = [20, 25] || random < 500, 1, 2))
ignorehitpause = 1

[State 1020, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1020, Width]
type = width
trigger1 = animelemtime(6) = -1
value = 20, 0

[State 1020, Anim]
type = changeanim
triggerall = animelem = 5
trigger1 = map(strength) = 0 && time < 10
trigger2 = map(strength) = 1 && time < 16
trigger3 = map(strength) = 2 && time < 22
value = 1020
elem = 3

[State 1020, FX]
type = helper
trigger1 = animelem = 3 && !numhelper(1024)
helpertype = normal
stateno = 1024
ID = 1024
name = "Shakunetsu Charge"
postype = p1
ownpal = 1

[State 1020, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 6
value2 = SCA, AA, AT
time = 1

[State 1020, Hadouken]
type = helper
trigger1 = animelem = 6
helpertype = normal
stateno = 1025
ID = 1025
name = "Shakunetsu Hadouken"
postype = p1
pos = 78, -68
ownpal = 1
size.xscale = ifelse(map(strength) = 2, 0.5, ifelse(map(strength) = 1, 0.45, 0.4))
size.yscale = ifelse(map(strength) = 2, 0.5, ifelse(map(strength) = 1, 0.45, 0.4))

[State 1020, Sound]
type = playsnd
trigger1 = animelem = 2
value = ifelse(var(1) = 2, 13, 3), ifelse(var(1) = 2, 8, 12)
channel = 0
persistent = 0

[State 1020, Sound]
type = playsnd
trigger1 = animelem = 6
value = ifelse(var(1) = 2, 14, 4), 3
channel = 0

[State 1020, Sound]
type = playsnd
trigger1 = animelem = 6
value = 6, ifelse(var(1) = 2, 8, 0)

[State 1020, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX SHAKUNETSU HADOU KEN>=============================
[Statedef 1030]
type = S
physics = S
movetype = A
anim = 1020
ctrl = 0
velset = 0, 0
poweradd = -500
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1030, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1030, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 1030, EX FX]
type = playsnd
trigger1 = !time
value = 7, 6

[State 1030, EX FX]
type = explod
trigger1 = !time
trigger1 = 1 || map(exflash) := 30
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(-22 * const(size.xscale)), ceil(-48 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1030, Width]
type = width
trigger1 = animelemtime(6) = -1
value = 20, 0

[State 1030, Anim]
type = changeanim
trigger1 = animelem = 5
trigger1 = time < 16
value = 1020
elem = 3

[State 1030, FX]
type = helper
trigger1 = animelem = 3 && !numhelper(1024)
helpertype = normal
stateno = 1024
ID = 1024
name = "Shakunetsu Charge"
postype = p1
ownpal = 1

[State 1030, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 6
value2 = SCA, AA, AT
time = 1

[State 1030, Hadouken]
type = helper
trigger1 = animelem = 6
helpertype = normal
stateno = 1035
ID = 1035
name = "Shakunetsu Hadouken"
postype = p1
pos = 78, -68
ownpal = 1
size.xscale = 0.5
size.yscale = 0.5

[State 1030, Sound]
type = playsnd
trigger1 = animelem = 2
value = ifelse(var(1) = 2, 13, 3), ifelse(var(1) = 2, 8, 12)
channel = 0
persistent = 0

[State 1030, Sound]
type = playsnd
trigger1 = animelem = 6
value = ifelse(var(1) = 2, 14, 4), 3
channel = 0

[State 1030, Sound]
type = playsnd
trigger1 = animelem = 6
value = 6, ifelse(var(1) = 2, 8, 0)

[State 1030, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;========================<BURNED>=============================
[Statedef 7697]
type = U
physics = N
movetype = H
velset = 0, 0

[State 7697, End]
type = selfstate
trigger1 = !selfanimexist(7697)
value = 5020

[State 7697, Type]
type = statetypeset
trigger1 = statetype != A
trigger1 = gethitvar(fall) || gethitvar(yvel) || pos y || vel y
statetype = A

[state 7697, Anim]
type = changeanim
trigger1 = !time
trigger1 = gethitvar(animtype) != [3,5]
value = ifelse((gethitvar(airtype) = 1), 5000, 5010) + gethitvar(animtype)

[state 7697, Anim]
type = changeanim
trigger1 = !time
trigger1 = gethitvar(animtype) = [3,5]
value = 5030

[state 7697, Anim]
type = changeanim
trigger1 = !time
trigger1 = (gethitvar(animtype) = [4,5]) && (selfanimexist(5047 + gethitvar(animtype)))
value = 5047 + gethitvar(animtype)

[state 7697, Anim]
type = changeanim
trigger1 = !hitshakeover
value = anim

[State 7697, Anim]
type = changeanim
trigger1 = hitshakeover
trigger1 = anim != 7697
value = 7697

[State 7697, Accel]
type = veladd
trigger1 = hitshakeover
trigger1 = statetype = A
y = gethitvar(yaccel)

[State 7697, Vel]
type = hitvelset
trigger1 = hitshakeover
x = 1
y = 1
persistent = 0

[State 7697, End]
type = selfstate
trigger1 = hitshakeover
trigger1 = vel y > 0
trigger1 = !hitfall
value = 5040

[State 7697, Recover]
type = selfstate
triggerall = vel y > 0
triggerall = pos y >= const(movement.air.gethit.groundrecover.ground.threshold)
triggerall = alive
triggerall = canrecover
trigger1 = command = "recovery"
value = 5200

[State 7697, End]
type = selfstate
trigger1 = vel y > 0
trigger1 = pos y >= 25
value = 5100


;======================<CHARGED HADOUKEN>=============================
[Statedef 1040]
type = S
physics = S
movetype = A
anim = 1040
ctrl = 0
velset = 0, 0
poweradd = 50 * map(meterscaling)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1040, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_z), 2, ifelse(map(str_y), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1040, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse((p2movetype = H || random < 500), 2, ifelse(random < 500, 1, 0))
ignorehitpause = 1

[State 1040, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1040, Denjin Renki]
type = mapset
map = "denjinrenki"
trigger1 = 1
value = 0

[State 1040, Width]
type = width
trigger1 = animelemtime(5) = -1
value = 20, 0

[State 1040, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 5
value2 = SCA, AA, AT
time = 1

[State 1040, Hadouken]
type = helper
trigger1 = animelem = 5
helpertype = normal
stateno = 1045
ID = 1045
name = "Hadouken"
postype = p1
pos = 80, -67
size.xscale = 0.5
size.yscale = 0.5
ownpal = 1

[State 1040, Sound]
type = playsnd
trigger1 = animelem = 3
value = 4, 13
channel = 0

[State 1040, Sound]
type = playsnd
trigger1 = animelem = 5
value = 6, ifelse(var(1) = 2, 8, 0)

[State 1040, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;==============================<HADOU NO KAMAE>==============================
[Statedef 1090]
type = S
physics = S
movetype = I
anim = 1090
ctrl = 0
velset = 0, 0

[State 1090, Sound]
type = playsnd
trigger1 = animelem = 4
trigger1 = var(1) = 1
value = 3, 0
channel = 0

[State 1090, Sound]
type = playsnd
trigger1 = animelem = 3
trigger1 = var(1) = 3
value = 4, 100
channel = 0

[State 1090, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<SHORYUKEN>=============================
[Statedef 1100]
type = S
physics = N
movetype = A
anim = 1100
ctrl = 0
velset = 0, 0
poweradd = 100 * map(meterscaling)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1100, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_z), 2, ifelse(map(str_y), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1100, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse((p2movetype = H || random < 333), 2, ifelse(random < 500, 1, 0))
ignorehitpause = 1

[State 1100, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1100, Startup]
type = changeanim
triggerall = anim = 1100
triggerall = animelemtime(1) = 1 && animelemtime(2) < 0
trigger1 = var(1) = 1
trigger2 = var(1) != 1
trigger2 = map(strength) != 2
value = 1100
elem = 2

[State 1100, Startup Normal]
type = changeanim
triggerall = anim = 1100
triggerall = animelemtime(2) = 1 && animelemtime(3) < 0
trigger1 = var(1) = 1
trigger2 = var(1) != 1
trigger2 = map(strength) != 2
value = 1100
elem = 3

[State 1100, Invulnerability Light]
type = hitby
trigger1 = anim = 1100
trigger1 = animelemtime(4) < 0
value = SC, AA
time = 1
ignorehitpause = 1

[State 1100, Invulnerability Medium]
type = hitby
trigger1 = map(strength) = 1
trigger1 = anim = 1100
trigger1 = animelemtime(4) < 0
value = C, AA
time = 1
ignorehitpause = 1

[State 1100, Invulnerability Hard]
type = nothitby
trigger1 = map(strength) = 2
trigger1 = anim = 1100
trigger1 = animelemtime(4) < 0
value = SCA
time = 1
ignorehitpause = 1

[State 1100, Accel]
type = veladd
trigger1 = vel x > 0
x = -0.667

[State 1100, Accel]
type = velset
trigger1 = vel x < 0
x = 0

[State 1100, Accel]
type = veladd
trigger1 = anim = 1100
trigger1 = animelemtime(4) >= 1
trigger2 = anim = 1101
y = 0.577

[State 1100, Vel]
type = velset
trigger1 = anim = 1100
trigger1 = animelem = 2
x = ifelse(map(strength) = 2, 8.90, ifelse(map(strength) = 1, 6.67, 4.51))

[State 1100, Vel]
type = velset
trigger1 = anim = 1100
trigger1 = animelemtime(4) = [0, 1]
y = ifelse(map(strength) = 2, -12.081, ifelse(map(strength) = 1, -9.517, -6.949))

[State 1100, Grounded Frame]
type = posfreeze
trigger1 = anim = 1100
trigger1 = animelemtime(4) = 0
value = 1

[State 1100, Sound]
type = playsnd
trigger1 = anim = 1100
trigger1 = animelem = 3
value = 1, 3
channel = 1

[State 1100, Dust]
type = explod
trigger1 = anim = 1100
trigger1 = animelem = 2
anim = 7103
sprpriority = 3
postype = p1
pos = 0, 0
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1100, Sound]
type = playsnd
trigger1 = anim = 1100
trigger1 = animelemtime(4) = 1
value = 0, ifelse(map(strength) = 0, 40, 41)

[State 1100, Dust]
type = helper
trigger1 = anim = 1100
trigger1 = animelemtime(4) = 1
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 1100, Sound]
type = playsnd
trigger1 = anim = 1100
trigger1 = animelem = 2
value = ifelse(var(1) = 2, 14, 4), 1
channel = 0

[State 1100, Hit Normal]
type = hitdef
trigger1 = var(1) = 1
trigger1 = anim = 1100
trigger1 = animelem = 3
trigger1 = map(juggle) < 1 || map(customcombo)
attr = S, SA
damage = 100 + (map(strength) * 10), 25 + (map(strength) * 3)
dizzypoints = 200 * !map(customcombo)
animtype = Medium
air.animtype = Medium
fall.animtype = Medium
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 25) * (map(sparkx.max) := 40), map(sparky) := -79
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(strength) = 2, -4, ifelse(map(strength) = 1, -3.5, -3)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(map(strength) = 2, -4, ifelse(map(strength) = 1, -3.5, -3)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 1100, Hit Normal]
type = hitdef
trigger1 = var(1) = 1
trigger1 = anim = 1100
trigger1 = animelem = 4
trigger1 = !movecontact && !movereversed
trigger1 = map(juggle) < 1 || map(customcombo)
attr = A, SA
damage = 60, 15
dizzypoints = 100 * !map(customcombo)
animtype = Back
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 10) * (map(sparkx.max) := 25), map(sparky) := -106
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(strength) = 2, -4, ifelse(map(strength) = 1, -3.5, -3)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(map(strength) = 2, -4, ifelse(map(strength) = 1, -3.5, -3)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1100, Hit Evil]
type = hitdef
triggerall = var(1) != 1
trigger1 = anim = 1100
trigger1 = animelem = 2
trigger1 = map(strength) = 2
trigger1 = map(juggle) < 1 || map(customcombo)
trigger2 = anim = 1100
trigger2 = animelem = 3
trigger2 = (map(juggle) < (map(strength) + 1) || map(customcombo))
attr = S, SA
damage = ifelse(map(strength) = 2, 35, ifelse(map(strength) = 1, 45, 80)), ifelse(map(strength) = 2, 9, ifelse(map(strength) = 1, 11, 20))
dizzypoints = 50 * !map(customcombo)
animtype = Medium
fall.animtype = Medium
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 25) * (map(sparkx.max) := 40), map(sparky) := ifelse((animelem = 2), -52, -79)
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(strength) = 2, -4.0, ifelse(map(strength) = 1, -3.5, -3.0)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(map(strength) = 2, -4.0, ifelse(map(strength) = 1, -3.5, -3.0)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
fall.animtype = Medium
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 1100, Hit Evil]
type = hitdef
trigger1 = var(1) != 1
trigger1 = anim = 1100
trigger1 = animelem = 4
trigger1 = (map(juggle) < (map(strength) + 1) || map(customcombo))
attr = A, SA
damage = 60, 15
dizzypoints = 50 * !map(customcombo)
animtype = Up
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 10) * (map(sparkx.max) := 25), map(sparky) := -106
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(strength) = 2, -4.0, ifelse(map(strength) = 1, -3.5, -3.0)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(map(strength) = 2, -4.0, ifelse(map(strength) = 1, -3.5, -3.0)), ifelse(map(strength) = 2, -10.3, ifelse(map(strength) = 1, -8.5, -6.7))
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1100, Type]
type = statetypeset
trigger1 = anim = 1100
trigger1 = animelemtime(4) >= 0
trigger2 = anim = 1101
statetype = A
physics = N

[State 1100, Anim]
type = changeanim
trigger1 = anim = 1100
trigger1 = animelemtime(4) > 0
trigger1 = vel y > (ifelse(map(strength) = 2, -4, ifelse(map(strength) = 1, -3, -2)))
value = 1101
persistent = 0

[State Idle]
type = statetypeset
trigger1 = anim = 1101
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1108


;---Land---
[Statedef 1108]
type = S
physics = S
movetype = I
anim = 1108
ctrl = 0
velset = 0, 0
sprpriority = 2
movehitpersist = 1
hitcountpersist = 1

[State 1108, Pos]
type = posset
trigger1 = 1
y = 0

[State 1108, Sound]
type = playsnd
trigger1 = !time
value = 0, 52

[State 1108, Dust]
type = explod
trigger1 = !time
anim = 7102
ID = 7100
sprpriority = -5
postype = p1
scale = 0.5, 0.5
ownpal = 1
pausemovetime = -1
supermovetime = -1

[State 1108, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX SHORYUU KEN>=============================
[Statedef 1110]
type = S
physics = N
movetype = A
anim = 1100
ctrl = 0
velset = 0, 0
poweradd = -500
facep2 = 1
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1110, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1110, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 1110, EX FX]
type = playsnd
trigger1 = !time
value = 7, 6

[State 1110, EX FX]
type = explod
trigger1 = !time
trigger1 = 1 || map(exflash) := 30
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(19 * const(size.xscale)), ceil(-53 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1110, Startup Normal]
type = changeanim
trigger1 = var(1) = 1
trigger1 = anim = 1100
trigger1 = animelemtime(1) = 1 && animelemtime(2) < 0
value = 1100
elem = 2

[State 1110, Startup Normal]
type = changeanim
trigger1 = var(1) = 1
trigger1 = anim = 1100
trigger1 = animelemtime(2) = 1 && animelemtime(3) < 0
value = 1100
elem = 3

[State 1110, NHB]
type = nothitby
trigger1 = anim = 1100
trigger1 = animelemtime(4) < 1
value = SCA
time = 1
ignorehitpause = 1

[State 1110, Accel]
type = veladd
trigger1 = vel x > 0
x = -0.667

[State 1110, Accel]
type = velset
trigger1 = vel x < 0
x = 0

[State 1110, Accel]
type = veladd
trigger1 = anim = 1100
trigger1 = animelemtime(4) >= 1
trigger2 = anim = 1101
y = 0.577

[State 1110, Vel]
type = velset
trigger1 = anim = 1100
trigger1 = animelem = 2
x = 8.90

[State 1110, Vel]
type = velset
trigger1 = anim = 1100
trigger1 = animelemtime(4) = [0, 1]
y = -12.081

[State 1110, Grounded Frame]
type = posfreeze
trigger1 = anim = 1100
trigger1 = animelemtime(4) = 0
value = 1

[State 1110, Sound]
type = playsnd
trigger1 = anim = 1100
trigger1 = animelem = 3
value = 1, 3
channel = 1

[State 1110, Dust]
type = explod
trigger1 = anim = 1100
trigger1 = animelem = 2
anim = 7103
sprpriority = 3
postype = p1
pos = 0, 0
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1110, Sound]
type = playsnd
trigger1 = anim = 1100
trigger1 = animelemtime(4) = 1
value = 0, 41

[State 1110, Dust]
type = helper
trigger1 = anim = 1100
trigger1 = animelemtime(4) = 1
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 1110, Sound]
type = playsnd
trigger1 = anim = 1100
trigger1 = animelem = 2
value = ifelse(var(1) = 2, 14, 4), ifelse(var(1) = 2, 6, 5)
channel = 0

[State 1110, Hit]
type = hitdef
trigger1 = animelem = 2 && anim = 1100 && var(1) != 1
trigger1 = map(juggle) < 4
trigger2 = animelem = 3 && anim = 1100
trigger2 = map(juggle) < 4
attr = S, SA
damage = ifelse(var(1) = 1, 90, 45), ifelse(var(1) = 1, 23, 12)
dizzypoints = ifelse(var(1) = 1, 150, 75) * !map(customcombo)
animtype = Back
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 25) * (map(sparkx.max) := 40), map(sparky) := ifelse((animelem = 2), -53, -79)
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 0, -7.2
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = 0, -7.2
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
fall.animtype = Medium
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 1110, Hit 2]
type = hitdef
trigger1 = animelem = 4 && anim = 1100
trigger1 = map(juggle) < 4
attr = A, SA
damage = 60, 15
dizzypoints = 50 * !map(customcombo)
animtype = Up
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 10) * (map(sparkx.max) := 25), map(sparky) := -106
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4, -10.3
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -4, -10.3
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1

[State 1110, Type]
type = statetypeset
trigger1 = anim = 1100
trigger1 = animelemtime(4) >= 0
trigger2 = anim = 1101
statetype = A
physics = N

[State 1110, Anim]
type = changeanim
trigger1 = anim = 1100
trigger1 = animelemtime(4) > 0 && vel y > (ifelse(map(strength) = 2, -5.3, ifelse(map(strength) = 1, -4, -2.7)))
value = 1101
persistent = 0

[State Idle]
type = statetypeset
trigger1 = anim = 1101
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1108


;======================<TATSUMAKI SENPUU KYAKU>=============================
[Statedef 1200]
type = A
physics = N
movetype = A
anim = 1200
ctrl = 0
velset = 0, 0
poweradd = 100 * map(meterscaling)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1200, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1200, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(p2bodydist x > 60, 2, ifelse(p2bodydist x > 30, 1, 0))
ignorehitpause = 1

[State 1200, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1200, Sound]
type = playsnd
trigger1 = anim = 1200 && animelem = 1
value = ifelse(var(1) = 2, 14, 4), ifelse(map(strength) = 0, 4, 2)
channel = 0

[State 1200, Sound]
type = playsnd
trigger1 = anim = 1200 && animelem = 1
value = 0, 40

[State 1200, Dust]
type = helper
trigger1 = anim = 1200 && animelem = 1
helpertype = normal
stateno = 7104
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 1200, Anim]
type = changeanim
trigger1 = !animtime
trigger1 = anim = 1200
value = 1201

[State 1200, Accel]
type = veladd
trigger1 = anim = 1200 || anim = 1205
y = 0.5

[State 1200, Vel]
type = velset
trigger1 = anim = 1200
trigger2 = anim = 1201
x = ifelse(map(strength) = 2, 4.0, ifelse(map(strength) = 1, 3.5, 3.0))

[State 1200, Vel]
type = velset
trigger1 = anim = 1200 && animelem = 1
y = -4.84

[State 1200, Vel]
type = velset
trigger1 = anim = 1201
y = 0

[State 1200, Sound]
type = playsnd
trigger1 = anim = 1201
trigger1 = !(animelemtime(1) % 9)
value = 1, 6
channel = 1

[State 1200, Anim]
type = changeanim
trigger1 = anim = 1201
trigger1 = ifelse(map(strength) = 0, animelemtime(7) >= 0, ifelse(map(strength) = 1, animelemtime(13) >= 0, animtime = 0))
value = 1205

[State 1200, Hit Normal]
type = hitdef
trigger1 = var(1) = 1
trigger1 = map(juggle) < 1 || map(customcombo)
trigger1 = anim = 1201
trigger1 = animelem = 2 || animelem = 8 || animelem = 14
attr = A, SA
damage = ifelse(movehit, 20, ifelse(map(strength) = 2, 100, ifelse(map(strength) = 1, 90, 80))), ifelse(moveguarded, 5, ifelse(map(strength) = 2, 25, ifelse(map(strength) = 1, 23, 20)))
dizzypoints = 200 * !map(customcombo)
guardpoints = 80
animtype = Hard
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4.5, -5.3
air.type = Low
air.velocity = -4.5, -5.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1200, Hit Normal Behind]
type = hitdef
trigger1 = var(1) = 1
trigger1 = map(juggle) < 1 || map(customcombo)
trigger1 = anim = 1201
trigger1 = animelem = 5 || animelem = 11 || animelem = 17
attr = A, SA
damage = ifelse(movehit, 20, ifelse(map(strength) = 2, 80, ifelse(map(strength) = 1, 70, 60))), ifelse(moveguarded, 5, ifelse(map(strength) = 2, 20, ifelse(map(strength) = 1, 18, 15)))
dizzypoints = 200 * !map(customcombo)
guardpoints = 80
animtype = Hard
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 4.5, -5.3
air.type = Low
air.velocity = 4.5, -5.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1200, Hit Evil]
type = hitdef
trigger1 = var(1) != 1
trigger1 = anim = 1201
trigger1 = animelem = 2 || animelem = 8 || animelem = 14 || animelem = 20
trigger1 = map(juggle) < ifelse(map(strength) = 2, 3, ifelse(map(strength) = 1, 2, 1)) || map(customcombo)
attr = A, SA
damage = ifelse(movehit, 25, 50), ifelse(moveguarded, 6, 12)
dizzypoints = ifelse(map(strength) = 2, 67, ifelse(map(strength) = 1, 75, 50)) * !map(customcombo)
animtype = Hard
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -2.0 - (1.5 * hitcount), -6.5 + (2.5 * hitcount)
air.type = Low
air.velocity = -2.0 - (1.5 * hitcount), -6.5 + (2.5 * hitcount)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1200, Hit Evil Behind]
type = hitdef
trigger1 = var(1) != 1
trigger1 = anim = 1201
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23
trigger1 = map(juggle) < ifelse(map(strength) = 2, 3, ifelse(map(strength) = 1, 2, 1)) || map(customcombo)
attr = A, SA
damage = ifelse(movehit, 20, 40), ifelse(moveguarded, 5, 10)
dizzypoints = ifelse(map(strength) = 2, 67, ifelse(map(strength) = 1, 75, 50)) * !map(customcombo)
animtype = Hard
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 3.0, -6.9
air.type = Low
air.velocity = 3.0, -6.2
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State Idle]
type = statetypeset
trigger1 = anim = 1205
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1209


;---Land---
[Statedef 1209]
type = S
physics = S
movetype = I
anim = 47
ctrl = 0
velset = 0, 0
sprpriority = 2
movehitpersist = 1
hitcountpersist = 1

[State 1209, Pos]
type = posset
trigger1 = 1
y = 0

[State 1209, Sound]
type = playsnd
trigger1 = !time
value = 0, 52

[State 1209, Dust]
type = explod
trigger1 = !time
anim = 7102
ID = 7100
sprpriority = -5
postype = p1
scale = 0.5, 0.5
ownpal = 1
pausemovetime = -1
supermovetime = -1

[State 1209, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX TATSUMAKI>=============================
[Statedef 1210]
type = A
physics = N
movetype = A
anim = 1200
ctrl = 0
velset = 0, 0
poweradd = -500
facep2 = 1
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1210, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1210, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 1210, EX FX]
type = playsnd
trigger1 = !time
value = 7, 6

[State 1210, EX FX]
type = explod
trigger1 = !time
trigger1 = 1 || map(exflash) := 30
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(0 * const(size.xscale)), ceil(-90 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1210, Width]
type = width
trigger1 = anim = 1210 && movehit
edge = 50, 35

[State 1210, Push]
type = playerpush
trigger1 = anim = 1207 || anim = 1210
value = 0
ignorehitpause = 1

[State 1210, Sound]
type = playsnd
trigger1 = anim = 1200 && animelem = 1
value = ifelse(var(1) = 2, 14, 4), ifelse(var(1) = 2, 8, 6)
channel = 0

[State 1210, Sound]
type = playsnd
trigger1 = anim = 1200 && animelem = 1
value = 0, 41

[State 1210, Dust]
type = helper
trigger1 = anim = 1200 && animelem = 1
helpertype = normal
stateno = 7104
ID = 7100
name = "Dust"
postype = p1
pos = -10, 0
ownpal = 1

[State 1210, Dust]
type = helper
trigger1 = anim = 1200 && animelem = 1
helpertype = normal
stateno = 7104
ID = 7100
name = "Dust"
postype = p1
pos = 20, 0
facing = -1
ownpal = 1

[State 1210, Anim]
type = changeanim
trigger1 = anim = 1200 && !animtime
value = 1210

[State 1210, Accel]
type = velset
trigger1 = anim = 1210
x = 0
y = 0.5

[State 1210, Vel]
type = velset
trigger1 = anim = 1200 && animelem = 1
x = 1.5
y = -4.66

[State 1210, Vel]
type = velset
trigger1 = anim = 1207
x = -1.5

[State 1210, Sound]
type = playsnd
trigger1 = anim = 1210
trigger1 = animelem = 1 || animelem = 7 || animelem = 13
value = 1, 6
channel = 1

[State 1210, Anim]
type = changeanim
trigger1 = anim = 1210 && !animtime
value = 1207
persistent = 0

[State 1210, Type]
type = statetypeset
trigger1 = anim = 1200 && animelemtime(1) > 1
trigger2 = anim = 1207 && animelemtime(1) > 1
statetype = A
physics = N

[State 1210, Type]
type = veladd
trigger1 = anim = 1200 && animelemtime(1) > 1
trigger2 = anim = 1207 && animelemtime(1) > 1
y = 0.5

[State 1210, Type]
type = statetypeset
trigger1 = anim = 1210
statetype = A
physics = N

[State 1210, Hit]
type = hitdef
trigger1 = anim = 1210
trigger1 = animelem = 2 || animelem = 8
trigger1 = map(juggle) < 5
attr = A, SA
damage = 25, 6
dizzypoints = 40 * !map(customcombo)
animtype = Hard
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 60), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
p2facing = 1
ground.velocity = ifelse(abs(p2dist x) > 64, 14, 10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.type = Low
air.velocity = ifelse(abs(p2dist x) > 64, 14, 10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -4.49
guard.ctrltime = 1 + 10
guard.slidetime = 12
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
sprpriority = -1
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1

[State 1210, Hit]
type = hitdef
trigger1 = anim = 1210
trigger1 = animelem = 5 || animelem = 11
trigger1 = map(juggle) < 5
attr = A, SA
damage = 25, 6
dizzypoints = 40 * !map(customcombo)
animtype = Hard
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
p2facing = -1
ground.velocity = ifelse(abs(p2dist x) > 64, -14, -10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.type = Low
air.velocity = ifelse(abs(p2dist x) > 64, -14, -10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -4.49
guard.ctrltime = 1 + 10
guard.slidetime = 12
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
sprpriority = 2
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1

[State 1210, Hit Final]
type = hitdef
trigger1 = anim = 1210
trigger1 = animelem = 14
trigger1 = map(juggle) < 5
attr = A, SA
damage = 30, 8
dizzypoints = 40 * !map(customcombo)
animtype = Diagup
hitflag = MAF
guardflag = MA
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 60), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
p2facing = 1
ground.velocity = -5, -6
air.type = Low
air.velocity = -5, -6
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
sprpriority = 2
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1

[State 1210, Juggle Reset];not a true reset
type = mapset
trigger1 = !map(jugglereset)
trigger1 = movehit = 1
trigger1 = anim = 1210
trigger1 = animelemtime(14) >= 0
trigger1 = 1 || map(jugglereset) := 1
map = "juggle"
value = 1
ignorehitpause = 1

[State Idle]
type = statetypeset
trigger1 = anim = 1207
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1209


;======================<AIR TATSUMAKI SENPUU KYAKU>=============================
[Statedef 1250]
type = A
physics = N
movetype = A
anim = 1250
ctrl = 0
poweradd = 100 * map(meterscaling)
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1250, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1250, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = 2
ignorehitpause = 1

[State 1250, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1250, Sound]
type = playsnd
trigger1 = anim = 1250
trigger1 = animelem = 1
value = ifelse(var(1) = 2, 14, 4), ifelse(vel y >= 0, 4, 2)
channel = 0

[State 1250, Accel]
type = veladd
trigger1 = 1
y = ifelse(animelemtime(28) >= 0, const(movement.yaccel), 0.2732)

[State 1250, Vel]
type = veladd
trigger1 = !time
trigger1 = abs(vel x) < 5
x = ifelse(vel x >= 0, 2, -2)

[State 1250, Sound]
type = playsnd
trigger1 = anim = 1250
trigger1 = !(animelemtime(4) % 9) && animelemtime(26) < 0
value = 1, 6
channel = 1

[State 1250, Hit Normal Front]
type = hitdef
trigger1 = var(1) = 1
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23
trigger1 = map(juggle) < 1 || map(customcombo)
attr = A, SA
damage = ifelse(movehit, 25, 100), ifelse(moveguarded, 6, 25)
dizzypoints = ifelse(var(1) = 1, 100, 50) * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -69
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4.2, -6.3
air.type = Low
air.velocity = -4.2, -6.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1250, Hit Normal Behind]
type = hitdef
trigger1 = animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26
trigger1 = map(juggle) < 1 || map(customcombo)
attr = A, SA
damage = ifelse(movehit, 25, 100), ifelse(moveguarded, 6, 25)
dizzypoints = 100 * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 4.2, -6.3
air.type = Low
air.velocity = 4.2, -6.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1250, Hit Evil Front]
type = hitdef
trigger1 = var(1) != 1
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23
trigger1 = map(juggle) < 3 || map(customcombo)
attr = A, SA
damage = 50, 13
dizzypoints = 50 * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -69
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -2.1, -6.3
air.type = Low
air.velocity = -2.1, -6.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1250, Hit Evil Behind]
type = hitdef
trigger1 = var(1) != 1
trigger1 = animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26
trigger1 = map(juggle) < 3 || map(customcombo)
attr = A, SA
damage = 50, 13
dizzypoints = 50 * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 2.1, -6.3
air.type = Low
air.velocity = 2.1, -6.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1250, Anim]
type = changeanim
triggerall = anim = 1250 && animelemtime(28) < 0
trigger1 = map(strength) = 0 && animelemtime(10) >= 0
trigger2 = map(strength) = 1 && animelemtime(16) >= 0
value = 1250
elem = 28

[State Idle]
type = statetypeset
trigger1 = animelem = 27
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1209


;======================<EX AIR TATSUMAKI>=============================
[Statedef 1260]
type = A
physics = N
movetype = A
anim = 1260
ctrl = 0
poweradd = -500
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1260, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1260, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 1260, EX FX]
type = playsnd
trigger1 = !time
value = 7, 6

[State 1260, EX FX]
type = explod
trigger1 = !time
trigger1 = 1 || map(exflash) := 30
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(0 * const(size.xscale)), ceil(-74 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1260, Width]
type = width
trigger1 = movehit
edge = 50, 35

[State 1260, Push]
type = playerpush
trigger1 = animelemtime(28) < 0
value = 0
ignorehitpause = 1

[State 1260, Accel]
type = veladd
trigger1 = 1
y = ifelse(animelemtime(22) < 0 && vel y > -2.5, -0.25, 0.5)

[State 1260, Slow]
type = velmul
trigger1 = animelemtime(22) < 0
x = 0.95

[State 1260, Minimum Height]
type = posset
trigger1 = animelemtime(22) < 0
trigger1 = pos y > -23
y = -23

[State 1260, Sound]
type = playsnd
trigger1 = animelem = 1
value = ifelse(var(1) = 2, 14, 4), ifelse(var(1) = 2, 8, 6)
channel = 0

[State 1260, Sound]
type = playsnd
trigger1 = animelem = 4 || animelem = 10 || animelem = 16
value = 1, 6
channel = 1

[State 1260, Dust]
type = explod
trigger1 = animelemtime(4) >= 0 && animelemtime(22) < 0 && !(time % 6)
anim = 3206
ID = 3206
sprpriority = -2
postype = p1
pos = 0, -ceil(pos y)
scale = ifelse(pos y < -120, 0.5, ifelse(pos y < -60, 0.75, 1)), ifelse(pos y < -120, 0.5, ifelse(pos y < -60, 0.75, 1))
ownpal = 1

[State 1260, Hit]
type = hitdef
trigger1 = animelem = 5 || animelem = 11
trigger1 = map(juggle) < 5
attr = A, SA
damage = 25, 6
dizzypoints = 40 * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
p2facing = 1
ground.velocity = ifelse(abs(p2dist x) > 64, 14, 10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.type = Low
air.velocity = ifelse(abs(p2dist x) > 64, 14, 10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
sprpriority = -1
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1

[State 1260, Hit Behind]
type = hitdef
trigger1 = animelem = 8 || animelem = 14
trigger1 = map(juggle) < 5
attr = A, SA
damage = 25, 6
dizzypoints = 40 * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
p2facing = -1
ground.velocity = ifelse(abs(p2dist x) > 64, -14, -10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.type = Low
air.velocity = ifelse(abs(p2dist x) > 64, -14, -10), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -1.0, -3.5)
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
sprpriority = 2
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1

[State 1260, Hit Final]
type = hitdef
trigger1 = animelem = 17
trigger1 = map(juggle) < 5
attr = A, SA
damage = 30, 8
dizzypoints = 40 * !map(customcombo)
animtype = Diagup
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
p2facing = 1
ground.velocity = -5, -5.7
air.type = Low
air.velocity = -5, -5.7
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
sprpriority = 2
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1

[State Idle]
type = statetypeset
trigger1 = animelem = 18
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1209


;======================<CLASSIC AERIAL TATSUMAKI>=============================
[Statedef 1270]
type = A
physics = N
movetype = A
anim = 1270
ctrl = 0
velset = ifelse(vel x < 0, -3.5, 3.5), 0
poweradd = 100 * map(meterscaling)
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1270, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1270, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(random < 500, 0, ifelse(random < 500, 1, 2))
ignorehitpause = 1

[State 1270, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1270, Minimum Height]
type = posset
trigger1 = vel y <= 0
trigger1 = pos y > -23
y = -23

[State 1270, Accel]
type = veladd
trigger1 = map(strength) = 0 && time >= 13
trigger2 = map(strength) = 1 && time >= 23
trigger3 = time >= 33
y = 0.4

[State 1270, Vel]
type = velmul
trigger1 = vel y > 0
x = 0.975

[State 1270, Sound]
type = playsnd
trigger1 = !time
value = ifelse(var(1) = 2, 14, 4), 2
channel = 0

[State 1270, Sound]
type = playsnd
trigger1 = animelem = 5
value = 1, 6
channel = 1

[State 1270, Hit]
type = hitdef
trigger1 = animelem = 5
trigger1 = map(juggle) < (map(strength) + 1) || map(customcombo)
attr = A, SA
damage = 50, 13
dizzypoints = 50 * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -69
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -3.0, -6.3
air.type = Low
air.velocity = -3.0, -6.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1270, Hit Behind]
type = hitdef
trigger1 = animelem = 8
trigger1 = map(juggle) < (map(strength) + 1) || map(customcombo)
attr = A, SA
damage = 50, 13
dizzypoints = 50 * !map(customcombo)
animtype = Hard
guardflag = HA
hitflag = MAF
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 3, -6.3
air.type = Low
air.velocity = 3, -6.3
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
airguard.ctrltime = 1 + 16
airguard.velocity = -6.00, -1.00
p1sprpriority = sprpriority
forcestand = 1
airguard.cornerpush.veloff = 0

[State 1270, End]
type = changestate
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1209


;======================<JOUDAN SOKUTOU GERI>=============================
[Statedef 1300]
type = S
physics = N
movetype = A
ctrl = 0
velset = 0, 0
poweradd = 100 * map(meterscaling)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1300, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1300, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse((p2movetype = H || random < 333), 0, ifelse(random < 500, 1, 2))
ignorehitpause = 1

[State 1300, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1300, Anim]
type = changeanim
trigger1 = !time
value = ifelse(map(strength) = 2, 1302, ifelse(map(strength) = 1, 1301, 1300))

[State 1300, Pos]
type = posadd
trigger1 = animelem = 1
x = ifelse(anim = 1302, 24, ifelse(anim = 1301, 12, 0))
;x = min(ifelse(anim = 1302, 24, ifelse(anim = 1301, 12, 0)), ifelse(p2statetype != A, p2bodydist x, 24))

[State 1300, Vel]
type = velset
trigger1 = animelemtime(1) = 1
x = ifelse(map(strength) = 2, 3.0, ifelse(map(strength) = 1, 3.0, 1.0))

[State 1300, Vel]
type = velset
trigger1 = anim = 1300
trigger1 = animelem = 4
trigger2 = anim = [1301, 1302]
trigger2 = animelem = 6
x = 0

[State 1300, Pos]
type = posadd
trigger1 = anim = 1300
trigger1 = animelem = 4
trigger2 = anim = [1301, 1302]
trigger2 = animelem = 6
x = 8

[State 1300, Pos]
type = posadd
trigger1 = anim = 1300
trigger1 = animelem = 8
trigger2 = anim = [1301, 1302]
trigger2 = animelem = 10
x = 16

[State 1300, Pos]
type = posadd
trigger1 = anim = 1300
trigger1 = animelem = 9
trigger2 = anim = [1301, 1302]
trigger2 = animelem = 11
x = 10

[State 1300, Pos]
type = posadd
trigger1 = !animtime
x = 6

[State 1300, Sound]
type = playsnd
trigger1 = anim = [1301, 1302]
trigger1 = animelem = 5
trigger2 = anim = 1300
trigger2 = animelem = 3
value = 3, ifelse(map(strength) = 2, 4, ifelse(map(strength) = 1, 5, 1))
channel = 0

[State 1300, Sound]
type = playsnd
trigger1 = anim = 1300
trigger1 = animelem = 4
trigger2 = anim = [1301, 1302]
trigger2 = animelem = 6
value = 1, 6
channel = 1

[State 1300, Sound]
type = playsnd
trigger1 = !time
value = 0, 102

[State 1300, Hit]
type = hitdef
trigger1 = anim = 1300 && animelem = 4
trigger1 = map(juggle) < 1 || map(customcombo)
trigger2 = anim = 1301 && animelem = 6
trigger2 = map(juggle) < 2 || map(customcombo)
trigger3 = anim = 1302 && animelem = 6
trigger3 = map(juggle) < 3 || map(customcombo)
attr = S, SA
damage = ifelse(map(strength) = 2, 110, ifelse(map(strength) = 1, 100, 90)), ifelse(map(strength) = 2, 28, ifelse(map(strength) = 1, 25, 23))
dizzypoints = ifelse(map(strength) = 2, 200, ifelse(map(strength) = 1, 150, 100)) * !map(customcombo)
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 68), map(sparky) := -78
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(strength) = 2, -6.0, ifelse(map(strength) = 1, -5.0, -4.0)), -5.7
air.type = Low
air.velocity = ifelse(map(strength) = 2, -6.0, ifelse(map(strength) = 1, -5.0, -4.0)), -5.7
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 1300, Hit Counter]
type = hitdef
triggerall = var(1) = 3
triggerall = map(counterhit) && map(strength) = 2
trigger1 = (anim = [1301, 1302]) && animelem = 6
trigger1 = map(juggle) < 1 || map(customcombo)
trigger2 = anim = 1300 && animelem = 4
trigger2 = map(juggle) < 1 || map(customcombo)
ID = 1300
attr = S, SA
damage = ifelse(map(strength) = 2, 110, ifelse(map(strength) = 1, 100, 90)), ifelse(map(strength) = 2, 28, ifelse(map(strength) = 1, 25, 23))
dizzypoints = 150 * !map(customcombo)
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 68), map(sparky) := -78
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -12, -5.7
air.type = Low
air.velocity = -12, -5.7
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
fall = 1
fall.recover = 1
fall.recovertime = 120
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 1300, Master Ryu Counter Wall Bounce]
type = targetstate
trigger1 = var(1) = 3
trigger1 = movehit = 1
trigger1 = numtarget(1300)
trigger1 = target(1300), dizzy = 0
trigger1 = target(1300), dizzypoints > abs(target(1300), gethitvar(dizzypoints))
trigger1 = (target(1300), stateno = 5000) || (target(1300), stateno = 5010) || (target(1300), stateno = 5020)
value = 1111300
ID = 1300
ignorehitpause = 1

[State Idle]
type = statetypeset
trigger1 = anim = 1300
trigger1 = animelem = 5
trigger2 = anim = [1301, 1302]
trigger2 = animelem = 7
movetype = I

[State 1300, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX JOUDAN SOKUTOU GERI>=============================
[Statedef 1310]
type = S
physics = N
movetype = A
anim = 1302
ctrl = 0
velset = 0, 0
poweradd = -500
facep2 = 1
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1310, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1310, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 1310, EX FX]
type = playsnd
trigger1 = !time
value = 7, 6

[State 1310, EX FX]
type = explod
trigger1 = !time
trigger1 = 1 || map(exflash) := 30
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(18 * const(size.xscale)), ceil(-26 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1310, Pos]
type = posadd
trigger1 = animelem = 1
x = 24

[State 1310, Vel]
type = velset
trigger1 = animelemtime(1) = 1
x = 3.0

[State 1310, Vel]
type = velset
trigger1 = animelem = 6
x = 0

[State 1310, Pos]
type = posadd
trigger1 = animelem = 6
x = 8

[State 1310, Pos]
type = posadd
trigger1 = animelem = 10
x = 16

[State 1310, Pos]
type = posadd
trigger1 = animelem = 11
x = 10

[State 1310, Pos]
type = posadd
trigger1 = !animtime
x = 6

[State 1310, Sound]
type = playsnd
trigger1 = animelem = 4
value = 4, 19
channel = 0

[State 1310, Sound]
type = playsnd
trigger1 = animelem = 6
value = 1, 6
channel = 1

[State 1310, Sound]
type = playsnd
trigger1 = !time
value = 0, 100

[State 1310, Hit]
type = hitdef
trigger1 = animelem = 6
trigger1 = map(juggle) < 1
ID = 1310
attr = S, SA
damage = 80, 20
dizzypoints = 100 * !map(customcombo)
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 68), map(sparky) := -78
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -12, -4.25
air.type = Low
air.velocity = -12, -4.25
air.cornerpush.veloff = 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.ampl = ifelse((gametime % 2), -2, 2)
envshake.freq = 180
p2facing = 1
fall = 1
fall.recover = 1
fall.recovertime = 120
p1sprpriority = sprpriority
forcestand = 1
yaccel = 0.4850

[State 1310, Wall Bounce]
type = targetstate
trigger1 = !map(wallbounce)
trigger1 = movehit = 1
trigger1 = numtarget(1310)
trigger1 = target(1310), dizzy = 0
trigger1 = target(1310), dizzypoints > abs(target(1310), gethitvar(dizzypoints))
trigger1 = target(1310), stateno = 5000 || target(1310), stateno = 5010 || target(1310), stateno = 5020
trigger1 = 1 || map(wallbounce) := 1
value = 1111300
ID = 1310
ignorehitpause = 1

[State 1310, Juggle Reset]
type = mapset
trigger1 = numtarget(1310)
trigger1 = target(1310), stateno = 1111300
map = "juggle"
value = 0
ignorehitpause = 1

[State 1310, Corner Fix]
type = width
trigger1 = movehit
trigger1 = numtarget(1310)
trigger1 = target(1310), stateno = [1111302, 1111303]
trigger1 = animelemtime(10) >= 0
edge = 40, 0

[State Idle]
type = statetypeset
trigger1 = animelem = 7
movetype = I

[State 1310, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;========================<HIT BY EX JOUDAN SOKUTOU GERI>=============================
;----- Hit Pause -----
[Statedef 1111300]
type = A
physics = N
movetype = H
velset = 0, 0

[State 1111300, Anim]
type = changeanim
trigger1 = 1
value = 5002

[State 1111300, End]
type = changestate
trigger1 = hitshakeover
value = 1111301


;----- Falling -----
[Statedef 1111301]
type = A
physics = N
movetype = H

[State 1111301, Accel]
type = veladd
trigger1 = 1
y = gethitvar(yaccel) * 0.67

[State 1111301, Vel]
type = hitvelset
trigger1 = !time
x = 1
y = 1

[State 1111301, Screen]
type = screenbound
trigger1 = 1
value = 1
movecamera = (vel y < 0), 0

[State 1111301, Screen]
type = screenbound
triggerall = numenemy
trigger1 = pos x > -40 && enemy, pos x > -40
trigger2 = pos x < 40 && enemy, pos x < 40
value = 1
movecamera = 1, 0

[State 1111301, Push]
type = playerpush
trigger1 = 1
value = 0

[State 1111301, Anim]
type = changeanim
trigger1 = !time
value = 5030

[State 1111301, Bounce]
type = changestate
trigger1 = time >= 4
trigger1 = backedgebodydist <= 0 || frontedgebodydist <= 0
value = 1111302

[State 1111301, End]
type = selfstate
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 5100


;----- Hitting Wall -----
[Statedef 1111302]
type = A
physics = N
movetype = H

[State 1111302, turn]
type = turn
trigger1 = !time
trigger1 = frontedgedist < backedgedist

[State 1111302, Pos]
type = posadd
trigger1 = 1
x = -backedgebodydist

[State 1111302, Pos]
type = posfreeze
trigger1 = 1
x = 1
y = 1

[State 1111302, screen]
type = screenbound
trigger1 = 1
value = 1
movecamera = 0, 0

[State 1111302, Push]
type = playerpush
trigger1 = 1
value = 0

[State 1111302, Anim]
type = changeanim
trigger1 = 1
value = 5000

[State 1111302, Sound]
type = playsnd
trigger1 = !time
value = F7, 2

[State 1111302, FX]
type = explod
trigger1 = !time
anim = F 72
postype = p1
pos = -15, const(size.mid.pos.y)
sprpriority = -5
ownpal = 1

[State 1111302, End]
type = changestate
trigger1 = time >= 4
value = 1111303


;----- Falling -----
[Statedef 1111303]
type = A
physics = N
movetype = H

[State 1111303, turn]
type = turn
trigger1 = !time

[State 1111303, Accel]
type = veladd
trigger1 = 1
y = 0.4850;yaccel

[State 1111303, Track Nearest Player]
type = velset
trigger1 = !time
x = ((p2, pos x - pos x) * facing + 60) / 36.0
y = (pos y + 0.5 * 0.4850 * 36 ** 2) / -36.0

[State 1111303, Track Exact Player]
type = velset
trigger1 = !time
trigger1 = gethitvar(playerno)
trigger1 = playerNoExist(gethitvar(playerno))
x = ((player(gethitvar(playerno)), pos x - pos x) * facing + 60) / 36.0

[State 1111303, Vel]
type = velset
trigger1 = !time
trigger1 = vel x != [-8, 0]
x = ifelse(vel x <= -8, -8, 0)

[State 1111303, Anim]
type = changeanim
trigger1 = !time
value = ifelse(selfanimexist(5051), 5051, 5030)

[State 1111303, Anim]
type = changeanim
trigger1 = anim = 5030
trigger1 = !animtime
value = 5050

[State 1111303, Anim]
type = changeanim
trigger1 = anim = 5051
trigger1 = vel y > -2
value = 5061

[State 1111303, screen]
type = screenbound
trigger1 = 1
value = 1
movecamera = 0, 0

[State 1111303, Recover]
type = selfstate
trigger1 = alive
trigger1 = command = "recovery"
trigger1 = vel y > 0
trigger1 = pos y >= const(movement.air.gethit.groundrecover.ground.threshold)
value = 5200

[State 1111303, End]
type = selfstate
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 5100


;======================<ASHURA SENKUU>=============================
[Statedef 1400]
type = S
physics = N
movetype = I
anim = 1400
velset = 0, 0
ctrl = 0
sprpriority = -1
facep2 = 1

[State 1400, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(cmd_623kk), 1, ifelse(map(cmd_623pp), 2, ifelse(map(cmd_421kk), -1, -2)))
ignorehitpause = 1
persistent = 0

[State 1400, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(random < 250, 1, 2)
ignorehitpause = 1

[State 1400, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1400, Afterimage]
type = afterimage
trigger1 = animelem = 3
time = 2
timegap = 1
framegap = 6
length = ifelse((map(strength) = 2 || map(strength) = -2), 19, 13)
palbright = 0, 0, 0
paladd = 0, 0, 0
palmul = 0.9, 0.9, 0.9
palcontrast = 160, 160, 160
palpostbright = 0, 0, 0
trans = add1

[State 1400, Vel]
type = velset
trigger1 = animelemtime(2) > 0 && animelemtime(6) < 0
x = ifelse(map(strength) = 2, -7, ifelse(map(strength) = 1, -4, ifelse(map(strength) = -2, 7, 4))) * sin((time -2) / 2)

[State 1400, Vel]
type = velset
trigger1 = animelem = 6
x = ifelse(map(strength) = 2, 12, ifelse(map(strength) = 1, 7.5, ifelse(map(strength) = -2, -12, -7.5)))

[State 1400, Vel]
type = velmul
trigger1 = animelemtime(6) > ifelse((map(strength) = 2 || map(strength) = -2), 16, 9)
x = 0.9

[State 1400, Sound]
type = playsnd
trigger1 = animelem = 2
value = ifelse(var(1) = 2, 13, 3), ifelse(var(1) = 2, 15, 9)
channel = 0

[State 1400, Sound]
type = playsnd
trigger1 = animelem = 6
value = 6, 4
persistent = 0

[State 1400, Push]
type = playerpush
trigger1 = animelemtime(3) >= 0
value = 0

[State 1400, NHB]
type = nothitby
triggerall = animelemtime(6) < ifelse((map(strength) = 2 || map(strength) = -2), 28, 16)
trigger1 = animelemtime(6) < 0
trigger2 = animelemtime(6) >= 0
trigger2 = backedgebodydist > (-2 * vel x)
value = SCA, AA, AP, AT
time = 1

[State 1400, Turn]
type = turn
trigger1 = animelemtime(6) > 0 && p2dist x < 0

[State 1400, End]
type = changestate
trigger1 = animelemtime(6) >= ifelse((map(strength) = 2 || map(strength) = -2), 40, 24)
trigger2 = animelemtime(6) > 0
trigger2 = vel x < 0 && backedgebodydist <= 0
trigger3 = animelemtime(6) > 0
trigger3 = vel x > 0 && frontedgebodydist <= 0
value = 1401


;---Recovery---
[Statedef 1401]
type = S
physics = N
movetype = I
anim = 1401
velset = 0, 0
ctrl = 0
sprpriority = -1

[State 1401, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<RYUSOKYAKU>=============================
[Statedef 1500]
type = S
physics = S
movetype = A
ctrl = 0
anim = 1500
velset = 0, 0
poweradd = 100 * map(meterscaling)
sprpriority = 2
facep2 = 1
juggle = ifelse(p2statetype = L && !map(customcombo), 8, 0)

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1500, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 1500, Strength AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength"
value = ifelse(map(ai_combowindow) > 25, 2, ifelse(map(ai_combowindow) > 18, 1, 0))
ignorehitpause = 1

[State 1500, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1500, Anim]
type = changeanim
trigger1 = !time
value = ifelse(map(strength) = 2, 1502, ifelse(map(strength) = 1, 1501, 1500))

[State 1500, Pos]
type = posadd
trigger1 = animelem = 4
x = 24

[State 1500, Pos]
type = posadd
trigger1 = animelem = 5
x = 3

[State 1500, Pos]
type = posadd
trigger1 = animelem = 6
x = 6

[State 1500, Pos]
type = posadd
trigger1 = animelem = 7
x = -1

[State 1500, Pos]
type = posadd
trigger1 = animelem = 8
x = 7

[State 1500, Pos]
type = posadd
trigger1 = animelem = 9
x = 2

[State 1500, Pos]
type = posadd
trigger1 = animelem = 10
x = 22

[State 1500, Pos]
type = posadd
trigger1 = animelem = 14
x = ifelse(map(strength) = 2, 18, ifelse(map(strength) = 1, 16, 14))

[State 1500, Pos]
type = posadd
trigger1 = !animtime
x = 6

[State 1500, Sound]
type = playsnd
trigger1 = var(1) = 2
trigger1 = animelem = 2
value = 13, 0
channel = 0

[State 1500, Sound]
type = playsnd
trigger1 = var(1) != 2
trigger1 = animelem = 9
value = 3, ifelse(map(strength) = 2, 4, ifelse(map(strength) = 1, 5, 1))
channel = 0

[State 1500, Sound]
type = playsnd
trigger1 = var(1) = 2
trigger1 = animelem = 7
value = 13, ifelse(map(strength) = 2, 13, ifelse(map(strength) = 1, 3, 4))
channel = 0

[State 1500, Sound]
type = playsnd
trigger1 = animelem = 1
value = 0, 100

[State 1500, Dust]
type = explod
trigger1 = animelem = 3
anim = 7100
ID = 7100
sprpriority = 3
postype = p1
pos = -26, 0
scale = 0.5, 0.5
ownpal = 1

[State 1500, Hit]
type = hitdef
trigger1 = animelem = 10
;trigger1 = map(juggle) < 99 || map(customcombo)
ID = 1500
attr = S, SA
hitflag = MAFD
guardflag = M
priority = 4, Hit
damage = 60 + (map(strength) * 10), 15 + (map(strength) * 3)
dizzypoints = 100 * !map(customcombo)
getpower = ifelse(movehit, 25, 100) * map(meterscaling), ifelse(moveguarded, 25, 50) * map(meterscaling)
givepower = 40, 40
pausetime = 12, 12
guard.pausetime = 12, 12
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
ground.type = Low
air.type = Low
ground.hittime = 1 + 18
ground.slidetime = 15
air.hittime = 120
ground.velocity = -7.51, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -7.51
guard.cornerpush.veloff = 0
air.velocity = -4.31, 16 * (p2statetype != L)
air.cornerpush.veloff = 0
yaccel = 0.4850
fall = 0
air.fall = 1
fall.recover = (p2statetype = L)
p1sprpriority = sprpriority
forcestand = 1
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 20) * (map(sparkx.max) := 50), map(sparky) := -26
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
down.hittime = 18
down.velocity = 0, 0
fall.yvelocity = 0

[State 1500, Anim]
type = changeanim
trigger1 = time > 0
trigger1 = movecontact = 1 && hitpausetime
trigger1 = animelemtime(10) >= 0 && animelemtime(11) <= 0
trigger1 = hitpausetime <= 9
value = anim
elem = 11
ignorehitpause = 1

[State 1500, Shake]
type = envshake
trigger1 = animelem = 10
time = 24
freq = 180
ampl = 4
mul = 0.8

[State 1500, Sound]
type = playsnd
trigger1 = animelem = 10
value = 6, 3

[State 1500, Dust]
type = helper
trigger1 = animelem = 10
helpertype = normal
stateno = 8111
ID = 8100
name = "Impact Dust"
postype = p1
pos = 38, 0
ownpal = 1

[State Idle]
type = statetypeset
trigger1 = animelem = 11
movetype = I

[State 1500, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<EX RYUSOKYAKU>=============================
[Statedef 1520]
type = S
physics = S
movetype = A
ctrl = 0
anim = 1520
velset = 0, 0
poweradd = -500
sprpriority = 2
facep2 = 1
juggle = ifelse(p2statetype = L && !map(customcombo), 8, 0)

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = 1

[State 1520, Strength]
type = mapset
trigger1 = !time
map = "strength"
value = 2
ignorehitpause = 1

[State 1520, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1520, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 1520, EX FX]
type = playsnd
trigger1 = !time
value = 7, 6

[State 1520, EX FX]
type = explod
trigger1 = !time
trigger1 = 1 || map(exflash) := 30
anim = 7210
sprpriority = 3
postype = p1
pos = ceil(-10 * const(size.xscale)), ceil(-62 * const(size.yscale))
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1520, Pos]
type = posadd
trigger1 = animelem = 4
x = 24

[State 1520, Pos]
type = posadd
trigger1 = animelem = 5
x = 3

[State 1520, Pos]
type = posadd
trigger1 = animelem = 6
x = 6

[State 1520, Pos]
type = posadd
trigger1 = animelem = 7
x = -1

[State 1520, Pos]
type = posadd
trigger1 = animelem = 8
x = 7

[State 1520, Pos]
type = posadd
trigger1 = animelem = 9
x = 2

[State 1520, Pos]
type = posadd
trigger1 = animelem = 10
x = 22

[State 1520, Pos]
type = posadd
trigger1 = animelem = 14
x = 16

[State 1520, Pos]
type = posadd
trigger1 = !animtime
x = 6

[State 1520, Sound]
type = playsnd
trigger1 = var(1) = 2
trigger1 = animelem = 2
value = 13, 0
channel = 0

[State 1520, Sound]
type = playsnd
trigger1 = var(1) = 2
trigger1 = animelem = 7
value = 13, 6
channel = 0

[State 1520, Sound]
type = playsnd
trigger1 = var(1) != 2
trigger1 = animelem = 9
value = 3, ifelse(map(strength) = 2, 5, ifelse(map(strength) = 1, 4, 1))
channel = 0

[State 1520, Sound]
type = playsnd
trigger1 = animelem = 1
value = 0, 100

[State 1520, Dust]
type = explod
trigger1 = animelem = 3
anim = 7100
ID = 7100
sprpriority = 3
postype = p1
pos = -26, 0
scale = 0.5, 0.5
ownpal = 1

[State 1520, Hit]
type = hitdef
trigger1 = animelem = 10
;trigger1 = map(juggle) < 99
ID = 1520
attr = S, SA
hitflag = MAFD
guardflag = M
priority = 4, Hit
damage = 80, 20
dizzypoints = 100 * !map(customcombo)
getpower = 0, 0
givepower = 40, 40
pausetime = 12, 12
guard.pausetime = 12, 12
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
ground.type = Low
air.type = Low
ground.hittime = 1 + 18
ground.slidetime = 15
air.hittime = 120
ground.velocity = -7.51, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -7.51
guard.cornerpush.veloff = 0
air.velocity = -4.31, 16 * (p2statetype != L)
air.cornerpush.veloff = 0
yaccel = 0.4850
fall = 0
fall.recover = (p2statetype = L)
fall.recovertime = 120
p1sprpriority = sprpriority
forcestand = 1
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 20) * (map(sparkx.max) := 50), map(sparky) := -26
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -1, 1)
envshake.freq = 180
down.hittime = 18
down.velocity = 0, 0
fall.yvelocity = 0

[State 1520, Anim]
type = changeanim
trigger1 = time > 0
trigger1 = movecontact = 1 && hitpausetime
trigger1 = animelemtime(10) >= 0 && animelemtime(11) <= 0
trigger1 = hitpausetime <= 9
value = anim
elem = 11
ignorehitpause = 1

[State 1520, Shake]
type = envshake
trigger1 = animelem = 10
time = 24
freq = 180
ampl = 4
mul = 0.8

[State 1520, Sound]
type = playsnd
trigger1 = animelem = 10
value = 6, 3

[State 1520, Dust]
type = helper
trigger1 = animelem = 10
helpertype = normal
stateno = 8111
ID = 8100
name = "Impact Dust"
postype = p1
pos = 38, 0
ownpal = 1

[State Idle]
type = statetypeset
trigger1 = animelem = 11
movetype = I

[State 1520, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<DENJIN RENKI>=============================
[Statedef 1900]
type = S
physics = S
movetype = I
anim = 1900
ctrl = 0
velset = 0, 0
poweradd = 50 * map(meterscaling)
sprpriority = 2
facep2 = 1

[State 1900, Erase Inputs]
type = mapset
map = "erase_special"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 1900, Sound]
type = playsnd
trigger1 = animelem = 2
value = 5, 5
channel = 0
freqmul = 0.98 + (random / 25000.0)

[State 1900, Denjin Renki]
type = mapset
map = "denjinrenki"
trigger1 = animelem = 8
value = 1

[State 1900, PalFX]
type = palfx
trigger1 = animelem = 8
time = 8
add = 0, 128, 255
sinadd = 0, -128, -255, 32

[State 1900, Sound]
type = playsnd
trigger1 = animelem = 8
value = 6, 6

[State 199, Shake]
type = envshake
trigger1 = animelem = 8
time = 4
ampl = 2
freq = 180

[State 1900, Particles]
type = explod
trigger1 = animelem = 8
anim = 8155
ID = 8155
sprpriority = 3
postype = p1
pos = -6, -54
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
scale = 0.33, 0.45
bindtime = -1
ownpal = 1

[State 1900, Particles]
type = explod
trigger1 = animelem = 8
anim = 8155
ID = 8155
sprpriority = 3
postype = p1
pos = -32, -20
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
scale = 0.167, 0.33
bindtime = -1
ownpal = 1

[State 1900, Particles]
type = explod
trigger1 = animelem = 8
anim = 8155
ID = 8155
sprpriority = 3
postype = p1
pos = 22, -20
facing = ifelse(random < 500, -1, 1)
vfacing = ifelse(random < 500, -1, 1)
scale = 0.167, 0.33
bindtime = -1
ownpal = 1

[State 1900, Particles]
type = explod
trigger1 = animelemtime(8) = [0, 7]
anim = 3031
sprpriority = 3
postype = p1
pos = -5, -54
random = 20, 20
vel = (2 + (random / 500.0)) * ifelse(random < 500, -1, 1), (2 + (random / 500.0)) * ifelse(random < 500, -1, 1)
scale = ifelse(random < 500, -0.5, 0.5), ifelse(random < 500, -0.5, 0.5)
angle = 90 * (random % 4)
ownpal = 1

[State 1900, Dust]
type = explod
trigger1 = animelem = 8
anim = 7105
sprpriority = -10
postype = p1
pos = -6, 0
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1
ownpal = 1

[State 1900, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;============================================<PUNCH ZERO COUNTER>=================================================
[Statedef 2900]
type = S
physics = N
movetype = A
anim = 2900
ctrl = 0
velset = 0, 0
sprpriority = 2
poweradd = 0

[State 2900, NHB]
type = nothitby
trigger1 = animelemtime(3) < 0
value = SCA
time = 1
ignorehitpause = 1

[State 2900, Sound]
type = playsnd
trigger1 = animelem = 1
value = ifelse(var(1) = 2, 13, 3), 6 + (random % 3)
channel = 0

[State 2900, Sound]
type = playsnd
trigger1 = animelem = 2
value = 1, 3
channel = 1

[State 2900, Hit]
type = hitdef
trigger1 = animelem = 3
attr = S, SA
hitflag = MAF
guardflag = M
priority = 4, Hit
damage = 50, 13
dizzypoints = 0
getpower = 0, 0
givepower = 40, 40
pausetime = 12, 12
guard.pausetime = 12, 12
animtype = Diagup
air.animtype = Diagup
fall.animtype = Diagup
ground.type = Low
air.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
air.hittime = 120
ground.velocity = -5.54, -5.25
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
air.velocity = -5.54, -5.25
air.cornerpush.veloff = 0
yaccel = 0.4850
fall = 1
fall.recover = 1
fall.recovertime = 120
forcestand = 1
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 40) * (map(sparkx.max) := 65), map(sparky) := -63
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -2, 2)
envshake.freq = 180
kill = 0

[State 2900, Type]
type = statetypeset
trigger1 = animelem = 4
movetype = I

[State 2900, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;============================================<KICK ZERO COUNTER>=================================================
[Statedef 2910]
type = C
physics = N
movetype = A
anim = 2910
ctrl = 0
velset = 0, 0
sprpriority = 2
poweradd = 0

[State 2910, NHB]
type = nothitby
trigger1 = animelemtime(5) < 0
value = SCA
time = 1
ignorehitpause = 1

[State 2910, Sound]
type = playsnd
trigger1 = animelem = 1
value = ifelse(var(1) = 2, 13, 3), 6 + (random % 3)
channel = 0

[State 2910, Sound]
type = playsnd
trigger1 = animelem = 4
value = 1, 6
channel = 1

[State 2910, Hit]
type = hitdef
trigger1 = animelem = 5
attr = C, SA
hitflag = MAF
guardflag = M
priority = 4, Hit
damage = 50, 13
dizzypoints = 0
getpower = 0, 0
givepower = 40, 40
pausetime = 12, 12
guard.pausetime = 12, 12
animtype = Diagup
air.animtype = Diagup
fall.animtype = Diagup
ground.type = Low
air.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
air.hittime = 120
ground.velocity = -5.54, -5.25
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
air.velocity = -5.54, -5.25
air.cornerpush.veloff = 0
yaccel = 0.4850
fall = 1
fall.recover = 1
fall.recovertime = 120
forcestand = 1
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
sparkno = -1 + 0 * (map(sparkno) := 8013)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 35) * (map(sparkx.max) := 76), map(sparky) := -6
envshake.time = 10
envshake.ampl = ifelse((gametime % 2), -2, 2)
envshake.freq = 180
kill = 0

[State 2910, Sprite Priority]
type = sprpriority
trigger1 = animelem = 6
value = -1

[State 2910, Type]
type = statetypeset
trigger1 = animelem = 6
movetype = I

[State 2910, End]
type = changestate
trigger1 = !animtime
value = 11
ctrl = 1
