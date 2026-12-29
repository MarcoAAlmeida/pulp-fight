; ______________________________
;| Ryu by Phantom.of.the.Server |
; ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
;==============================================================================================
;========================================<SUPER STATES>========================================
;==============================================================================================

;======================<SHINKUU HADOU KEN>=============================
[Statedef 3000]
type = S
physics = S
movetype = A
anim = 3000
ctrl = 0
velset = 0, 0
poweradd = -1000 + 0 * (map(superlevel) := 1)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
trigger1 = map(supercancelflag) || map(hypercancelflag)
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3000, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3000, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = ifelse(map(str_z), 2, ifelse(map(str_y), 1, 0))
ignorehitpause = 1
persistent = 0

[State 3000, Button AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = 2
ignorehitpause = 1

[State 3000, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3000, Width]
type = width
trigger1 = animelemtime(8) = -1
value = 20, 0

[State 3000, Sound]
type = playsnd
trigger1 = time = 3
value = ifelse(var(1) = 2, 14, 4), 7
channel = 0

[State 3000, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-15 * const(size.xscale)), ceil(-73 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 9200, Cut-in]
type = Explod
trigger1 = time = 3
anim = 9200
ID = 9200
postype = back
pos = -66, 44
vel = 1.5, 0
sprpriority = -5
removetime = 44
supermovetime = 9999
pausemovetime = 9999
ownpal = 1

[State 3000, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(-15 * const(size.xscale)), ceil(-73 * const(size.yscale))
sound = s0, 8500
darken = !map(cfg_superfx)
p2defmul = 1

[State 3000, NHB]
type = nothitby
trigger1 = animelemtime(8) < -1
time = 1
value = SCA

[State 3000, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 8
value2 = SCA, AA, AT
time = 1

[State 3000, Hadouken]
type = helper
trigger1 = animelem = 8
helpertype = normal
stateno = 3005
ID = 3005
name = "Shinkuu Hadouken"
postype = p1
pos = 80, -66
size.xscale = 0.5
size.yscale = 0.5
ownpal = 1

[State 3000, Dust]
type = explod
trigger1 = animelem = 8
anim = 7106
ID = 7106
sprpriority = 3
postype = p1
pos = 50, 4
ownpal = 1
scale = 0.75, 0.5
pausemovetime = -1
supermovetime = -1

[State 3000, Sound]
type = playsnd
trigger1 = animelem = 7
value = ifelse(var(1) = 2, 14, 4), ifelse(var(1) = 2, 0, 8)
channel = 0

[State 3000, Sound]
type = playsnd
trigger1 = animelem = 8
value = 6, ifelse(var(1) = 2, 8, 0)

[State 3000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<DENJIN HADOU KEN>=============================
;----- Startup -----
[Statedef 3020]
type = S
physics = S
movetype = A
anim = 3020
ctrl = 0
velset = 0, 0
poweradd = -1000 + 0 * (map(superlevel) := 1)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3020, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3020, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3020, Width]
type = width
trigger1 = 1
value = 16, 0

[State 3020, NHB]
type = nothitby
trigger1 = animtime
time = 1
value = SCA

[State 3020, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 18
channel = 0

[State 3020, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-5 * const(size.xscale)), ceil(-69 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 9200, Cut-in]
type = Explod
trigger1 = time = 3
anim = 9200
ID = 9200
postype = back
pos = -66, 44
vel = 1.5, 0
sprpriority = -5
removetime = 44
supermovetime = 9999
pausemovetime = 9999
ownpal = 1

[State 3020, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(-5 * const(size.xscale)), ceil(-69 * const(size.yscale))
sound = s0, 8500
darken = !map(cfg_superfx)
p2defmul = 1

[State 3020, Denjin Var Start]
type = mapset
trigger1 = !time
map = "denjinlevel"
value = ifelse(map(denjinrenki), 10, 0)

[State 3020, Denjin Renki]
type = mapset
map = "denjinrenki"
trigger1 = 1
value = 0

[State 3020, Electricity]
type = explod
trigger1 = time >= 30
trigger1 = !numexplod(3027)
anim = 3027
ID = 3027
sprpriority = 3
postype = p1
pos = -5, -69
facing = -1
bindtime = -1
removetime = 180
scale = 0.125, 0.125
removeongethit = 1
supermovetime = cond(numenemy, (p2, pausetime), 60)
ownpal = 1

[State 3020, End]
type = changestate
trigger1 = !animtime
value = 3021


;----- Charging -----
[Statedef 3021]
type = S
physics = S
movetype = A
anim = 3021
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3021, Width]
type = width
trigger1 = 1
value = 16, 0

[State 3021, Electricity]
type = modifyexplod
trigger1 = numexplod(3027)
ID = 3027
scale = 0.125 + (0.004105 * map(denjinlevel)), 0.125 + (0.004105 * map(denjinlevel))

[State 3021, Denjin Var]
type = mapadd
triggerall = time
triggerall = map(denjinlevel) < 120
trigger1 = !AIlevel
trigger1 = command = "/x" || command = "/y" || command = "/z"
trigger2 = AIlevel
map = "denjinlevel"
value = 1

[State 3021, Denjin Var]
type = mapadd
triggerall = time
triggerall = map(denjinlevel) < 120
trigger1 = !AIlevel
trigger1 = command = "/x" || command = "/y" || command = "/z"
trigger1 = command = "F" || command = "B" || command = "U" || command = "D"; no diagonals
trigger2 = AIlevel
trigger2 = random < 333
map = "denjinlevel"
value = 1

[State 3021, Flash]
type = palfx
triggerall = !AIlevel
triggerall = map(denjinlevel) < 120
trigger1 = command = "/x" || command = "/y" || command = "/z"
trigger1 = command = "F" || command = "B" || command = "U" || command = "D"; no diagonals
trigger2 = AIlevel
trigger2 = random < 333
time = 1
add = 48, 48, 48

[State 3021, Level 2 indicator]
type = explod
trigger1 = map(denjinlevel) = [10, 29]
anim = 3030
ID = 3030
sprpriority = 4
postype = p1
pos = -5, -69
scale = ifelse(random < 500, -0.5, 0.5), ifelse(screenpos y <= 165, 0.5, (screenpos y - 70) / 190.0)
ownpal = 1
persistent = 0

[State 3021, Level 3 indicator]
type = explod
trigger1 = map(denjinlevel) = [30, 59]
anim = 3030
ID = 3030
sprpriority = 4
postype = p1
pos = -5, -69
scale = ifelse(random < 500, -0.5, 0.5), ifelse(screenpos y <= 165, 0.5, (screenpos y - 70) / 190.0)
ownpal = 1
persistent = 0

[State 3021, Level 4 indicator]
type = explod
trigger1 = map(denjinlevel) = [60, 119]
anim = 3030
ID = 3030
sprpriority = 4
postype = p1
pos = -5, -69
scale = ifelse(random < 500, -0.5, 0.5), ifelse(screenpos y <= 165, 0.5, (screenpos y - 70) / 190.0)
ownpal = 1
persistent = 0

[State 3021, Level 5 indicator]
type = explod
trigger1 = map(denjinlevel) >= 120
anim = 3030
ID = 3030
sprpriority = 4
postype = p1
pos = 68, -68
scale = ifelse(random < 500, -0.5, 0.5), ifelse(screenpos y <= 165, 0.5, (screenpos y - 70) / 190.0)
ownpal = 1
persistent = 0

[State 3021, Level 2 flash]
type = palfx
trigger1 = map(denjinlevel) >= 10
time = 6
add = 0, 128, 255
sinadd = 0, -128, -255, 24
persistent = 0

[State 3021, Level 3 flash]
type = palfx
trigger1 = map(denjinlevel) >= 30
time = 6
add = 0, 128, 255
sinadd = 0, -128, -255, 24
persistent = 0

[State 3021, Level 4 flash]
type = palfx
trigger1 = map(denjinlevel) >= 60
time = 6
add = 0, 128, 255
sinadd = 0, -128, -255, 24
persistent = 0

[State 3021, Level 5 flash]
type = palfx
trigger1 = map(denjinlevel) >= 120
time = 6
add = 0, 128, 255
sinadd = 0, -128, -255, 24
persistent = 0

[State 3021, Level 2 snd]
type = playsnd
trigger1 = map(denjinlevel) >= 10
value = 6, 7
freqmul = 1.00
persistent = 0

[State 3021, Level 3 snd]
type = playsnd
trigger1 = map(denjinlevel) >= 30
value = 6, 7
freqmul = 1.10
persistent = 0

[State 3021, Level 4 snd]
type = playsnd
trigger1 = map(denjinlevel) >= 60
value = 6, 7
freqmul = 1.21
persistent = 0

[State 3021, Level 5 snd]
type = playsnd
trigger1 = map(denjinlevel) >= 120
value = 6, 7
freqmul = 1.33
persistent = 0

[State 3021, Sound]
type = playsnd
trigger1 = (time % 20) = 1
value = 6, 14
channel = 1

[State 3021, End]
type = changestate
triggerall = time >= 1
trigger1 = map(denjinlevel) >= 120
trigger2 = !AIlevel
trigger2 = command != "/x" && command != "/y" && command != "/z"
trigger3 = AIlevel
trigger3 = p2dist x < 0 || p2movetype = A || inguarddist
trigger3 = random < 200
trigger4 = AIlevel
trigger4 = p2bodydist x < 90
trigger4 = p2, vel x >= 0 && p2, vel y < 0
trigger4 = random < 200
trigger5 = AIlevel
trigger5 = p2bodydist x < 180 && p2, ctrl
trigger5 = map(denjinlevel) > 60; 4 hits
trigger5 = random < 20
value = 3022


;----- Firing -----
[Statedef 3022]
type = S
physics = S
movetype = A
anim = 3022
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3022, Width]
type = width
trigger1 = 1
value = 16, 0

[State 3022, Remove Electricity]
type = removeexplod
trigger1 = numexplod(3027)
ID = 3027

[State 3022, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 1
value2 = SCA, AA, AT
time = 1

[State 3022, Hadouken]
type = helper
trigger1 = animelem = 1
helpertype = normal
stateno = 3025
ID = 3025
name = "Denjin Hadouken"
postype = p1
pos = 80, -66
size.xscale = 0.5
size.yscale = 0.5
ownpal = 1

[State 3022, Dust]
type = explod
trigger1 = animelem = 1
anim = 7106
sprpriority = 3
postype = p1
pos = 50, 4
ownpal = 1
scale = 0.75, 0.5
pausemovetime = -1
supermovetime = -1

[State 3022, Sound]
type = playsnd
trigger1 = animelem = 1
value = 4, ifelse(map(denjinlevel) < 30, 0, 8)
channel = 0

[State 3022, Sound]
type = playsnd
trigger1 = animelem = 1
value = 6, ifelse(var(1) = 2, 8, 0)

[State 3022, End]
type = changestate
trigger1 = anim = 3022 && !animtime
value = 0
ctrl = 1


;========================<SHOCKED>=============================
[Statedef 7696]
type = U
physics = N
movetype = H
ctrl = 0
velset = 0, 0

[State 7696, Pos]
type = posset
trigger1 = pos y > 0
y = 0

[State 7696, Anim]
type = changeanim
trigger1 = !time
trigger1 = anim != 7696 && selfanimexist(7696)
value = 7696

[State 7696, Anim]
type = changeanim
trigger1 = !time
trigger1 = anim != 9010 && !selfanimexist(7696) && selfanimexist(9010)
value = 9010

[State 7696, Anim]
type = changeanim
trigger1 = !time
trigger1 = !selfanimexist(7696) && !selfanimexist(9010)
value = ifelse(statetype != A, 5002, 5030)

[State 7696, Shocked Anim PalFX]
type = palfx
trigger1 = anim = 7696 || anim = 9010
time = 1
color = 256

[State 7696, Shocked Anim PalFX]
type = palfx
trigger1 = random < 500
trigger1 = anim = 7696 || anim = 9010
time = 1
color = -256
invertall = 1

[State 7696, PalFX]
type = palfx
trigger1 = hitshakeover
time = 18
color = -256
invertall = 1
sinadd = 255, 255, 255, 4

[State 7696, End]
type = selfstate
trigger1 = hitshakeover
value = ifelse(gethitvar(fall) || pos y, 5020, 5000)


;========================<FORCE DIZZY>=============================
[Statedef 1115310]
type = A
physics = N
movetype = H
velset = 0, 0

[State 1115310, NHB]
type = nothitby
trigger1 = 1
value = SCA

[State 1115310, Dizzy]
type = dizzyset
trigger1 = 1
value = 1

[State 1115310, Dizzy]
type = dizzypointsset
trigger1 = 1
value = 0

[State 1115310, Normal Anim]
type = changeanim
trigger1 = !time
value = ifelse((hitfall || pos y), 5030, 5002)

[State 1115310, Shocked Anim]
type = changeanim
trigger1 = !time
trigger1 = gethitvar(chainid) = 3025
trigger1 = selfanimexist(7696)
value = 7696

[State 1115310, Freeze Anim]
type = changeanim
trigger1 = time > 0
trigger1 = anim != 7696
value = anim

[State 1115310, Shake]
type = offset
trigger1 = 1
x = ifelse((gametime % 2), -1, 1)

[State 1115310, End]
type = changestate
trigger1 = hitshakeover
trigger1 = hitfall || pos y
value = 1115312

[State 1115310, End]
type = changestate
trigger1 = hitshakeover
value = 1115311


;----- Ground hit -----
[Statedef 1115311]
type = S
physics = S
movetype = H

[State 1115311, NHB]
type = nothitby
trigger1 = 1
value = SCA

[State 1115311, Dizzy]
type = dizzyset
trigger1 = 1
value = 1

[State 1115311, Dizzy]
type = dizzypointsset
trigger1 = 1
value = 0

[State 1115311, Vel]
type = hitvelset
trigger1 = !time
x = 1

[State 1115311, Anim]
type = changeanim
trigger1 = !animtime
trigger1 = anim != 5007
value = 5007

[State 1115311, Vel]
type = velset
trigger1 = time >= gethitvar(slidetime)
x = 0

[State 1115311, Vel]
type = velset
trigger1 = hitover
x = 0

[State 1115311, Defense]
type = defencemulset
trigger1 = hitover
value = 1

[State 1115311, End]
type = selfstate
trigger1 = hitover
value = const(StateDizzyFallDown_standCrouch)
ctrl = 0


;----- Knocked away -----
[Statedef 1115312]
type = A
physics = N
movetype = H
ctrl = 0

[State 1115312, NHB]
type = nothitby
trigger1 = 1
value = SCA

[State 1115312, Dizzy]
type = dizzyset
trigger1 = 1
value = 1

[State 1115312, Dizzy]
type = dizzypointsset
trigger1 = 1
value = 0

[State 1115312, NHB]
type = nothitby
trigger1 = 1
value = SCA

[State 1115312, Accel]
type = veladd
trigger1 = 1
y = 0.4850;yaccel

[State 1115312, Vel]
type = velset
trigger1 = !time
x = ifelse(p2dist x < 0, 4.31, -4.31)
y = -7.36

[State 1115312, Anim]
type = changeanim
trigger1 = anim != [5000, 5199]
trigger1 = selfanimexist(5030)
value = 5030

[State 1115312, Anim]
type = changeanim
trigger1 = !animtime
trigger1 = anim < 5035
trigger1 = selfanimexist(5035)
value = 5035

[State 1115312, Anim]
type = changeanim
trigger1 = !animtime
trigger1 = anim = 5035
value = 5050

[State 1115312, Anim]
type = changeanim
trigger1 = anim = 5052
trigger1 = vel y >= const240p(2)
trigger1 = selfanimexist(5062)
value = 5062
persistent = 0

[State 1115312, End]
type = selfstate
trigger1 = vel y > 0
trigger1 = pos y >= ifelse(anim = 5052, 0, const(movement.air.gethit.groundlevel))
value = const(statedizzyfalldown_air)


;======================<METSU HADOU KEN>=============================
[Statedef 3040]
type = S
physics = S
movetype = A
anim = 3040
ctrl = 0
velset = 0, 0
poweradd = -3000 + 0 * (map(superlevel) := 3) + 0 * (map(superlevel) := 3)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3040, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3040, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3040, Sound]
type = playsnd
trigger1 = time = 3
value = 15, 18
channel = 0

[State 3040, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7520
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-15 * const(size.xscale)), ceil(-73 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3040, Super Pause]
type = superpause
trigger1 = time = 3
time = 45
movetime = 45
anim = ifelse(map(cfg_superfx), -1, 102)
pos = ceil(-15 * const(size.xscale)), ceil(-73 * const(size.yscale))
sound = s0, 8520
darken = !map(cfg_superfx)
p2defmul = 1

[State 3040, NHB]
type = nothitby
trigger1 = 1
time = 10
value = SCA

[State 3040, End]
type = changestate
trigger1 = time >= 43
value = 3041


;----- Charge -----
[Statedef 3041]
type = S
physics = S
movetype = A
anim = 3041
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3041, Metsu Var Reset]
type = mapset
trigger1 = !time
map = "denjinlevel"
value = 0

[State 3041, Metsu Var]
type = mapadd
trigger1 = map(denjinlevel) < 120
map = "denjinlevel"
value = 1

[State 3041, Shake]
type = envshake
trigger1 = !(time % 4)
time = 4
freq = 180
ampl = ifelse(map(denjinlevel) > 80, 3, ifelse(map(denjinlevel) > 40, 2, 1))

[State 3041, BGPalFX]
type = bgpalfx
trigger1 = map(denjinlevel) = [0, 120]
mul = 256 + ceil(2.13 * map(denjinlevel)), 256 - ceil(2.13 * map(denjinlevel)), 256 - ceil(2.13 * map(denjinlevel))
add = -ceil(map(denjinlevel) / 1.6), -ceil(map(denjinlevel) / 1.6), -ceil(map(denjinlevel) / 1.6)
color = 256 - floor(map(denjinlevel) * 2.13)
time = 2

[State 3041, Sound]
type = playsnd
trigger1 = !time
value = 13, 21
channel = 0

[State 3041, Sound]
type = playsnd
trigger1 = 1
value = 6, 15
channel = 3
lowpriority = time

[State 3041, Sound]
type = playsnd
trigger1 = !time
value = 6, 9
channel = 4

[State 3041, FX]
type = explod
trigger1 = !numexplod(3047)
anim = 3047
ID = 3047
sprpriority = 3
postype = p1
pos = -16, -72
bindtime = -1
removetime = -1
removeongethit = 1
ownpal = 1
persistent = 0

[State 3041, Grow]
type = modifyexplod
trigger1 = numexplod(3047)
ID = 3047
scale = 0.5 + 0.0125 * map(denjinlevel), 0.5 + 0.0125 * map(denjinlevel)

[State 3041, Beam]
type = changestate
trigger1 = map(denjinlevel) >= 120
value = 3050

[State 3041, Fireball]
type = changestate
triggerall = time >= 3
trigger1 = !AIlevel
trigger1 = command != "/x" && command != "/y" && command != "/z"
trigger2 = AIlevel
trigger2 = p2dist x < 0 || inguarddist
value = 3042


;----- Fire -----
[Statedef 3042]
type = S
physics = S
movetype = A
anim = 3042
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3041, BGPalFX]
type = bgpalfx
trigger1 = !time
time = 60
add = -ceil(map(denjinlevel) / 1.6), -ceil(map(denjinlevel) / 1.6), -ceil(map(denjinlevel) / 1.6)
sinadd = ceil(map(denjinlevel) / 1.6), ceil(map(denjinlevel) / 1.6), ceil(map(denjinlevel) / 1.6), 240

[State 3041, Grow]
type = modifyexplod
trigger1 = numexplod(3047)
trigger1 = animelemtime(2) < 0
ID = 3047
postype = p1
pos = -5, -70
scale = 0.375 + 0.0094 * map(denjinlevel), 0.375 + 0.0094 * map(denjinlevel)
angle = 45

[State 3042, Remove FX]
type = removeexplod
trigger1 = numexplod(3047)
trigger1 = animelemtime(2) >= 0
ID = 3047

[State 3042, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 2
value2 = SCA, AA, AT
time = 2
;value2 does not override previous NHB

[State 3042, Hadouken]
type = helper
trigger1 = animelem = 2
helpertype = normal
stateno = 3045
ID = 3045
name = "Metsu Hadouken"
postype = p1
pos = 83, -66
ownpal = 1

[State 3042, Dust]
type = explod
trigger1 = animelem = 2
anim = 7106
sprpriority = 3
postype = p1
pos = 50, 4
ownpal = 1
scale = 0.75, 0.5
pausemovetime = -1
supermovetime = -1

[State 3042, Sound]
type = playsnd
trigger1 = animelem = 2
value = 15, 22
channel = 0

[State 3042, Sound]
type = playsnd
trigger1 = animelem = 2
value = 6, ifelse(var(1) = 2, 8, 0)

[State 3042, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<RYUKOKU HADOKEN>=============================
[Statedef 3050]
type = S
physics = S
movetype = A
anim = 3050
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3050, Width]
type = width
trigger1 = 1
value = 24, 0

[State 3050, Grow]
type = modifyexplod
trigger1 = numexplod(3047)
trigger1 = animelemtime(2) < 0
ID = 3047
postype = p1
pos = -5, -70
scale = 0.375 + 0.0094 * map(denjinlevel), 0.375 + 0.0094 * map(denjinlevel)
angle = 45

[State 3050, Remove FX]
type = removeexplod
trigger1 = numexplod(3047)
trigger1 = animelemtime(2) >= 0
ID = 3047

[State 3050, Sound]
type = playsnd
trigger1 = !time
value = 13, 6
channel = 0

[State 3050, Shake]
type = envshake
trigger1 = !(time % 4)
trigger1 = animelemtime(2) >= 0
time = 4
freq = 180
ampl = 2

[State 3050, Hadouken]
type = helper
trigger1 = animelemtime(2) >= 0
trigger1 = !numhelper(3055)
helpertype = normal
stateno = 3055
ID = 3055
name = "Ryu Koku Hadouken"
postype = p1
ownpal = 1
persistent = 0

[State 3050, Sound]
type = playsnd
trigger1 = numhelper(3055)
value = 6, 1
abspan = 0
persistent = 0

[State 3050, Dust]
type = explod
trigger1 = animelem = 2
anim = 7106
sprpriority = 3
postype = p1
pos = 45, 0
scale = 1.5, 1.5
ownpal = 1
pausemovetime = -1
supermovetime = -1

[State 3050, Anim]
type = changestate
trigger1 = animelemtime(2) >= 0
trigger1 = !numhelper(3055)
value = 3051


;----- Recovery -----
[Statedef 3051]
type = S
physics = S
movetype = I
anim = 3051
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3051, Sound]
type = playsnd
trigger1 = animelem = 8
trigger1 = !winko
value = ifelse(var(1) = 2, 5010, 5000), ifelse(var(1) = 2, 3, 5)
channel = 0

[State 3051, Sound]
type = playsnd
trigger1 = animelem = 8
trigger1 = winko
value = 15, 7
channel = 0

[State 3051, Sound]
type = playsnd
trigger1 = animelem = 8
value = 0, 52

[State 3051, Dust]
type = explod
trigger1 = animelem = 8
anim = 7102
ID = 7102
sprpriority = -4
postype = p1
pos = -5, 0
scale = 0.33, 0.33
ownpal = 1
pausemovetime = -1
supermovetime = -1

[State 3051, Win]
type = changestate
trigger1 = winko
trigger1 = animelemtime(9) >= 0
trigger1 = animelemtime(15) < 0
value = 3052

[State 3051, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<NIDAN SHORYUU TSUKI>=============================
[Statedef 3100]
type = S
physics = N
movetype = A
anim = 3100
ctrl = 0
velset = 0, 0
poweradd = -1000 + 0 * (map(superlevel) := 1)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3100, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3100, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3100, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 21
channel = 0

[State 3100, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(3 * const(size.xscale)), ceil(-66 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 9200, Cut-in]
type = Explod
trigger1 = time = 3
anim = 9200
ID = 9200
postype = back
pos = -66, 44
vel = 1.5, 0
sprpriority = -5
removetime = 44
supermovetime = 9999
pausemovetime = 9999
ownpal = 1

[State 3100, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(3 * const(size.xscale)), ceil(-66 * const(size.yscale))
sound = s0, 8500
darken = !map(cfg_superfx)
p2defmul = 1

[State 3100, NHB]
type = nothitby
trigger1 = anim = 3100
trigger1 = animelemtime(5) < 0
time = 1
value = SCA

[State 3100, Vel]
type = velset
trigger1 = anim = 3100
trigger1 = animelemtime(6) = 1
x = 10

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3100
trigger1 = animelem = 5
value = 6, 12

[State 3100, Dust]
type = explod
trigger1 = anim = 3100
trigger1 = animelemtime(5) >= 0 && vel x > 0.5 && !(time % 2)
anim = 7103
ID = 7103
sprpriority = 3
postype = p1
pos = 45, 0
vel = -2, 0
ownpal = 1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3100
trigger1 = animelem = 5
value = 3, 3
channel = 0

[State 3100, Switch]
type = changeanim
trigger1 = anim = 3100
trigger1 = movehit = 1
trigger1 = animelemtime(7) >= 1 && animelemtime(8) < 1
value = 3101

[State 3100, Shin var]
type = mapset
trigger1 = !time
map = "sfa3shin"
value = 0

[State 3100, Shin var]
type = poweradd
triggerall = power >= 2000
triggerall = anim = 3101 && animelemtime(5) < 0
trigger1 = !AIlevel
trigger1 = map(cmd_236236kk)
trigger2 = AIlevel
trigger2 = animelem = 4
trigger2 = map(p2bodydistx) = [0, 30] && random < 500
value = -2000 + 0 * (map(sfa3shin) := 1)
ignorehitpause = 1
persistent = 0

[State 3100, Shin palfx]
type = palfx
trigger1 = map(sfa3shin)
trigger1 = anim = 3101
trigger1 = animelemtime(5) < 0
time = 20
add = 255, 255, 255
sinadd = -255, -255, -255, 80
ignorehitpause = 1
persistent = 0

[State 3100, Shin Shoryuken]
type = changestate
trigger1 = map(sfa3shin)
trigger1 = anim = 3101
trigger1 = animelem = 5
value = 4100

[State 3100, Vel]
type = velset
trigger1 = anim = 3101
trigger1 = animelemtime(5) >= 0 && animelemtime(7) < 0 && map(p2bodydistx) > 0
x = 5

[State 3100, Accel]
type = veladd
trigger1 = vel x > 0
x = -0.667

[State 3100, Accel]
type = velset
trigger1 = vel x < 0
x = 0

[State 3100, Accel]
type = veladd
trigger1 = anim = 3101
trigger1 = animelemtime(7) >= 1
y = 0.704

[State 3100, Vel]
type = velset
trigger1 = anim = 3101
trigger1 = animelem = 6
x = 11.13

[State 3100, Vel]
type = velset
trigger1 = anim = 3101
trigger1 = animelemtime(7) = 1
y = -12.679

[State 3100, Type]
type = statetypeset
trigger1 = anim = 3101
trigger1 = animelem = 7
statetype = A
physics = N

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3101
trigger1 = animelem = 6
trigger1 = !map(sfa3shin)
value = 4, 5
channel = 0
ignorehitpause = 1
persistent = 0

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3101
trigger1 = animelemtime(7) = 1
value = 0, 41

[State 3100, Dust]
type = helper
trigger1 = anim = 3101
trigger1 = animelemtime(7) = 1
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 3100, Dust]
type = helper
trigger1 = anim = 3101
trigger1 = animelem = 6
helpertype = normal
stateno = 4105
ID = 4105
name = "B&W Dust"
postype = p1
pos = ceil(p2dist x /2.0), 0
ownpal = 1
size.xscale = 2
size.yscale = 2

[State 3100, Hit Elbow]
type = hitdef
trigger1 = (animelem = 5 || animelem = 6) && anim = 3100
trigger1 = map(juggle) < (1 + hitcount)
ID = 3100
attr = S, HA
damage = 40, 10
dizzypoints = 0
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
guard.pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 25) * (map(sparkx.max) := 40), map(sparky) := ifelse((animelem = 6), -50, -36)
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 0, 0
guard.velocity = -10.52
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.cornerpush.veloff = 0
air.type = Low
air.velocity = -1.5, -3.5
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
p1sprpriority = sprpriority
forcestand = 1
air.fall = 1
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 3100, Hit Elbow]
type = hitdef
trigger1 = animelem = 7 && anim = 3100
trigger1 = map(juggle) < (2 + hitcount)
ID = 3100
attr = S, HA
damage = 60, 15
dizzypoints = 0
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
guard.pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 40) * (map(sparkx.max) := 70), map(sparky) := -64
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.slidetime = 18
ground.hittime = 32
ground.velocity = 0, 0
guard.velocity = -10.52
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.cornerpush.veloff = 0
air.type = Low
air.velocity = -1.5, -3.5
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
p1sprpriority = sprpriority
forcestand = 1
air.fall = 1
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 3100, Low Hit]
type = hitdef
trigger1 = animelem = 6 && anim = 3101
trigger1 = map(juggle) < (2 + hitcount)
ID = 3100
attr = S, HA
damage = 60, 15
dizzypoints = 0
animtype = Back
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 16, 16
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -79
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 0, -6.0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = 0, -6.0
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
fall.animtype = Medium
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 3100, Shoryuu Hit]
type = hitdef
trigger1 = animelem = 7 && anim = 3101
trigger1 = map(juggle) < (2 + hitcount)
ID = 3100
attr = A, HA
damage = 40, 10
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 6, 6
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 10) * (map(sparkx.max) := 30), map(sparky) := -106
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4, -10.0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -4, -10.0
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State Idle]
type = statetypeset
trigger1 = anim = 3101
trigger1 = animelem = 8
movetype = I

[State 3100, End]
type = changestate
trigger1 = anim = 3100
trigger1 = !animtime
value = 0
ctrl = 1

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 3102


;---Land---
[Statedef 3102]
type = S
physics = S
movetype = I
anim = 3102
ctrl = 0
velset = 0, 0
sprpriority = 2
movehitpersist = 1
hitcountpersist = 1

[State 3102, Pos]
type = posset
trigger1 = 1
y = 0

[State 3102, Sound]
type = playsnd
trigger1 = !time
value = 0, 52

[State 3102, Dust]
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

[State 3102, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<SHIN SHORYUU KEN>=============================
[Statedef 4100]
type = S
physics = S
movetype = A
anim = 4100
ctrl = 0
velset = 0, 0
sprpriority = 2
poweradd = ifelse(prevstateno = 3100, 0, -3000)
facep2 = (prevstateno != 3100)

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 4100, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 4100, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 4100, Voice Type]
type = null
triggerall = !time
trigger1 = prevstateno = 3100
trigger1 = 1 || var(0) := 0
trigger2 = 1 || var(0) := (random < 500)

[State 4100, Sound]
type = playsnd
trigger1 = time = 3
trigger1 = prevstateno != 3100
value = ifelse(var(0) = 1, 4, 5), ifelse(var(0) = 1, 14, 15)
channel = 0

[State 4100, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
trigger1 = prevstateno != 3100
helpertype = normal
stateno = 7520
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-25 * const(size.xscale)), ceil(-57 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 4100, Super Pause]
type = superpause
trigger1 = time = 3
trigger1 = prevstateno != 3100
time = 45
movetime = 45
anim = ifelse(map(cfg_superfx), -1, 102)
pos = ceil(-25 * const(size.xscale)), ceil(-57 * const(size.yscale))
sound = s0, 8520
darken = !map(cfg_superfx)
p2defmul = 1

[State 4100, NHB]
type = nothitby
trigger1 = anim = 4100
trigger1 = animelemtime(5) < 4
time = 1
value = SCA
ignorehitpause = 1

[State 4100, Push]
type = playerpush
trigger1 = numtarget(4100)
value = 0
ignorehitpause = 1

[State 4100, Switch]
type = changeanim
trigger1 = movehit = 1
trigger1 = anim = 4100
trigger1 = animelemtime(4) > 0 && animelemtime(5) <= 0
value = 4101

[State 4100, Switch]
type = changeanim
trigger1 = !time
trigger1 = prevstateno = 3100
value = 4100
elem = 3

[State 4100, Accel]
type = veladd
trigger1 = vel x > 0
x = -0.6304

[State 4100, Accel]
type = velset
trigger1 = vel x < 0
x = 0

[State 4100, Accel]
type = veladd
trigger1 = anim = 4100 && animelemtime(5) >= 1
trigger2 = anim = 4101 && animelemtime(5) >= 1
y = 0.672

[State 4100, Vel]
type = velset
trigger1 = anim = 4100 && animelemtime(5) = 1
trigger2 = anim = 4101 && animelemtime(5) = 1
x = ifelse(anim = 4101, 4.10, 10.25)
y = -13.771

[State 4100, Sound]
type = playsnd
trigger1 = anim = 4100 && animelemtime(5) = 1
trigger2 = anim = 4101 && animelemtime(5) = 1
value = 0, 41

[State 4100, Dust]
type = helper
trigger1 = anim = 4100 && animelemtime(5) = 1
trigger2 = anim = 4101 && animelemtime(5) = 1
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 4100, Low Shin Hits]
type = hitdef
trigger1 = anim = 4100
trigger1 = animelem = 4
trigger1 = map(juggle) < (1 + hitcount)
trigger2 = anim = 4101
trigger2 = animelem = 4
ID = 4100
attr = S, HA
damage = ifelse(prevstateno = 3100, 120, 150), ifelse(prevstateno = 3100, 30, 38)
dizzypoints = 0
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 45, 45
guard.pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 20) * (map(sparkx.max) := 40), map(sparky) := ifelse((anim = 4100), -79, -90)
hitsound = s2, 9
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(anim = 4101, -0.75, 0.25), -6.0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(anim = 4101, -0.75, 0.25), -6.0
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 20
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -3, 3)
fall = 1
fall.recover = 0
kill = ifelse(anim = 4100, (numenemy > 1), (numtarget != numenemy))
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1
p2facing = 1

[State 4100, Regular Hits]
type = hitdef
trigger1 = anim = 4100
trigger1 = animelemtime(5) >= 0
trigger1 = !(animelemtime(5) % 3)
trigger1 = map(juggle) < (3 + hitcount)
attr = A, HA
damage = 40, 10
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 6, 6
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 10) * (map(sparkx.max) := 30), map(sparky) := -106
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -3, -9.7
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -3, -9.7
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 4100, High Shin Hit]
type = hitdef
trigger1 = anim = 4101
trigger1 = animelem = 5 || animelem = 6
ID = 4100
attr = A, HA
damage = 70, 18
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = ifelse((animelem = 5), 5, 45), ifelse((animelem = 5), 5, 45)
guard.pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 0) * (map(sparkx.max) := 20), map(sparky) := ifelse((animelem = 5), -120, -150)
hitsound = s2, ifelse((animelem = 6), 10, 9)
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -2, -12
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -2, -12
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 20
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -3, 3)
fall = 1
fall.recover = 0
fall.envshake.time = 12
fall.envshake.freq = 180
fall.envshake.ampl = ifelse((gametime % 2), -2, 2)
kill = (numtarget != numenemy) || (animelem = 6)
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1
p2facing = 1

[State 4100, Juggle Reset]
type = mapset
trigger1 = time > 0
trigger1 = movehit = 1
trigger1 = numtarget(4100)
map = "juggle"
value = 0
ignorehitpause = 1

[State 4100, P2 Stomach Hit]
type = targetstate
trigger1 = movehit = 1
trigger1 = numtarget(4100) = 1
trigger1 = anim = 4100
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
trigger1 = target(4100), stateno = [5000, 5020]
trigger1 = target(4100), hitshakeover = 0
ID = 4100
value = 4120
ignorehitpause = 1

[State 4100, P2 Jaw Breaker]
type = targetstate
trigger1 = movehit = 1
trigger1 = anim = 4101
trigger1 = animelemtime(4) >= 0 && animelemtime(5) <= 0
trigger1 = numtarget(4100)
trigger1 = target(4100), hitshakeover = 0
trigger1 = target(4100), stateno = [5020, 5050]
ID = 4100
value = 4121
ignorehitpause = 1

[State 4100, P2 Jaw Breaker Going Up]
type = targetstate
trigger1 = movehit = [1, 8]
trigger1 = anim = 4101
trigger1 = animelemtime(5) >= 0 && animelemtime(7) < 0
trigger1 = numtarget(4100)
trigger1 = target(4100), stateno = [5020, 5050]
ID = 4100
value = 4122
ignorehitpause = 1

[State 4100, Bind First Punch Default]
type = targetbind
trigger1 = movehit = 1
trigger1 = numtarget(4100) = 1
trigger1 = target(4100), stateno = [5000, 5020]
trigger1 = target(4100), hitshakeover = 0
trigger1 = anim = 4100
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
ID = 4100
pos = 36, -80 - target(4100), const(size.mid.pos.y)
ignorehitpause = 1
persistent = 0

[State 4100, Bind First Punch Stomach]
type = targetbind
trigger1 = movehit = 1
trigger1 = numtarget(4100) = 1
trigger1 = target(4100), incustomstate
trigger1 = target(4100), stateno = 4120
trigger1 = target(4100), hitshakeover = 0
trigger1 = anim = 4100
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
ID = 4100
pos = 36, -30
ignorehitpause = 1
persistent = 0

[State 4100, Bind Second Punch Default]
type = targetbind
trigger1 = movehit = 1
trigger1 = numtarget(4100) = 1
trigger1 = target(4100), stateno = [5000, 5020]
trigger1 = target(4100), hitshakeover = 0
trigger1 = anim = 4101
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
ID = 4100
pos = 26, -92 - max((target(4100), const(size.mid.pos.y)), (0.75 * (target(4100), const(size.head.pos.y))))
ignorehitpause = 1
persistent = 0

[State 4100, Bind Second Punch Jaw]
type = targetbind
trigger1 = movehit = 1
trigger1 = numtarget(4100) = 1
trigger1 = target(4100), incustomstate
trigger1 = target(4100), stateno = 4121
trigger1 = target(4100), hitshakeover = 0
trigger1 = anim = 4101
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
ID = 4100
pos = 26, -42
ignorehitpause = 1
persistent = 0

[State 4100, Bind Last Punch Jaw]
type = targetbind
trigger1 = movehit = [1, 8]
trigger1 = numtarget(4100) = 1
trigger1 = target(4100), incustomstate
trigger1 = target(4100), stateno = 4122
trigger1 = anim = 4101
trigger1 = animelemtime(5) >= 0 && animelemtime(6) < 1
ID = 4100
pos = 15, -50
ignorehitpause = 1

;[State 4100, Zoom]
;type = zoom
;trigger1 = movehit
;trigger1 = anim = 4100 || (anim = 4101 && animelemtime(5) <= 1)
;trigger1 = numenemy
;trigger1 = (teammode != simul) && (enemy, teammode != simul)
;scale = 1 + 0.125 * hitcount;1.25
;pos = pos x, pos y
;stagebound = 1
;camerabound = 0
;ignorehitpause = 1

[State 4100, Sound Type]
type = playsnd
trigger1 = anim = 4100
trigger1 = animelem = 5
value = 4, 5
channel = 0

[State 4100, Snd Shin]
type = playsnd
trigger1 = anim = 4100
trigger1 = movehit = 1
trigger1 = hitpausetime = 30
trigger1 = animelemtime(4) >= 0 && animelemtime(5) <= 0
value = 4, ifelse(var(0) = 1, 15, 14)
channel = 0
ignorehitpause = 1
persistent = 0

[State 4100, Snd Shoryuken]
type = playsnd
trigger1 = anim = 4101
trigger1 = animelem = 3
value = 4, ifelse(var(0) = 1, 16, 12)
value = 4, 12
channel = 0

[State 4100, Snd Shoryuken]
type = playsnd
trigger1 = anim = 4101
trigger1 = animelem = 5
trigger1 = var(0) = 1
value = 4, 17
channel = 0

[State 4100, Dust]
type = helper
triggerall = movehit = 1
triggerall = hitpausetime = 45
trigger1 = anim = 4100
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
trigger2 = anim = 4101
trigger2 = animelemtime(4) >= 0 && animelemtime(5) < 0
helpertype = normal
stateno = 4105
ID = 4105
name = "B&W Dust"
postype = p1
ceil(p2dist x /2.0)
ownpal = 1
ignorehitpause = 1
size.xscale = 2
size.yscale = 2

[State 4100, Type]
type = statetypeset
trigger1 = anim = 4100
trigger1 = animelem = 5
trigger2 = anim = 4101
trigger2 = animelem = 5
statetype = A
physics = N

[State Idle]
type = statetypeset
trigger1 = anim = 4100
trigger1 = animelem = 6
trigger2 = anim = 4101
trigger2 = animelem = 7
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = ifelse(anim = 3122, 3123, 3102)


;---Land---
[Statedef 3123]
type = S
physics = S
movetype = I
anim = 3123
ctrl = 0
velset = 0, 0
sprpriority = 2
movehitpersist = 1
hitcountpersist = 1

[State 3123, Pos]
type = posset
trigger1 = 1
y = 0

[State 3123, Sound]
type = playsnd
trigger1 = !time
value = 0, 52

[State 3123, Dust]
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

[State 3123, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;----- Target stomach hit -----
[Statedef 4120]
type = A
physics = N
movetype = H

[State 4120, Anim]
type = changeanim2
trigger1 = !hitshakeover
value = 4120

[State 4120, Accel]
type = veladd
trigger1 = hitshakeover
y = gethitvar(yaccel)

[State 4120, Vel]
type = hitvelset
trigger1 = hitshakeover
x = gethitvar(xvel) * facing
y = gethitvar(yvel)
persistent = 0

[State 4120, End]
type = selfstate
trigger1 = vel y > 0
trigger1 = pos y >= ifelse((anim = [5051,5059]) || (anim = [5061,5069]), 0, const(movement.air.gethit.groundlevel))
value = 5100

[State 4120, Offset]
type = offset
trigger1 = anim = 4120
trigger1 = animelemtime(2) < 0
y = const240p(-50)


;----- Target jaw hit -----
[Statedef 4121]
type = A
physics = N
movetype = H
velset = 0, 0

[State 4121, Anim]
type = changeanim2
trigger1 = !time
value = 4121

[State 4121, FFB Hard]
type = forcefeedback
trigger1 = !time
time = 15
waveform = sinesquare
ampl = 140

[State 4121, End]
type = selfstate
trigger1 = time >= 60
value = 5030

[State 4121, Offset]
type = offset
trigger1 = anim = 4121
y = const240p(-60)


;----- Target jaw hit going up -----
[Statedef 4122]
type = A
physics = N
movetype = H
velset = 0, 0

[State 4122, Anim]
type = changeanim2
trigger1 = !time
value = 4122

[State 4122, FFB Hard]
type = forcefeedback
trigger1 = !time
time = 15
waveform = sinesquare
ampl = 140

[State 4122, Vel]
type = velset
trigger1 = hitshakeover
x = gethitvar(xvel) * facing
y = gethitvar(yvel)
persistent = 0

[State 4122, End]
type = changeanim
trigger1 = screenpos y < 0
value = ifelse(selfanimexist(5051), 5051, 5030)

[State 4122, End]
type = selfstate
trigger1 = screenpos y < 0
trigger2 = vel y > 0
value = 5030

[State 4122, Offset]
type = offset
trigger1 = anim = 4122
y = const240p(-100)


;======================<MESSATSU GOU SHORYUU>=============================
[Statedef 3140]
type = S
physics = N
movetype = A
ctrl = 0
anim = 3140
velset = 0, 0
sprpriority = 2
poweradd = -1000 + 0 * (map(superlevel) := 1)
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3140, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3140, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 3140, Button AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = 2
ignorehitpause = 1

[State 3140, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3140, Sound]
type = playsnd
trigger1 = time = 3
value = ifelse(var(1) = 2, 14, 4), ifelse(var(1) = 2, 10, 4)
channel = 0

[State 3140, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(13 * const(size.xscale)), ceil(-56 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 9200, Cut-in]
type = Explod
trigger1 = time = 3
anim = 9200
ID = 9200
postype = back
pos = -66, 44
vel = 1.5, 0
sprpriority = -5
removetime = 44
supermovetime = 9999
pausemovetime = 9999
ownpal = 1

[State 3140, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(13 * const(size.xscale)), ceil(-56 * const(size.yscale))
sound = s0, 8500
darken = !map(cfg_superfx)
p2defmul = 1

[State 3140, NHB]
type = nothitby
trigger1 = anim = 3140
trigger1 = animelemtime(3) < 0
time = 1
value = SCA
ignorehitpause = 1

[State 3100, Accel]
type = veladd
trigger1 = vel x > 0
x = -0.6304

[State 3100, Accel]
type = velset
trigger1 = vel x < 0
x = 0

[State 3140, Accel]
type = veladd
trigger1 = anim = 3140
trigger1 = animelemtime(28) >= 1
y = 0.704

[State 3140, Vel]
type = velset
trigger1 = anim = 3140
trigger1 = animelem = 2 || animelem = 14 || animelem = 26
x = ifelse(map(strength_alt) = 2, 10.0, ifelse(map(strength_alt) = 1, 9.0, 8.0))

[State 3140, Vel]
type = velset
trigger1 = anim = 3140
trigger1 = animelemtime(28) = 1
y = -12.679

[State 3140, Type]
type = statetypeset
trigger1 = anim = 3140
trigger1 = animelem = 28
statetype = A
physics = N

[State 3140, Dust]
type = explod
trigger1 = anim = 3140
trigger1 = (animelem = 2 || animelem = 14 || animelem = 26)
anim = 7103
ID = 7103
sprpriority = 3
postype = p1
ownpal = 1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1

[State 3140, Sound]
type = playsnd
trigger1 = var(1) = 2
trigger1 = anim = 3140
trigger1 = animelem = 4 || animelem = 15
value = 13, ifelse((animelem = 4), 0, 8)
channel = 0

[State 3140, Sound]
type = playsnd
trigger1 = var(1) = 2
trigger1 = anim = 3140
trigger1 = animelem = 27
value = 14, 13
channel = 0

[State 3140, Sound]
type = playsnd
trigger1 = var(1) != 2
trigger1 = anim = 3140
trigger1 = animelem = 4 || animelem = 16 || animelem = 26
value = 3, ifelse((animelem = 4), 6, ifelse((animelem = 16), 7, 3))
channel = 0

[State 3140, Sound]
type = playsnd
trigger1 = anim = 3140
trigger1 = animelem = 4 || animelem = 16
value = 1, 5
channel = 1

[State 3140, Sound]
type = playsnd
trigger1 = anim = 3140
trigger1 = animelem = 28
value = 1, 6
channel = 1

[State 3140, Sound]
type = playsnd
trigger1 = anim = 3140
trigger1 = animelemtime(28) = 1
value = 0, 41

[State 3140, Dust]
type = helper
trigger1 = anim = 3140
trigger1 = animelemtime(28) = 1
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 3140, Hit Low]
type = hitdef
trigger1 = anim = 3140
trigger1 = animelem = 14
trigger1 = map(juggle) < (1 + hitcount)
attr = S, HA
damage = 30, 8
dizzypoints = 0
animtype = Medium
fall.animtype = Medium
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -50
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.slidetime = 18
ground.hittime = 1 + 24
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -4.0, -3.0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1
air.fall = 1
fall.recover = 0

[State 3140, Hit Low 2]
type = hitdef
trigger1 = anim = 3140
trigger1 = animelem = 3 || animelem = 15
trigger1 = map(juggle) < (2 + hitcount)
attr = S, HA
damage = 30, 8
dizzypoints = 0
animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -75
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.slidetime = 18
ground.hittime = 1 + 24
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -4.0, -3.0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1
air.fall = 1
fall.recover = 0

[State 3140, Hit High]
type = hitdef
trigger1 = anim = 3140
trigger1 = animelem = 4 || animelem = 16
trigger1 = map(juggle) < (3 + hitcount)
attr = S, HA
damage = 30, 8
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -100
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.slidetime = 18
ground.hittime = 1 + 24
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -4.0, -3.0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1
air.fall = 1
fall.recover = 0

[State 3140, Hit Low 3]
type = hitdef
trigger1 = anim = 3140
trigger1 = animelem = 26
trigger1 = map(juggle) < (1 + hitcount)
attr = S, HA
damage = 30, 8
dizzypoints = 0
animtype = Medium
fall.animtype = Medium
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -50
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.slidetime = 18
ground.hittime = 1 + 24
ground.velocity = 0, -5.0
air.velocity = 0, -5.0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 3140, Hit Low 4]
type = hitdef
trigger1 = anim = 3140
trigger1 = animelem = 27
trigger1 = map(juggle) < (2 + hitcount)
attr = S, HA
damage = 40, 10
dizzypoints = 0
animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -75
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.slidetime = 18
ground.hittime = 1 + 24
ground.velocity = 0, -5.0
air.velocity = 0, -5.0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 3140, Hit Final]
type = hitdef
trigger1 = anim = 3140
trigger1 = animelem = 28
trigger1 = map(juggle) < (3 + hitcount)
persistent = 0
attr = A, HA
damage = 30, 8
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -100
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -6, -9.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -6, -9.5
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State Idle]
type = statetypeset
trigger1 = animelem = 29
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 3102


;======================<METSU SHORYUU KEN>=============================
[Statedef 4150]
type = S
physics = N
movetype = A
anim = 4150
ctrl = 0
velset = 0, 0
poweradd = -2000 + 0 * (map(superlevel) := 2)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 4150, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 4150, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 4150, Width]
type = width
trigger1 = anim = 4150
trigger1 = animelemtime(7) >= 0 && animelemtime(9) < 0
player = 24, 0

[State 4150, Sound]
type = playsnd
trigger1 = time = 3
value = 14, 11
channel = 0

[State 4150, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7510
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(3 * const(size.xscale)), ceil(-66 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 4150, Super Pause]
type = superpause
trigger1 = time = 3
time = 43
movetime = 43
anim = ifelse(map(cfg_superfx), -1, 101)
pos = ceil(3 * const(size.xscale)), ceil(-66 * const(size.yscale))
sound = s0, 8510
darken = !map(cfg_superfx)
p2defmul = 1

[State 4150, NHB]
type = nothitby
trigger1 = anim = 4150 && animelemtime(8) < 2
time = 1
value = SCA

[State 4150, Accel]
type = veladd
trigger1 = vel x > 0
x = -0.6304

[State 4150, Accel]
type = velset
trigger1 = vel x < 0
x = 0

[State 4150, Vel]
type = velset
trigger1 = anim = 4150
trigger1 = animelem = 6
x = 10

[State 4150, Sound]
type = playsnd
trigger1 = anim = 4150
trigger1 = animelem = 6
value = 6, 12

[State 4150, Dust]
type = explod
trigger1 = anim = 4150
trigger1 = !(time % 2)
trigger1 = vel x > 2
trigger1 = !movecontact && !movereversed
anim = 7103
ID = 7103
sprpriority = 3
postype = p1
pos = 45, 0
vel = -2, 0
ownpal = 1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1

[State 4150, Hit Elbow]
type = hitdef
trigger1 = anim = 4150 && animelem = 8
trigger1 = map(juggle) < 2
attr = S, HA
damage = 120, 30
dizzypoints = 0
animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 24
guard.pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 40) * (map(sparkx.max) := 65), map(sparky) := -64
hitsound = s2, 9
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
p2facing = 1
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
guard.hittime = 1 + 18
ground.velocity = 0, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = 0, 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 0
forcestand = 1
yaccel = 0.4850
ID = 4150
p2facing = 1
p1sprpriority = sprpriority
forcestand = 1

[State 4150, P2 State]
type = targetstate
trigger1 = anim = 4150
trigger1 = movehit = 1
trigger1 = numtarget(4150)
trigger1 = target(4150), stateno = 5000 || target(4150), stateno = 5010 || target(4150), stateno = 5020
value = 4160
ID = 4150
ignorehitpause = 1

[State 4150, Horizontal Shake]
type = zoom
trigger1 = anim = 4150
trigger1 = movehit
trigger1 = hitpausetime
scale = 1
lag = 0
stagebound = 1
camerabound = 0
pos = 3 * cos(pi * hitpausetime), 0
ignorehitpause = 1

[State 4150, Switch]
type = changeanim
trigger1 = anim = 4150
trigger1 = movehit
trigger1 = animelemtime(9) >= 0 && animelemtime(10) < 0
value = 4151

[State 4150, Sound]
type = playsnd
trigger1 = anim = 4151 && animelemtime(13) = 1
value = 0, 41

[State 4150, Dust]
type = helper
trigger1 = anim = 4151 && animelemtime(13) = 1
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 4150, Type]
type = statetypeset
trigger1 = anim = 4151
trigger1 = animelem = 13
statetype = A
physics = N

[State 4150, Accel]
type = veladd
trigger1 = anim = 4151 && animelemtime(13) >= 1
y = 0.672

[State 4150, Vel]
type = velset
trigger1 = anim = 4151 && animelem = 4
x = 6

[State 4150, Vel]
type = velset
trigger1 = anim = 4151
trigger1 = animelemtime(13) = 1
x = 10.25
y = -14.50

[State 4150, Sound]
type = playsnd
trigger1 = anim = 4151
trigger1 = animelem = 12
value = 14, 12
channel = 0

[State 4150, Dust]
type = helper
trigger1 = anim = 4151
trigger1 = animelem = 12
helpertype = normal
stateno = 4105
ID = 4105
name = "B&W Dust"
postype = p1
pos = 0, 0
ownpal = 1
ignorehitpause = 1
persistent = 0
size.xscale = 2
size.yscale = 2

[State 4150, Shake]
type = offset
trigger1 = anim = 4151 && animelemtime(9) >= 1 && animelemtime(10) < 0
x = ifelse((animelemtime(13) % 2), 1, -1)

[State 4150, BGPalFX]
type = bgpalfx
trigger1 = anim = 4151 && animelem = 5
sinadd = -64, -64, -64, 120
time = 60

[State 4150, Sound]
type = playsnd
trigger1 = anim = 4151
trigger1 = animelem = 5
value = 6, 13

[State 4150, FX]
type = explod
trigger1 = anim = 4151
trigger1 = animelem = 5
anim = 4166
postype = p1
pos = 12, -25
sprpriority = sprpriority + 1
bindtime = -1
removeongethit = 1

[State 4150, Sound]
type = playsnd
trigger1 = anim = 4151 
trigger1 = animelem = 13
value = 6, 18

[State 4150, FX]
type = explod
trigger1 = anim = 4151
trigger1 = animelem = 12
ID = 4165
anim = 4165
postype = p1
pos = 0, 0
sprpriority = sprpriority + 1
bindtime = -1
removeongethit = 1
ignorehitpause = 1
persistent = 0

[State 4150, Hit Low]
type = hitdef
trigger1 = animelem = 12 && anim = 4151
attr = S, HA
damage = 120, 30
dizzypoints = 0
animtype = Back
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 45), map(sparky) := -75
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 0.5, -7.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = 0.5, -7.5
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -3, 3)
fall = 1
fall.recover = 0
fall.animtype = Medium
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 4150, Shoryuu Hit]
type = hitdef
trigger1 = anim = 4151
trigger1 = animelemtime(13) >= 0 && !(animelemtime(13) % 2)
attr = A, HA
damage = 10, 3
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 10) * (map(sparkx.max) := 40), map(sparky) := -106
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
p2facing = 1
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -3, -10.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -3, -10.5
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1

[State 4150, Juggle Reset]
type = mapset
trigger1 = time > 0
trigger1 = movehit = 1
trigger1 = hitcount >= 10
map = "juggle"
value = 0
ignorehitpause = 1

[State Idle]
type = statetypeset
trigger1 = anim = 4150
trigger1 = animelem = 9
movetype = I

[State 4150, End]
type = changestate
trigger1 = anim = 4150 && !animtime
value = 0
ctrl = 1

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 3102


;----- TARGET -----
[Statedef 4160]
type = S
physics = S
movetype = H
ctrl = 0
velset = 0, 0

[State 4160, NHB];shinkuu hadouken fix
type = nothitby
trigger1 = !hitshakeover
value = , AP

[State 4160, Pos]
type = posset
trigger1 = 1
y = 0

[State 4160, fall]
type = hitfallset
trigger1 = 1
value = 0

[State 4160, Anim]
type = changeanim
trigger1 = !hitshakeover
value = 5012

[State 4160, Anim]
type = changeanim2
trigger1 = hitshakeover
value = 4160
persistent = 0

[State 4160, Shake]
type = offset
trigger1 = !hitshakeover
x = ifelse((gametime % 2), 2, -2)
ignorehitpause = 1

[State 4160, No PalFX]
type = palfx
trigger1 = !time
time = 1
add = 0, 0, 0

[State 4160, End]
type = selfstate
trigger1 = time >= 90
value = 5011


;======================<REPPU JINRAI SHOU>=============================
[Statedef 3180]
type = S
physics = S
movetype = A
anim = 3180
ctrl = 0
velset = 0, 0
poweradd = -1000 + 0 * (map(superlevel) := 1)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3180, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3180, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3180, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 21
channel = 0

[State 3180, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(0 * const(size.xscale)), ceil(-80 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 9200, Cut-in]
type = Explod
trigger1 = time = 3
anim = 9200
ID = 9200
postype = back
pos = -66, 44
vel = 1.5, 0
sprpriority = -5
removetime = 44
supermovetime = 9999
pausemovetime = 9999
ownpal = 1

[State 3180, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(0 * const(size.xscale)), ceil(-80 * const(size.yscale))
sound = s0, 8500
darken = !map(cfg_superfx)
p2defmul = 1


[State 3180, NHB]
type = nothitby
trigger1 = animelemtime(11) < 1
time = 1
value = SCA

[State 3180, Vel]
type = velset
trigger1 = animelem = 10 || animelem = 17 || animelem = 29
x = 6

[State 3180, Vel]
type = velset
trigger1 = animelem = 34
x = 9

[State 3180, Dust]
type = explod
trigger1 = animelem = 10 || animelem = 17 || animelem = 29 || animelem = 34
anim = 7103
ID = 7103
sprpriority = 3
postype = p1
pos = 31, 0
vel = 1, 0
ownpal = 1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1

[State 3180, Sound]
type = playsnd
trigger1 = animelem = 11 || animelem = 14 || animelem = 23 || animelem = 26
value = 3, 0
channel = 0

[State 3180, Sound]
type = playsnd
trigger1 = animelem = 17 || animelem = 29
value = 3, 2
channel = 0

[State 3180, Sound]
type = playsnd
trigger1 = animelem = 34
value = 3, 3
channel = 0

[State 3180, Sound]
type = playsnd
trigger1 = animelem = 11 || animelem = 23
value = 1, 1
channel = 1

[State 3180, Sound]
type = playsnd
trigger1 = animelem = 14 || animelem = 26
value = 1, 2
channel = 1

[State 3180, Sound]
type = playsnd
trigger1 = animelem = 18 || animelem = 30 || animelem = 34
value = 1, 3
channel = 1

[State 3180, highhits]
type = hitdef
trigger1 = animelem = 11 || animelem = 14 || animelem = 23 || animelem = 26
attr = S, HA
damage = 20, 5
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 2, 2
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 25) * (map(sparkx.max) := 70), map(sparky) := -86
hitsound = s2, 2
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.slidetime = 18
ground.hittime = 1 + 24
ground.velocity = 0, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -5, -7
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
p1sprpriority = sprpriority
forcestand = 1
yaccel = 0.4850
air.fall = 1
fall.recover = 0

[State 3180, lowhits]
type = hitdef
trigger1 = animelem = 18 || animelem = 30
attr = S, HA
damage = 40, 10
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 2, 2
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 35) * (map(sparkx.max) := 65), map(sparky) := -60
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.slidetime = 18
ground.hittime = 1 + 24
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -5, -7
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
p1sprpriority = sprpriority
forcestand = 1
yaccel = 0.4850
air.fall = 1
fall.recover = 0

[State 3180, uppercut]
type = hitdef
trigger1 = animelem = 35
ID = 3180
attr = S, HA
damage = 40, 10
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 12, 12
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 55), map(sparky) := -77
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -3, -9
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -3, -9
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
p1sprpriority = sprpriority
forcestand = 1
yaccel = 0.4850
p1sprpriority = sprpriority
forcestand = 1
fall = 1
fall.recover = 0

[State Idle]
type = statetypeset
trigger1 = animelem = 36
movetype = I

[State 3180, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<SHINKUU TATSUMAKI SENPUU KYAKKU>=============================
[Statedef 3200]
type = S
physics = S
movetype = A
anim = 3200
ctrl = 0
velset = 0, 0
poweradd = -1000 + 0 * (map(superlevel) := 1)
facep2 = 1
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3200, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3200, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 3200, Button AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = 2
ignorehitpause = 1

[State 3200, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3200, Sound]
type = playsnd
trigger1 = time = 3
trigger1 = var(1) != 3
value = ifelse(var(1) = 2, 14, 4), 7
channel = 0

[State 3200, Sound]
type = playsnd
trigger1 = time = 3
trigger1 = var(1) = 3
value = 4, 99
channel = 0

[State 3200, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-28 * const(size.xscale)), ceil(-16 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 9200, Cut-in]
type = Explod
trigger1 = time = 3
anim = 9200
ID = 9200
postype = back
pos = -66, 44
vel = 1.5, 0
sprpriority = -5
removetime = 44
supermovetime = 9999
pausemovetime = 9999
ownpal = 1

[State 3200, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(-28 * const(size.xscale)), ceil(-16 * const(size.yscale))
sound = s0, 8500
darken = !map(cfg_superfx)
p2defmul = 1

[State 3200, NHB]
type = nothitby
trigger1 = anim = 3200
trigger1 = animelemtime(9) < 0
time = 1
value = SCA

[State 3200, Width]
type = width
trigger1 = anim = [3201, 3202]
trigger1 = movehit
edge = 48, 32

[State 3200, Sound]
type = playsnd
trigger1 = anim = 3200 && animelem = 5
value = 0, 41

[State 3200, Dust]
type = helper
trigger1 = anim = 3200 && animelem = 5
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 3200, Vel]
type = velmul
trigger1 = vel x
x = 0.85

[State 3200, Vel]
type = velset
trigger1 = var(1) = 1
trigger1 = anim = 3200 && animelem = 5
x = ifelse(map(strength_alt) = 2, 6, ifelse(map(strength_alt) = 0, -6,0))

[State 3200, Vel]
type = velset
trigger1 = anim = 3200 && animelem = 5
y = -5.05

[State 3200, Anim]
type = changeanim
trigger1 = anim = 3200 && !animtime
value = ifelse(var(1) = 2, 3202, 3201)

[State 3200, Sound]
type = playsnd
trigger1 = anim = [3201, 3202]
value = ifelse(var(1) = 2, 14, 4), 2
channel = 0
persistent = 0

[State 3200, Sound Combo]
type = playsnd
trigger1 = var(1) != 2
trigger1 = anim = [3201, 3202]
trigger1 = prevstateno = [3000, 4999]
value = 4, 20
channel = 0
persistent = 0

[State 3200, Vel]
type = velset
trigger1 = var(1) != 2
trigger1 = anim = [3201, 3202]
y = 0.15

[State 3200, Vel]
type = velset
trigger1 = var(1) = 2
trigger1 = anim = [3201, 3202]
y = ifelse(map(strength_alt) = 2, -0.6, ifelse(map(strength_alt) = 1, -0.4, -0.2))

[State 3200, Push]
type = playerpush
trigger1 = anim = 3201 || anim = 3202 || anim = 3203
value = 0
ignorehitpause = 1

[State 3200, Sound]
type = playsnd
trigger1 = anim = 3201 || anim = 3202
trigger1 = animelem = 1 || animelem = 7 || animelem = 13 || animelem = 19 || animelem = 25 || animelem = 31 || animelem = 37
value = 1, ifelse((anim = 3202), 1, 6)
channel = 1

[State 3200, Anim]
type = changeanim
trigger1 = (anim = [3201, 3202]) && !animtime
value = 3203
persistent = 0

[State 3200, Type]
type = statetypeset
trigger1 = anim = 3200 && animelemtime(5) >= 0
trigger2 = anim = 3203 && animelemtime(1) >= 1
statetype = A
physics = N

[State 3200, Type]
type = veladd
trigger1 = anim = 3200 && animelemtime(5) >= 0
trigger2 = anim = 3203 && animelemtime(1) >= 1
y = 0.5

[State 3200, Type]
type = statetypeset
trigger1 = anim = 3200 && animtime = -1
trigger2 = anim = [3201, 3202]
statetype = A
physics = N

[State 3200, Hit]
type = hitdef
trigger1 = anim = 3201
trigger1 = animelem = 2 || animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26 || animelem = 32
trigger1 = map(juggle) < 10
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(p2dist x > 64, 22, 16), 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = 10.52
air.type = Low
air.velocity = ifelse(p2dist x > 32, 6, 5), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -2.2, -4.0) + vel y
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
air.fall = 1
fall.recover = 0
p2facing = 1
p1sprpriority = sprpriority
p2sprpriority = sprpriority + 1
forcestand = 1
yaccel = 0.4850
forcestand = 1
ID = 3200

[State 3200, Hit]
type = hitdef
trigger1 = anim = 3201
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29 || animelem = 35
trigger1 = map(juggle) < 10
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(p2dist x < -64, -22, -16), 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
air.type = Low
air.velocity = ifelse(p2dist x < -32, -6, -5), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), -2.2, -4.0) + vel y
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
air.fall = 1
fall.recover = 0
p1sprpriority = sprpriority
p2sprpriority = sprpriority - 1
forcestand = 1
yaccel = 0.4850
p2facing = -1
forcestand = 1
ID = 3200

[State 3200, Hit Final]
type = hitdef
trigger1 = anim = 3201
trigger1 = animelem = 38
trigger1 = map(juggle) < 10
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Diagup
air.animtype = Diagup
fall.animtype = Diagup
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 5, 0
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4, -8
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -4, -8
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
p1sprpriority = sprpriority
yaccel = 0.4850
p2facing = 1
forcestand = 1
ID = 3200

[State 3200, Hit Evil]
type = hitdef
trigger1 = anim = 3202
trigger1 = animelem = 2 || animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26 || animelem = 32
trigger1 = map(juggle) < (2 + hitcount)
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 3, 0
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(p2dist x > 32, 16, 12), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), 0, -4.0) + vel y
air.type = Low
air.velocity = ifelse(p2dist x > 32, 16, 12), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), 0, -4.0) + vel y
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
p1sprpriority = sprpriority
p2sprpriority = sprpriority + 1
yaccel = 0.4850
p2facing = 1
forcestand = 1
ID = 3200

[State 3200, Hit Evil Behind]
type = hitdef
trigger1 = anim = 3202
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29 || animelem = 35
trigger1 = map(juggle) < (2 + hitcount)
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 3, 0
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -60) * (map(sparkx.max) := -30), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(p2dist x < -32, -16, -12), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), 0, -4.0) + vel y
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(p2dist x < -32, -16, -12), ifelse(p2dist y < (-60 - p2, const(size.mid.pos.y)), 0, -4.0) + vel y
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
p1sprpriority = sprpriority
p2sprpriority = sprpriority - 1
yaccel = 0.4850
p2facing = -1
forcestand = 1
ID = 3200

[State 3200, Hit Evil Final]
type = hitdef
trigger1 = anim = 3202
trigger1 = animelem = 38
trigger1 = map(juggle) < (2 + hitcount)
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Diagup
air.animtype = Diagup
fall.animtype = Diagup
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 3, 0
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 64), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -6, -6
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -6, -6
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 36, 36
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
p1sprpriority = sprpriority
yaccel = 0.4850
p2facing = 1
forcestand = 1
ID = 3200

[State 3200, Dust]
type = explod
trigger1 = anim = [3201, 3202]
trigger1 = !numexplod(3210)
anim = 3210
ID = 3210
sprpriority = -3
postype = p1
pos = 0, -ceil(pos y)
removetime = -1
removeongethit = 1
scale = 0.75, 0.75
ownpal = 1

[State 3200, Dust]
type = modifyexplod
trigger1 = numexplod(3210)
ID = 3210
postype = p1
pos = 0, -ceil(pos y)

[State 3200, Dust]
type = removeexplod
trigger1 = (anim != [3201, 3202]) && numexplod(3210)
ID = 3210

[State 3200, Dust]
type = explod
trigger1 = anim = [3201, 3202]
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29 || animelem = 35 || animelem = 41
anim = 3211
sprpriority = 2
postype = p1
pos = -10, -ceil(pos y)
vel = -3, 0
ownpal = 1

[State 3200, Dust]
type = explod
trigger1 = anim = [3201, 3202]
trigger1 = animelem = 2 || animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26 || animelem = 32 || animelem = 38
anim = 3211
sprpriority = 2
postype = p1
facing = -1
pos = 10, -ceil(pos y)
vel = 3, 0
ownpal = 1

[State 3200, Cloud]
type = helper
trigger1 = !time
trigger1 = var(1) = 3
helpertype = normal
stateno = 3215
ID = 3215
name = "Cloud"
postype = back
pos = ceil(pos x) + 160, -260
supermovetime = 9999
persistent = 0

[State 3200, Vacuum Effect P2]
redirectID = enemynear(0), ID
type = posadd
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 1
trigger1 = enemynear(0), alive
trigger1 = enemynear(0), standby = 0
trigger1 = enemynear(0), hitshakeover
trigger1 = enemynear(0), pos y >= -60
trigger1 = abs(enemynear(0), pos x - pos x) <= 240
x = facing * ifelse(enemynear(0), facing = facing, -1, 1) * ifelse(enemynear(0), pos x < pos x, -1, 1) * ifelse(var(1) = 1, 0.75, 1.5)

[State 3200, Vacuum Dust P2]
redirectID = enemynear(0), ID
type = explod
trigger1 = !(gametime % ifelse(var(1) = 2, 6, 12))
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 1
trigger1 = enemynear(0), alive
trigger1 = enemynear(0), standby = 0
trigger1 = enemynear(0), hitshakeover
trigger1 = enemynear(0), pos y = 0
trigger1 = enemynear(0), statetype != A
trigger1 = enemynear(0), gethitvar(chainID) != 3200
trigger1 = abs(enemynear(0), pos x - pos x) <= 240
anim = F 120
postype = p1
pos = 0, 0
ownpal = 1
sprpriority = 5

[State 3200, Vacuum Effect P3]
redirectID = partner(0), ID
type = posadd
trigger1 = anim = [3201, 3202]
trigger1 = numpartner >= 1
trigger1 = partner(0), alive
trigger1 = partner(0), standby = 0
trigger1 = partner(0), hitshakeover
trigger1 = partner(0), pos y >= -60
trigger1 = abs(partner(0), pos x - pos x) <= 240
x = facing * ifelse(partner(0), facing = facing, -1, 1) * ifelse(partner(0), pos x < pos x, -1, 1) * ifelse(var(1) = 1, 0.75, 1.5)

[State 3200, Vacuum Dust P3]
redirectID = partner(0), ID
type = explod
trigger1 = !(gametime % ifelse(var(1) = 2, 6, 12))
trigger1 = anim = [3201, 3202]
trigger1 = numpartner >= 1
trigger1 = partner(0), alive
trigger1 = partner(0), standby = 0
trigger1 = partner(0), hitshakeover
trigger1 = partner(0), pos y = 0
trigger1 = partner(0), statetype != A
trigger1 = abs(partner(0), pos x - pos x) <= 240
anim = F 120
postype = p1
pos = 0, 0
sprpriority = 5
ownpal = 1

[State 3200, Vacuum Effect P4]
redirectID = enemynear(1), ID
type = posadd
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 2
trigger1 = enemynear(1), alive
trigger1 = enemynear(1), standby = 0
trigger1 = enemynear(1), hitshakeover
trigger1 = enemynear(1), pos y >= -60
trigger1 = abs(enemynear(1), pos x - pos x) <= 240
x = facing * ifelse(enemynear(1), facing = facing, -1, 1) * ifelse(enemynear(1), pos x < pos x, -1, 1) * ifelse(var(1) = 1, 0.75, 1.5)

[State 3200, Vacuum Dust P4]
redirectID = enemynear(1), ID
type = explod
trigger1 = !(gametime % ifelse(var(1) = 2, 6, 12))
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 2
trigger1 = enemynear(1), alive
trigger1 = enemynear(1), standby = 0
trigger1 = enemynear(1), hitshakeover
trigger1 = enemynear(1), pos y = 0
trigger1 = enemynear(1), statetype != A
trigger1 = enemynear(1), gethitvar(chainID) != 3200
trigger1 = abs(enemynear(1), pos x - pos x) <= 240
anim = F 120
postype = p1
pos = 0, 0
sprpriority = 5
ownpal = 1

[State 3200, Vacuum Effect P5]
redirectID = partner(1), ID
type = posadd
trigger1 = anim = [3201, 3202]
trigger1 = numpartner >= 2
trigger1 = partner(1), alive
trigger1 = partner(1), standby = 0
trigger1 = partner(1), hitshakeover
trigger1 = partner(1), pos y >= -60
trigger1 = abs(partner(1), pos x - pos x) <= 240
x = facing * ifelse(partner(1), facing = facing, -1, 1) * ifelse(partner(1), pos x < pos x, -1, 1) * ifelse(var(1) = 1, 0.75, 1.5)

[State 3200, Vacuum Dust P5]
redirectID = partner(1), ID
type = explod
trigger1 = !(gametime % ifelse(var(1) = 2, 6, 12))
trigger1 = anim = [3201, 3202]
trigger1 = numpartner >= 2
trigger1 = partner(1), alive
trigger1 = partner(1), standby = 0
trigger1 = partner(1), hitshakeover
trigger1 = partner(1), pos y = 0
trigger1 = partner(1), statetype != A
trigger1 = abs(partner(1), pos x - pos x) <= 240
anim = F 120
postype = p1
pos = 0, 0
sprpriority = 5
ownpal = 1

[State 3200, Vacuum Effect P6]
redirectID = enemynear(2), ID
type = posadd
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 3
trigger1 = enemynear(2), alive
trigger1 = enemynear(2), standby = 0
trigger1 = enemynear(2), hitshakeover
trigger1 = enemynear(2), pos y >= -60
trigger1 = abs(enemynear(2), pos x - pos x) <= 240
x = facing * ifelse(enemynear(2), facing = facing, -1, 1) * ifelse(enemynear(6), pos x < pos x, -1, 1) * ifelse(var(1) = 1, 0.75, 1.5)

[State 3200, Vacuum Dust P6]
redirectID = enemynear(2), ID
type = explod
trigger1 = !(gametime % ifelse(var(1) = 2, 6, 12))
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 3
trigger1 = enemynear(2), alive
trigger1 = enemynear(2), standby = 0
trigger1 = enemynear(2), hitshakeover
trigger1 = enemynear(2), pos y = 0
trigger1 = enemynear(2), statetype != A
trigger1 = enemynear(2), gethitvar(chainID) != 3200
trigger1 = abs(enemynear(2), pos x - pos x) <= 240
anim = F 120
postype = p1
pos = 0, 0
sprpriority = 5
ownpal = 1

[State 3200, Vacuum Effect P7]
redirectID = partner(2), ID
type = posadd
trigger1 = anim = [3201, 3202]
trigger1 = numpartner >= 3
trigger1 = partner(2), alive
trigger1 = partner(2), standby = 0
trigger1 = partner(2), hitshakeover
trigger1 = partner(2), pos y >= -60
trigger1 = abs(partner(2), pos x - pos x) <= 240
x = facing * ifelse(partner(2), facing = facing, -1, 1) * ifelse(partner(2), pos x < pos x, -1, 1) * ifelse(var(1) = 1, 0.75, 1.5)

[State 3200, Vacuum Dust P7]
redirectID = partner(2), ID
type = explod
trigger1 = !(gametime % ifelse(var(1) = 2, 6, 12))
trigger1 = anim = [3201, 3202]
trigger1 = numpartner >= 3
trigger1 = partner(2), alive
trigger1 = partner(2), standby = 0
trigger1 = partner(2), hitshakeover
trigger1 = partner(2), pos y = 0
trigger1 = partner(2), statetype != A
trigger1 = abs(partner(2), pos x - pos x) <= 240
anim = F 120
postype = p1
pos = 0, 0
sprpriority = 5
ownpal = 1

[State 3200, Vacuum Effect P8]
redirectID = enemynear(3), ID
type = posadd
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 4
trigger1 = enemynear(3), alive
trigger1 = enemynear(3), standby = 0
trigger1 = enemynear(3), hitshakeover
trigger1 = enemynear(3), pos y >= -60
trigger1 = abs(enemynear(3), pos x - pos x) <= 240
x = facing * ifelse(enemynear(3), facing = facing, -1, 1) * ifelse(enemynear(3), pos x < pos x, -1, 1) * ifelse(var(1) = 1, 0.75, 1.5)

[State 3200, Vacuum Dust P8]
redirectID = enemynear(3), ID
type = explod
trigger1 = !(gametime % ifelse(var(1) = 2, 6, 12))
trigger1 = anim = [3201, 3202]
trigger1 = numenemy >= 4
trigger1 = enemynear(3), alive
trigger1 = enemynear(3), standby = 0
trigger1 = enemynear(3), hitshakeover
trigger1 = enemynear(3), pos y = 0
trigger1 = enemynear(3), statetype != A
trigger1 = enemynear(3), gethitvar(chainID) != 3200
trigger1 = abs(enemynear(3), pos x - pos x) <= 240
anim = F 120
postype = p1
pos = 0, 0
sprpriority = 5
ownpal = 1

[State Idle]
type = statetypeset
trigger1 = anim = 3203
trigger2 = anim = 3201 || anim = 3202
trigger2 = animelem = 39
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 3209


;---Land---
[Statedef 3209]
type = S
physics = S
movetype = I
anim = 48
ctrl = 0
velset = 0, 0
sprpriority = 2
movehitpersist = 1
hitcountpersist = 1

[State 3209, Pos]
type = posset
trigger1 = 1
y = 0

[State 3209, Sound]
type = playsnd
trigger1 = !time
value = 0, 52

[State 3209, Dust]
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

[State 3209, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<KAZE NO KEN>=============================
[Statedef 3300]
type = S
physics = S
movetype = A
anim = 3300
ctrl = 0
velset = 0, 0
poweradd = -2000 + 0 * (map(superlevel) := 2)
sprpriority = 2
facep2 = 1

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 3300, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3300, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

;[State 3300, NHB]
;type = nothitby
;trigger1 = animelemtime(3) < 0
;time = 1
;value = SCA

[State 3300, Sound]
type = playsnd
trigger1 = animelem = 2
value = 1, 1
channel = 1

[State 3300, No proximity block]
type = attackdist
trigger1 = 1
value = 0

[State 3300, Miss]
type = hitdef
trigger1 = animelemtime(4) < 0
ID = 3300
attr = S, HT
hitflag =

[State 3300, Reversal]
type = reversaldef
trigger1 = !map(hypercancelflag)
trigger1 = !movecontact
trigger1 = animelemtime(4) < 0
trigger1 = p2dist y >= -16
ID = 3300
attr = S, HT
reversal.attr = SCA, NA, SA, HA
pausetime = 0, 0
sparkno = -1 + 0 * (map(sparkno) := 0)
sparkxy = 0, 0
hitsound = -1
p1stateno = 3310
p2stateno = 3320
fall = 0
numhits = 0

[State 3300, Reversal Miss]
type = reversaldef
trigger1 = numenemy = 1
trigger1 = reversaldefattr = SCA, AA, AP, AT
trigger1 = p2dist x < -const(size.ground.back)
attr =
reversal.attr =

[State 3300, Hit]
type = hitdef
trigger1 = map(hypercancelflag)
trigger1 = animelemtime(3) = [0, 3]
;trigger1 = !map(unthrowable) && !map(grabbehind)
ID = 3300
attr = S, HT
hitflag = MAF+
priority = 1, Miss
pausetime = 0, 0
sparkno = -1 + 0 * (map(sparkno) := 0)
sparkxy = 0, 0
hitsound = -1
p1stateno = 3310
p2stateno = 3320
fall = 0
numhits = 0

[State 3300, Idle]
type = statetypeset
trigger1 = animelem = 4
movetype = I

[State 3300, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;-----SUCCESS-----
[Statedef 3310]
type = S
physics = S
movetype = A
anim = 3310
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3300, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = !time
helpertype = normal
stateno = 7510
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-27 * const(size.xscale)), ceil(-50 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3300, Super Pause];no advantage
type = superpause
trigger1 = !time
time = 40
movetime = 40
anim = ifelse(map(cfg_superfx), -1, 101)
pos = ceil(-27 * const(size.xscale)), ceil(-50 * const(size.yscale))
sound = s0, 8510
darken = !map(cfg_superfx)
p2defmul = 1

[State 3310, Width]
type = width
trigger1 = animelemtime(6) >= -1
trigger1 = animelemtime(27) < 0
edge = 80, 0

[State 3310, Sound]
type = playsnd
trigger1 = animelem = 1
value = 5, 20
channel = 0

[State 3310, Sound]
type = playsnd
trigger1 = animelem = 4
value = 3, 8
channel = 0

[State 3310, Palfx]
redirectID = target(3300), ID
type = palfx
trigger1 = numtarget(3300)
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(6) < 0
time = 1
mul = 0, 0, 0

[State 3310, Palfx]
type = palfx
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(6) < 0
time = 1
mul = 0, 0, 0

[State 3310, BG Color]
type = envcolor
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(6) < 0
time = 1
value = 255, 255, 255
under = 1

[State 3310, Assert]
type = assertspecial
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(6) < 0
flag = nobardisplay
flag2 = noBG
flag3 = noFG

[State 3310, Shadow]
type = assertspecial
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(6) < 0
flag = globalnoshadow
flag2 = nomusic

[State 3310, Afterimage Off]
type = afterimagetime
trigger1 = animelemtime(6) < 0
time = 0

[State 3310, NHB]
type = nothitby
trigger1 = animelemtime(6) < 0
time = 1
value = SCA

[State 3310, Push]
type = playerpush
trigger1 = animelemtime(6) < 0
value = 0

[State 3310, Sound]
type = playsnd
trigger1 = animelem = 3
value = 6, 19

[State 3310, Leaves]
type = explod
trigger1 = !(time % 2)
trigger1 = animelemtime(2) = [0, 31]
anim = 6010
sprpriority = ifelse(random < 666, 2, -2)
postype = p1
pos = -80 + (animelemtime(2) * 8), -20
vel = -4 - (random / 250.0), 2 + (random / 250.0)
scale = 0.40 + (random / 5000.0), 0.40 + (random / 5000.0)
vfacing = ifelse(random < 500, -1, 1)
accel = 1.0, -0.50
sprpriority = ifelse(random < 500, 5, -5)
ownpal = 1

[State 3310, Hitsound]
type = playsnd
trigger1 = animelem = 6
value = 2, 8
channel = 2

[State 3310, Spark]
type = helper
trigger1 = map(cfg_sparks)
trigger1 = animelem = 6
helpertype = normal
stateno = 8014
ID = 8000
name = "Spark"
postype = p1
pos = 46, -77
facing = 1
ownpal = 1
size.xscale = 1
size.yscale = 1
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

[State 3310, Spark]
type = explod
trigger1 = !map(cfg_sparks)
trigger1 = animelem = 6
anim = F 3
ID = 8000
postype = p1
pos = 46, -77
supermovetime = -1
pausemovetime = -1
ontop = 1
ownpal = 1

[State 3310, Dust]
type = explod
trigger1 = animelem = 6
anim = 7106
ID = 7106
sprpriority = 3
postype = p1
facing = -1
pos = 60, 0
ownpal = 1
scale = 1.5, 0.5
pausemovetime = -1
supermovetime = -1

[State 3310, FX]
type = helper
trigger1 = animelem = 6
helpertype = normal
stateno = 3315
ID = 3315
name = "Kaze no Ken"
postype = p1
pos = 75, -75
ownpal = 1
pausemovetime = 255
supermovetime = 255

[State 3310, Horizontal Shake]
type = zoom
trigger1 = animelemtime(6) = [1, 18]
scale = 1
lag = 0
stagebound = 1
camerabound = 0
pos = 3 * cos(pi * animelemtime(6)), 0

[State 3310, Throw]
type = targetfacing
trigger1 = animelem = 6
ID = 3300
value = -1

[State 3310, Bind]
type = targetbind
trigger1 = !time;animelem = 2
trigger1 = numtarget(3300)
trigger1 = target(3300), pos y >= 0
trigger1 = (((target(3300), pos x) - pos x) * facing) < 60
ID = 3300
pos = 60, 0

[State 3310, Bind]
type = targetbind
trigger1 = animelem = 6
ID = 3300
pos = 46, 0

[State 3310, Throw]
type = targetstate
trigger1 = animelem = 6
ID = 3300
value = 3321

[State 3310, Fall Sooner]
type = targetstate
trigger1 = map(hypercancelflag)
trigger1 = time = 120
ID = 3300
value = 3322

[State 3310, Hitdamage]
type = hitadd
trigger1 = animelem = 6
value = 1

[State 3310, Damage]
type = targetlifeadd
trigger1 = animelem = 6
value = -ceil(200 * map(damagescaling))
dizzy = 0
kill = 1

[State 3310, Givepower]
type = targetpoweradd
trigger1 = animelem = 6
value = 100

[State Idle]
type = statetypeset
trigger1 = animelem = 7
movetype = I

[State 3310, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;----- TARGET -----
[Statedef 3320]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 3320, NHB]
type = nothitby
trigger1 = 1
time = 1
value = SCA

[State 3320, Push]
type = playerpush
trigger1 = 1
value = 0

[State 3320, Anim]
type = assertspecial
trigger1 = 1
flag = animfreeze

[State 3320, Pos]
type = posfreeze
trigger1 = 1
value = 1

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 0

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 1

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 2

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 3

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 4

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 5

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 6

[State 3320, Sound]
type = stopsnd
trigger1 = !time
channel = 7

[State 3320, End]
type = selfstate
trigger1 = time >= 60
value = 5000


;----- Hit Pause -----
[Statedef 3321]
type = S
movetype = H
physics = S
velset = 0, 0

[State 3321, Stop]
type = posset
trigger1 = 1
y = 0

[State 3321, Anim]
type = changeanim
trigger1 = 1
value = ifelse(const(size.mid.pos.y) <= -80, 5012, 5002)

[State 3321, Hitfall]
type = hitfallset
trigger1 = 1
value = 0

[State 4150, Shake]
type = offset
trigger1 = time = [0, 24]
x = ifelse((time % 2), -2, 2)

[State 4150, Shake]
type = offset
trigger1 = time = [25, 48]
x = ifelse((time % 2), -1, 1)

[State 3321, End]
type = changestate
trigger1 = time >= 60
value = 3322


;----- Falling -----
[Statedef 3322]
type = S
physics = S
movetype = H
ctrl = 0
velset = 0, 0

[State 3322, Anim]
type = changeanim2
trigger1 = !time
value = 3322

[State 3322, Stop]
type = posset
trigger1 = 1
y = 0

[State 3322, Dust]
type = explod
trigger1 = animelem = 7
anim = F 60
postype = p1
pos = 0, 0
ownpal = 1
sprpriority = -10

[State 3322, Sound]
type = playsnd
trigger1 = animelem = 7
value = F7, 0

[State 3322, Type]
type = statetypeset
trigger1 = animelem = 4
statetype = A
physics = C

[State 3322, Type]
type = statetypeset
trigger1 = animelem = 7
statetype = L
physics = C

[State 3322, Hitfall]
type = hitfallset
trigger1 = statetype = A
trigger2 = statetype = L
value = 1

[State 3322, Die faster]
type = selfstate
trigger1 = !animtime
trigger1 = !alive
value = 5150

[State 3322, End]
type = selfstate
trigger1 = time >= 70
value = ifelse(alive, 5120, 5150)


;======================<SHUN GOKU SATSU>=============================
[Statedef 4000]
type = S
physics = N
movetype = A
anim = 4000
ctrl = 0
velset = 0, 0
poweradd = -3000 + 0 * (map(superlevel) := 3)
facep2 = 1
sprpriority = 2

[State Damage Scaling - Add]
type = mapadd
trigger1 = !time
trigger1 = map(combocheck)
trigger1 = 1 || map(combocheck) := 0
map = "combototal"
value = ifelse((prevstateno = [3000, 4999]), 3, ifelse((prevstateno = [1000, 2999]) && !map(customcombo), 2, 1))

[State Cancel Flags]
type = null
trigger1 = time <= 0
trigger1 = 1 || map(supercancelflag) := (prevstateno = [1000, 2999] && map(supercancel) && !map(customcombo))
trigger1 = 1 || map(hypercancelflag) := (prevstateno = [3000, 4999] && map(hypercancel))
ignorehitpause = 1
persistent = 0

[State Super Cancel Flash]
type = palfx
trigger1 = time % 2
trigger1 = time = [1, 11]
trigger1 = map(supercancelflag) || map(hypercancelflag)
trigger1 = 1 || map(juggle) := 0
time = 1
add = 255, 255, 255
ignorehitpause = 1

[State 4000, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 4000, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 4000, Sound]
type = playsnd
trigger1 = time = 3
value = 15, 19
channel = 0

[State 4000, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7520
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(7 * const(size.xscale)), ceil(-105 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 4000, Super Pause]
type = superpause
trigger1 = time = 3
time = 45
movetime = 45
anim = ifelse(map(cfg_superfx), -1, 102)
pos = ceil(7 * const(size.xscale)), ceil(-105 * const(size.yscale))
sound = s0, 8520
darken = !map(cfg_superfx)
p2defmul = 1

[State 4000, NHB]
type = nothitby
trigger1 = animelemtime(2) < 8
time = 1
value = SCA

[State 4000, Vel]
type = velset
trigger1 = animelem = 2
x = 5

[State 4000, Sound]
type = playsnd
trigger1 = animelem = 2
value = 6, 4

[State 4000, No proximity block]
type = attackdist
trigger1 = 1
value = 0

[State 4000, Miss]
type = hitdef
trigger1 = animelemtime(2) >= 0 && animelemtime(3) < 0
attr = S, HT
hitflag =

[State 4000, Hit]
type = hitdef
trigger1 = animelemtime(2) >= 0 && animelemtime(3) < 0
trigger1 = !map(unthrowable) && !map(grabbehind)
trigger1 = map(p2bodydistx) <= 12
attr = S, HT
hitflag = M
priority = 7, Miss
numhits = 0
sparkno = -1 + 0 * (map(sparkno) := 0)
p1facing = 1
p2facing = 1
p1stateno = 4010
p2stateno = 4020
fall = 1
fall.recover = 0
hitsound = s2, 800
hitsound.channel = 2

[State 4000, Vel]
type = velset
trigger1 = animelem = 3
x = 0

[State 4000, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;----- PLAYER -----
[Statedef 4010]
type = S
physics = N
movetype = A
anim = 4010
ctrl = 0
velset = 0, 0
sprpriority = 2

[State Throw]
type = targetstate
trigger1 = !time
value = 4020

[State 4010, Sound]
type = playsnd
trigger1 = !time
value = 6, ifelse(var(1) = 3, 17, 11)

[State 4010, Pause]
type = pause
trigger1 = animelemtime(2) >= 0 && animelemtime(17) < -1
time = 2
movetime = 2

[State 4010, Push]
type = playerpush
trigger1 = animelemtime(17) >= 0
value = 0

[State 4010, NHB]
type = nothitby
trigger1 = animelemtime(17) < 0
value = SCA
time = 1

[State 4010, imageoff]
type = afterimagetime
trigger1 = animelemtime(5) > 0
time = 0

[State 4010, fadeout]
type = allpalfx
trigger1 = animelemtime(2) = -16
time = 16
sinadd = -255, -255, -255, 64

[State 4010, BG Color]
type = envcolor
trigger1 = animelemtime(2) >= 0 && animelemtime(17) < 0
time = 2
value = 0, 0, 0

[State 4010, Assert]
type = assertspecial
trigger1 = animelemtime(2) >= 0 && animelemtime(17) < 0
flag = nobardisplay
flag2 = noBG
flag3 = noFG

[State 4010, Sprite Priority]
type = sprpriority
trigger1 = animelemtime(17) >= 0
value = 1

[State 4010, Bind]
type = targetbind
trigger1 = animelemtime(17) < 0
pos = 45, 0

[State 4010, Hitadd]
type = hitadd
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16
value = 1

[State 4010, Damage]
type = targetlifeadd
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16
value = -ceil(32 * map(damagescaling))
dizzy = 0
kill = animelem = 16

[State 4010, Givepower]
type = targetpoweradd
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16
value = 25

[State 4010, HitSound]
type = playsnd
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16
value = 2, ifelse((animelem = 16), 8, 3)
channel = 2

[State 4010, Spark]
type = helper
triggerall = map(cfg_sparks)
triggerall = numtarget
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16
helpertype = normal
stateno = 8012
ID = 8000
name = "Spark"
postype = p1
pos = 45 - 30 + (random % 61), (target, const(size.mid.pos.y)) - 30 + (random % 61)
facing = 1
ownpal = 1
size.xscale = 1
size.yscale = 1
pausemovetime = 65535
supermovetime = 65535
ignorehitpause = 1

[State 4010, Spark]
type = explod
triggerall = !map(cfg_sparks)
triggerall = numtarget
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16
anim = F 3
ID = 8000
postype = p1
pos = 15 + (random / 17), (target, const(size.mid.pos.y)) -80 + (random / 17)
supermovetime = -1
pausemovetime = -1
ontop = 1
ownpal = 1

[State 4010, Shake]
type = envshake
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16
time = 6
freq = 180
ampl = 2

[State 4010, Throw]
type = targetstate
trigger1 = animelemtime(16) >= 0 && numtarget
value = 4021
persistent = 0

[State 4010, End]
type = changestate
trigger1 = animelemtime(16) >= 0 && winko
value = 4099

[State 4010, Sound]
type = playsnd
trigger1 = animelem = 17
value = 15, 15
channel = 0

[State 4010, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;----- TARGET -----
[Statedef 4020]
type = A
physics = N
movetype = H
velset = 0, 0
ctrl = 0

[State 4020, Anim]
type = changeanim2
trigger1 = !time
value = 4002

[State 4020, Safety]
type = selfstate
trigger1 = time >= 180
value = 5040


[Statedef 4021]
type = L
physics = C
movetype = H
velset = 0, 0
ctrl = 0

[State 4021, Anim]
type = changeanim2
trigger1 = !time
value = 4003

[State 4021, End]
type = selfstate
trigger1 = !alive
value = 5150

[State 4021, End]
type = selfstate
trigger1 = time >= 76 && alive
value = 5120
