; _____________________________________
;| Shin Gouki by Phantom.of.the.Server |
; ¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
;==============================================================================================
;========================================<SUPER STATES>========================================
;==============================================================================================

;======================<MESSATSU GOU HADOU>=============================
[Statedef 3000]
type = S
physics = S
movetype = A
anim = 3000
ctrl = 0
velset = 0, 0
sprpriority = 2
facep2 = 1
poweradd = -1000 + 0 * (map(superlevel) := 1)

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

[State 3000, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 5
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
pos = ceil(-21 * const(size.xscale)), ceil(-48 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3000, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(-21 * const(size.xscale)), ceil(-48 * const(size.yscale))
sound = s0, 8500
p2defmul = 1
darken = !map(cfg_superfx)

[State 3000, NHB]
type = nothitby
trigger1 = anim = 3000
trigger2 = anim = 3001 && animelemtime(2) < 1
time = 1
value = SCA

[State 3000, Width]
type = width
trigger1 = anim = 3001
trigger1 = animelemtime(2) = -1
value = 24, 0

[State 3000, Aura]
type = helper
trigger1 = anim = 3000
trigger1 = animelem = 3
helpertype = normal
stateno = 6000
ID = 6000
name = "Aura"
postype = p1
ownpal = 1
persistent = 0
supermovetime = 9999

[State 3000, Anim]
type = changeanim
trigger1 = anim = 3000
trigger1 = time = 44
value = 3001

[State 3000, Correct Projectile Trade]
type = hitby
trigger1 = anim = 3001
trigger1 = animelem = 2
value2 = SCA, AA, AT
time = 1

[State 3000, Hadouken]
type = helper
trigger1 = anim = 3001
trigger1 = animelem = 2
helpertype = normal
stateno = 3005
ID = 3005
name = "Hadouken"
postype = p1
pos = 80, -67
size.xscale = 1.0
size.yscale = 1.0
ownpal = 1

[State 3000, Dust]
type = explod
trigger1 = anim = 3001
trigger1 = animelem = 2
anim = 7106
sprpriority = 3
postype = p1
pos = 42, 0
ownpal = 1
scale = 0.75, 0.75
pausemovetime = -1
supermovetime = -1

[State 3000, Sound]
type = playsnd
trigger1 = anim = 3001
trigger1 = animelem = 2
value = 3, 7
channel = 0

[State 3000, Sound]
type = playsnd
trigger1 = anim = 3001
trigger1 = animelem = 2
value = 5, 0

[State 3000, End]
type = changestate
trigger1 = anim = 3001
trigger1 = !animtime
value = 0
ctrl = 1


;======================<MESSATSU GOHADO AGYO>=============================
;----- STARTUP -----
[Statedef 3020]
type = S
physics = S
movetype = A
anim = 3000
ctrl = 0
velset = 0, 0
sprpriority = 2
facep2 = 1
poweradd = -2000 + 0 * (map(superlevel) := 2)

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

[State 3020, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 5
channel = 0

[State 3020, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7510
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-21 * const(size.xscale)), ceil(-48 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3020, Super Pause]
type = superpause
trigger1 = time = 3
time = 43
movetime = 43
anim = ifelse(map(cfg_superfx), -1, 101)
pos = ceil(-21 * const(size.xscale)), ceil(-48 * const(size.yscale))
sound = s0, 8510
p2defmul = 1
darken = !map(cfg_superfx)

[State 3020, NHB]
type = nothitby
trigger1 = 1
time = 1
value = SCA

[State 3020, Aura]
type = helper
trigger1 = animelem = 3
helpertype = normal
stateno = 6000
ID = 6000
name = "Aura"
postype = p1
ownpal = 1
persistent = 0
supermovetime = 9999

[State 3020, End]
type = changestate
trigger1 = time >= 45
value = 3021


;----- FIRING -----
[Statedef 3021]
type = S
physics = S
movetype = A
anim = 3021
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3021, NHB]
type = nothitby
trigger1 = time < 6
time = 1
value = SCA

[State 3021, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 2
value2 = SCA, AA, AT
time = 1

[State 3021, Hadouken]
type = helper
trigger1 = animelem = 2 || animelem = 4
helpertype = normal
stateno = 3025
ID = 3025
name = "Hadouken"
postype = p1
pos = 64, -85
size.xscale = 0.60 + (random / 5000.0)
size.yscale = 0.60 + (random / 5000.0)
ownpal = 1

[State 3021, Hadouken]
type = helper
trigger1 = animelem = 2 || animelem = 4
helpertype = normal
stateno = 3025
ID = 3025
name = "Hadouken"
postype = p1
pos = 64, -65
size.xscale = 0.60 + (random / 5000.0)
size.yscale = 0.60 + (random / 5000.0)
ownpal = 1

[State 3021, Dust]
type = explod
trigger1 = animelem = 2
anim = 7106
sprpriority = 3
postype = p1
pos = 32, 0
ownpal = 1
scale = 0.75, 0.75
pausemovetime = -1
supermovetime = -1

[State 3021, Sound]
type = playsnd
trigger1 = animelem = 2
value = 3, 0
channel = 0

[State 3021, Sound]
type = playsnd
trigger1 = animelem = 2 || animelem = 4
value = 5, 0
channel = 5

[State 3021, End]
type = changestate
trigger1 = animelem = 3
trigger1 = time >= 50
value = 3022


;----- RECOVERY -----
[Statedef 3022]
type = S
physics = S
movetype = I
anim = 3022
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 3022, Pos Fix]
type = posadd
trigger1 = animelem = 4
x = 4

[State 3022, Pos Fix]
type = posadd
trigger1 = !animtime
x = 10

[State 3022, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<TENMA GOU ZANKUU>=============================
[Statedef 3050]
type = A
physics = N
movetype = A
anim = 3050
ctrl = 0
velset = 0, 0
sprpriority = 2
poweradd = -1000 + 0 * (map(superlevel) := 1)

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

[State 3050, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3050, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = ifelse(map(str_z), 2, ifelse(map(str_y), 1, 0))
ignorehitpause = 1
persistent = 0

[State 3050, Button AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = 2
ignorehitpause = 1

[State 3050, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3050, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 14
channel = 0

[State 3050, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(61 * const(size.xscale)), ceil(-51 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3050, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(61 * const(size.xscale)), ceil(-51 * const(size.yscale))
sound = s0, 8500
p2defmul = 1
darken = !map(cfg_superfx)

[State 3050, NHB]
type = nothitby
trigger1 = animelemtime(8) < 1
time = 1
value = SCA

[State 3050, Width]
type = width
trigger1 = animelem = 7
value = 16

[State 3050, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 8
value2 = SCA, AA, AT
time = 1

[State 3050, Hadouken]
type = helper
trigger1 = animelem = 8
helpertype = normal
stateno = 3055
ID = 3055
name = "Hadouken"
postype = p1
pos = 73, -43
size.xscale = 1.0
size.yscale = 1.0
ownpal = 1

[State 3050, Sound]
type = playsnd
trigger1 = animelem = 8
value = 4, 0
channel = 0

[State 3050, Sound]
type = playsnd
trigger1 = animelem = 8
value = 5, 0

[State 3050, Vel]
type = velset
trigger1 = animelem = 8
x = -1.5
y = -6

[State 3050, Type]
type = statetypeset
trigger1 = animelemtime(8) > 0
physics = N

[State 3050, Type]
type = veladd
trigger1 = animelemtime(8) > 0
y = 0.5

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1059


;======================<MAX TENMA GOU ZANKUU>=============================
[Statedef 3070]
type = A
physics = N
movetype = A
anim = 3070
ctrl = 0
velset = 0, 0
sprpriority = 2
poweradd = -2000 + 0 * (map(superlevel) := 2)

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

[State 3070, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3070, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3070, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 14
channel = 0

[State 3070, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7510
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-6 * const(size.xscale)), ceil(-99 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3070, Super Pause]
type = superpause
trigger1 = time = 3
time = 43
movetime = 43
anim = ifelse(map(cfg_superfx), -1, 101)
pos = ceil(-6 * const(size.xscale)), ceil(-99 * const(size.yscale))
sound = s0, 8510
p2defmul = 1
darken = !map(cfg_superfx)

[State 3070, NHB]
type = nothitby
trigger1 = animelemtime(5) < 1
time = 1
value = SCA

[State 3070, Correct Projectile Trade]
type = hitby
trigger1 = animelem = 5
value2 = SCA, AA, AT
time = 1

[State 3070, Hadouken]
type = helper
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29
helpertype = normal
stateno = 3075
ID = 3075
name = "Hadouken"
postype = p1
pos = 64, -52
size.xscale = 0.60 + (random / 5000.0)
size.yscale = 0.60 + (random / 5000.0)
ownpal = 1

[State 3070, Hadouken]
type = helper
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29
helpertype = normal
stateno = 3075
ID = 3075
name = "Hadouken"
postype = p1
pos = 56, -44
size.xscale = 0.60 + (random / 5000.0)
size.yscale = 0.60 + (random / 5000.0)
ownpal = 1

[State 3070, Hadouken]
type = helper
trigger1 = animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26
helpertype = normal
stateno = 3075
ID = 3075
name = "Hadouken"
postype = p1
pos = 54, -52
size.xscale = 0.60 + (random / 5000.0)
size.yscale = 0.60 + (random / 5000.0)
ownpal = 1

[State 3070, Hadouken]
type = helper
trigger1 = animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26
helpertype = normal
stateno = 3075
ID = 3075
name = "Hadouken"
postype = p1
pos = 46, -44
size.xscale = 0.60 + (random / 5000.0)
size.yscale = 0.60 + (random / 5000.0)
ownpal = 1

[State 3070, Sound]
type = playsnd
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29
trigger2 = animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26
value = 3, 0
channel = 0

[State 3070, Sound]
type = playsnd
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29
trigger2 = animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26
value = 5, 0
channel = 1

[State 3070, Vel]
type = velmul
trigger1 = animelemtime(5) >= 0 && animelemtime(29) < 0
x = 0.75
y = 0.75

[State 3070, Vel]
type = velset
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29
trigger2 = animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26
x = -1.5
y = -1.8

[State 3070, Type]
type = statetypeset
trigger1 = animelemtime(32) >= 0
physics = N

[State 3070, Type]
type = veladd
trigger1 = animelemtime(32) >= 0
y = 0.5

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1059


;======================<MESSATSU GOU SHORYUU>=============================
[Statedef 3100]
type = S
physics = N
movetype = A
ctrl = 0
anim = 3100
velset = 0, 0
sprpriority = 2
facep2 = 1
poweradd = -1000 + 0 * (map(superlevel) := 1)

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

[State 3100, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = ifelse(map(str_z), 2, ifelse(map(str_y), 1, 0))
ignorehitpause = 1
persistent = 0

[State 3100, Button AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = 2
ignorehitpause = 1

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
value = 4, 4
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
pos = ceil(14 * const(size.xscale)), ceil(-55 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3100, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(14 * const(size.xscale)), ceil(-55 * const(size.yscale))
sound = s0, 8500
p2defmul = 1
darken = !map(cfg_superfx)

[State 3100, NHB]
type = nothitby
trigger1 = anim = 3100
trigger1 = animelemtime(4) < 0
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

[State 3100, Accel]
type = veladd
trigger1 = anim = 3100
trigger1 = animelemtime(28) >= 1
y = 0.704

[State 3100, Vel]
type = velset
trigger1 = anim = 3100
trigger1 = animelem = 2 || animelem = 14 || animelem = 26
x = ifelse(map(strength_alt) = 2, 11.0, ifelse(map(strength_alt) = 1, 9.5, 8.0))

[State 3100, Vel]
type = velset
trigger1 = anim = 3100
trigger1 = animelemtime(28) = 1
y = ifelse(map(strength_alt) = 2, -14.794, ifelse(map(strength_alt) = 1, -13.737, -12.679))

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3100
trigger1 = animelem = 4 || animelem = 16
value = 1, 5
channel = 1

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3100
trigger1 = animelem = 28
value = 1, 6
channel = 1

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3100
trigger1 = animelem = 4 || animelem = 16 || animelem = 28
value = 3, ifelse((animelem = 4), 1, ifelse((animelem = 16), 9, 11))
channel = 0

[State 3100, Dust]
type = explod
trigger1 = anim = 3100
trigger1 = animelem = 2 || animelem = 14 || animelem = 26
anim = 7103
ID = 7103
sprpriority = 3
postype = p1
ownpal = 1
scale = 0.5, 0.5
pausemovetime = -1
supermovetime = -1

[State 3100, Sound]
type = playsnd
trigger1 = anim = 3100
trigger1 = animelemtime(28) = 1
value = 0, 41

[State 3100, Dust]
type = helper
trigger1 = anim = 3100
trigger1 = animelemtime(28) = 1
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 3100, Width]
type = width
trigger1 = vel y < 0
edge = const(size.air.front)

[State 3100, Hit Low]
type = hitdef
trigger1 = anim = 3100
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
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 50), map(sparky) := -50
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -4, -3
yaccel = 0.4850
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
air.fall = 1
fall.recover = 0
p1sprpriority = sprpriority
forcestand = 1
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00

[State 3100, Hit Low2]
type = hitdef
trigger1 = anim = 3100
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
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 50), map(sparky) := -75
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -3.0, -3.0
yaccel = 0.4850
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
air.fall = 1
fall.recover = 0
p1sprpriority = sprpriority
forcestand = 1
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00

[State 3100, Hit High]
type = hitdef
trigger1 = anim = 3100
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
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 50), map(sparky) := -100
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -3.0, -3.0
yaccel = 0.4850
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
air.fall = 1
fall.recover = 0
p1sprpriority = sprpriority
forcestand = 1
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00

[State 3100, Hit Fall]
type = hitdef
trigger1 = anim = 3100
trigger1 = animelem = 26 || animelem = 27
trigger1 = map(juggle) < (3 + hitcount)
attr = S, HA
damage = 40, 10
dizzypoints = 0
animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 18, 18
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 50), map(sparky) := ifelse((animelem = 27), -75, -50)
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -2.0, -8.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -2.0, -8.5
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
p1sprpriority = sprpriority
forcestand = 1
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00

[State 3100, Hit Final]
type = hitdef
trigger1 = animelem = 28 && anim = 3100
trigger1 = map(juggle) < (3 + hitcount)
persistent = 0
attr = A, HA
damage = 30, 8
dizzypoints = 0
animtype = Back
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 4, 4
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 10) * (map(sparkx.max) := 30), map(sparky) := -100
hitsound = s2, 3
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -4.0, -8.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = -4.0, -8.5
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
p1sprpriority = sprpriority
forcestand = 1

[State 3100, Type]
type = statetypeset
trigger1 = anim = 3100
trigger1 = animelemtime(28) >= 1
statetype = A
physics = N

[State Idle]
type = statetypeset
trigger1 = animelem = 29
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1109


;======================<MESSATSU GOU RASEN>=============================
[Statedef 3200]
type = S
physics = S
movetype = A
anim = 3200
ctrl = 0
velset = 0, 0
sprpriority = 2
facep2 = 1
poweradd = -1000 + 0 * (map(superlevel) := 1)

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

[State 3200, Button]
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
value = 4, 4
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
pos = ceil(-32 * const(size.xscale)), ceil(-8 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3200, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(-32 * const(size.xscale)), ceil(-8 * const(size.yscale))
sound = s0, 8500
p2defmul = 1
darken = !map(cfg_superfx)

[State 3200, NHB]
type = nothitby
trigger1 = anim = 3200
trigger2 = anim = 3201 && animelemtime(2) < 0
time = 1
value = SCA
ignorehitpause = 1

[State 3200, Sound]
type = playsnd
trigger1 = anim = 3200
trigger1 = animelem = 7
value = 3, 6
channel = 0

[State 3200, Sound]
type = playsnd
trigger1 = anim = 3201 && animelem = 55
trigger1 = (movecontact + movereversed) = [1, 8]
value = 3, 7
channel = 0

[State 3200, Sound]
type = playsnd
trigger1 = anim = 3201
value = 5, 13
persistent = 0

[State 3200, Sound]
type = playsnd
trigger1 = anim = 3200
trigger1 = animelem = 8
value = 0, 41

[State 3200, Dust]
type = helper
trigger1 = anim = 3200
trigger1 = animelem = 8
helpertype = normal
stateno = 7100
ID = 7100
name = "Dust"
postype = p1
ownpal = 1

[State 3200, Vel]
type = velset
trigger1 = anim = 3200
trigger1 = animelem = 10
x = ifelse(command = "holdfwd", 1.25, ifelse(command = "holdback", -1.25, 0))
y = ifelse(map(strength_alt) = 2, -6.0, ifelse(map(strength_alt) = 1, -4.5, -3.0))

[State 3200, Vel]
type = velset
trigger1 = anim = 3201 && vel y > 0
y = 0

[State 3200, Accel]
type = veladd
trigger1 = anim = 3201 && vel y < 0
y = ifelse(map(strength_alt) = 2, 0.100, ifelse(map(strength_alt) = 1, 0.075, 0.050))

[State 3200, Control Vel]
type = veladd
trigger1 = !AIlevel
trigger1 = vel y < 0
trigger1 = anim = 3201
trigger1 = command = "holdfwd" || command = "holdback"
x = ifelse(command = "holdfwd", 0.0625, ifelse(command = "holdback", -0.0625, 0))

[State 3200, Control Vel AI]
type = veladd
trigger1 = AIlevel
trigger1 = vel y < 0
trigger1 = anim = 3201
x = ifelse(movehit = [1, 12], 0.0625, -0.0625)

[State 3200, Control Vel Limit]
type = velset
trigger1 = anim = 3201 && vel y < 0
trigger1 = abs(vel x) > 1.25
x = ifelse(vel x < 0, -1.25, 1.25)

[State 3200, Type]
type = statetypeset
trigger1 = anim = 3200
trigger1 = animelemtime(8) > 0
statetype = A
physics = N

[State 3200, Anim]
type = changeanim
trigger1 = anim = 3200
trigger1 = !animtime
value = 3201

[State 3200, Anim]
type = changeanim
trigger1 = anim = 3201 && !animtime
value = 3205
persistent = 0

[State 3200, Type]
type = statetypeset
trigger1 = anim = 3205
statetype = A
physics = N

[State 3200, Type]
type = veladd
trigger1 = anim = 3205
y = 0.5

[State 3200, Sound]
type = playsnd
triggerall = anim = 3201
trigger1 = animelem = 1 || animelem = 7 || animelem = 13 || animelem = 19 || animelem = 25
trigger2 = animelem = 31 || animelem = 37 || animelem = 43 || animelem = 49 || animelem = 55
value = 1, 5
channel = 1

[State 3200, Hit First]
type = hitdef
trigger1 = anim = 3200
trigger1 = animelem = 8
trigger1 = map(juggle) < 11
attr = S, HA
damage = 50, 13
dizzypoints = 0
animtype = Hard
air.animtype = Hard
fall.animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 16, 16
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 15) * (map(sparkx.max) := 35), map(sparky) := -62
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = Low
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(p2bodydistx) > 15, 2, 0), -7.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(map(p2bodydistx) > 15, 2, 0), -7.5
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
p1sprpriority = sprpriority
forcestand = 1
airguard.ctrltime = 1 + 16
airguard.cornerpush.veloff = 0
airguard.velocity = -6.00, -1.00

[State 3200, Hit Rising]
type = hitdef
triggerall = anim = 3201
trigger1 = animelem = 2 || animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26 || animelem = 32 || animelem = 38 || animelem = 44 || animelem = 50
trigger1 = map(juggle) < 11
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 2, 2
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 65), map(sparky) := -69
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(p2bodydistx) > 24, 1.5, 0), -7.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(map(p2bodydistx) > 24, 1.5, 0), (vel y - 0.75)
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1

[State 3200, Hit Behind]
type = hitdef
triggerall = anim = 3201
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29 || animelem = 35 || animelem = 41 || animelem = 47
trigger1 = map(juggle) < 11
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 2, 2
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -55) * (map(sparkx.max) := -20), map(sparky) := -69
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 6, -7.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = 6, -7.5
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1

[State 3200, Hit Final]
type = hitdef
trigger1 = anim = 3201 && animelem = 56
attr = S, HA
damage = 40, 10
dizzypoints = 0
animtype = Diagup
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 24, 24
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 65), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -7.5, -3
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -7.5, -3
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1

[State Idle]
type = statetypeset
trigger1 = anim = 3205
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1259


;======================<MESSATSU GOU SENPUU>=============================
[Statedef 3250]
type = A
physics = N
movetype = A
anim = 3250
ctrl = 0
velset = 0, 0
sprpriority = 2
poweradd = -1000 + 0 * (map(superlevel) := 1)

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

[State 3250, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 3250, Strength]
type = mapset
trigger1 = !AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = ifelse(map(str_c), 2, ifelse(map(str_b), 1, 0))
ignorehitpause = 1
persistent = 0

[State 3250, Button AI]
type = mapset
trigger1 = AIlevel
trigger1 = time <= 0
map = "strength_alt"
value = 2
ignorehitpause = 1

[State 3250, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 3250, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 4
channel = 0

[State 3250, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-34 * const(size.xscale)), ceil(-63 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3250, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(-34 * const(size.xscale)), ceil(-63 * const(size.yscale))
sound = s0, 8500
p2defmul = 1
darken = !map(cfg_superfx)

[State 3250, NHB]
type = nothitby
trigger1 = anim = 3250
trigger2 = anim = 3251 && animelemtime(2) < 0
time = 1
value = SCA
ignorehitpause = 1

[State 3250, Sound]
type = playsnd
trigger1 = anim = 3250 && animelem = 4
value = 3, 6
channel = 0

[State 3250, Sound]
type = playsnd
trigger1 = anim = 3251 && animelem = 61
trigger1 = (movecontact + movereversed) = [1, 8]
value = 3, 7
channel = 0

[State 3250, Sound]
type = playsnd
trigger1 = anim = 3251
value = 5, 13
persistent = 0

[State 3250, Vel]
type = velset
trigger1 = anim = 3250
x = 0
y = 0

[State 3250, Vel]
type = velset
trigger1 = anim = 3251
trigger1 = animelemtime(15) < 0 
trigger1 = pos y < -10
y = ifelse(animelemtime(9) < 0, 0.33, 0.1)

[State 3250, Vel]
type = velset
trigger1 = anim = 3251 && animelem = 15
x = 0
y = ifelse(map(strength_alt) = 2, -4, ifelse(map(strength_alt) = 1, -3, -2))

[State 3250, Accel]
type = veladd
trigger1 = anim = 3251 && animelemtime(15) >= 0 && vel y < 0
y = ifelse(map(strength_alt) = 2, 0.05, ifelse(map(strength_alt) = 1, 0.0375, 0.025))

[State 3250, ctrlvel]
type = veladd
triggerall = !AIlevel
triggerall = anim = 3251 && vel y < 0
trigger1 = command = "holdfwd" && vel x < 1.25
trigger2 = command = "holdback" && vel x > -1.25
x = ifelse(command = "holdfwd", 0.0625, ifelse(command = "holdback", -0.0625, 0))

[State 3250, ctrlvelAI]
type = veladd
trigger1 = AIlevel
trigger1 = anim = 3251 && vel y < 0
trigger1 = map(p2bodydistx) > 35 && vel x < 1.25
x = 0.0625

[State 3250, Anim]
type = changeanim
trigger1 = anim = 3250 && !animtime
value = 3251

[State 3250, Anim]
type = changeanim
trigger1 = anim = 3251 && !animtime
value = 3205
persistent = 0

[State 3250, Type]
type = statetypeset
trigger1 = anim = 3205
statetype = A
physics = N

[State 3250, Type]
type = veladd
trigger1 = anim = 3205
y = 0.5

[State 3250, Sound]
type = playsnd
triggerall = anim = 3251
trigger1 = animelem = 1 || animelem = 7 || animelem = 13 || animelem = 19 || animelem = 25 || animelem = 31
trigger2 = animelem = 37 || animelem = 43 || animelem = 49 || animelem = 55 || animelem = 61
value = 1, 5
channel = 1

[State 3250, Hit Rising]
type = hitdef
trigger1 = anim = 3251
trigger1 = animelem = 2 || animelem = 8 || animelem = 14 || animelem = 20 || animelem = 26 || animelem = 32 || animelem = 38 || animelem = 44 || animelem = 50 || animelem = 56
trigger1 = map(juggle) < 19
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 2, 2
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 65), map(sparky) := -69
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = ifelse(map(p2bodydistx) > 24, 1.5, 0), -6.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = ifelse(map(p2bodydistx) > 24, 1.5, 0), (vel y - 1.25)
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1

[State 3250, Hit Behind]
type = hitdef
trigger1 = anim = 3201
trigger1 = animelem = 5 || animelem = 11 || animelem = 17 || animelem = 23 || animelem = 29 || animelem = 35 || animelem = 41 || animelem = 47 || animelem = 53
trigger1 = map(juggle) < 19
attr = A, HA
damage = 20, 5
dizzypoints = 0
animtype = Up
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 2, 2
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -55) * (map(sparkx.max) := -20), map(sparky) := -69
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 6, -6.5
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
guard.velocity = -10.52
guard.cornerpush.veloff = 0
air.type = Low
air.velocity = 6, -6.5
yaccel = 0.4850
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1

[State 3250, Hit Final]
type = hitdef
trigger1 = anim = 3251 && animelem = 62
trigger1 = map(juggle) < 19
attr = S, HA
damage = 30, 8
dizzypoints = 0
animtype = Diagup
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 24, 24
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 30) * (map(sparkx.max) := 65), map(sparky) := -70
hitsound = s2, 6
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = -7.5, -3
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.type = Low
air.velocity = -7.5, -3
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1

[State Idle]
type = statetypeset
trigger1 = anim = 3205
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1259


;======================<TENMA SHINZUI WARI>=============================
[Statedef 3300]
type = A
physics = N
movetype = A
anim = 3300
ctrl = 0
velset = 0, 0
sprpriority = 2
poweradd = -1000 + 0 * (map(superlevel) := 1)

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

[State 3300, Combo Position]
type = posadd
trigger1 = !time
trigger1 = (prevstateno = [1200, 1250]) || (prevstateno = [3200, 3250])
y = -24

[State 3300, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 14
channel = 0

[State 3300, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7500
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(5 * const(size.xscale)), ceil(-45 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 3300, Super Pause]
type = superpause
trigger1 = time = 3
time = 41
movetime = 41
anim = ifelse(map(cfg_superfx), -1, 100)
pos = ceil(5 * const(size.xscale)), ceil(-45 * const(size.yscale))
sound = s0, 8500
p2defmul = 1
darken = !map(cfg_superfx)

[State 3300, NHB]
type = nothitby
trigger1 = anim = 3300 && animelemtime(2) < 1
time = 1
value = SCA
ignorehitpause = 1

[State 3300, Push]
type = playerpush
trigger1 = 1
value = 0
ignorehitpause = 1

[State 3300, trail]
type = helper
trigger1 = anim = 3300 && animelem = 2
helpertype = normal
stateno = 3305
ID = 33050
name = "Tenma trail"
postype = p1
ownpal = 1
persistent = 0

[State 3300, Dust]
type = explod
trigger1 = anim = 3300
trigger1 = animelem = 2
anim = 3306
ID = 3306
sprpriority = sprpriority + 1
postype = p1
ownpal = 1

[State 3300, Vel]
type = velset
trigger1 = anim = 3300 && animelem = 2
x = 12
y = 12

[State 3300, Sound]
type = playsnd
trigger1 = anim = 3300 && animelem = 2
value = 3, 7
channel = 0

[State 3300, Sound]
type = playsnd
trigger1 = anim = 3300 && animelem = 2
value = 1, 6
channel = 1

[State 3300, Hit]
type = hitdef
trigger1 = animelem = 2
trigger1 = map(juggle) < 2
ID = 3300
attr = A, HA
damage = 140, 35
dizzypoints = 0
animtype = Hard
guardflag = HA
hitflag = MAFD
priority = 4, Hit
pausetime = 0, 12
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := 25) * (map(sparkx.max) := 50), map(sparky) := -15
hitsound = s2, 11
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
animtype = Diagup
fall.animtype = Diagup
ground.hittime = 1 + 18
ground.slidetime = 18
ground.velocity = 0, -10
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = 0, -10
yaccel = 0.4850
guard.velocity = -10.52
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 24
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
palfx.time = 60
palfx.color = 0
palfx.sinadd = 128, 128, 128, 4
palfx.mul = map(palfx1_r), map(palfx1_g), map(palfx1_b)
fall = 1
fall.recover = 0
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1

[State 3300, Anim]
type = changeanim
trigger1 = anim = 3300
trigger1 = animelemtime(2) > 0
trigger1 = pos y > -vel y
value = 3301
persistent = 0

[State 3300, Type]
type = statetypeset
trigger1 = anim = 3301
statetype = S
physics = N

[State 3300, Type]
type = velmul
trigger1 = anim = 3301
x = 0.8

[State 3300, Stop]
type = posset
trigger1 = anim = 3301
y = 0

[State 3300, Stop]
type = velset
trigger1 = anim = 3301
y = 0

[State 3300, Dust]
type = explod
trigger1 = anim = 3301 && animelem = 1
anim = 7102
ID = 7102
sprpriority = -2
postype = p1
ownpal = 1
ignorehitpause = 1
pausemovetime = -1
supermovetime = -1

[State 3300, Dust]
type = explod
trigger1 = anim = 3301 && vel x > 1 && !(time % 5)
anim = 7103
ID = 7103
sprpriority = 3
postype = p1
pos = 42, 0
vel = -1, 0
ownpal = 1
scale = 0.5, 0.5
ignorehitpause = 1
pausemovetime = -1
supermovetime = -1

[State 3300, Sound]
type = playsnd
trigger1 = anim = 3301 && animelem = 1
value = 0, 52

[State 3300, Sound]
type = playsnd
trigger1 = anim = 3301 && animelem = 1
value = 5, 14

[State 3300, End]
type = changestate
trigger1 = anim = 3301 && !animtime
value = 0
ctrl = 1


;======================<SHUN GOKU SATSU>=============================
[Statedef 4000]
type = S
physics = S
movetype = A
anim = 4000
ctrl = 0
velset = 0, 0
facep2 = 1
poweradd = -3000 + 0 * (map(superlevel) := 3)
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
value = 4, 13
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
pos = ceil(14 * const(size.xscale)), ceil(-104 * const(size.yscale))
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
pos = ceil(14 * const(size.xscale)), ceil(-104 * const(size.yscale))
sound = s0, 8520
p2defmul = 1
darken = !map(cfg_superfx)

[State 4000, NHB]
type = nothitby
trigger1 = animelemtime(2) < 8
time = 1
value = SCA

[State 4000, Vel]
type = velset
trigger1 = animelemtime(2) >= 0
trigger1 = animelemtime(3) < 0
x = 8

[State 4000, Vel]
type = velset
trigger1 = animelem = 3
x = 0

[State 4000, Sound]
type = playsnd
trigger1 = animelem = 2
value = 5, 6
persistent = 0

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
trigger1 = map(p2bodydistx) <= 17
attr = S, HT
hitflag = M
priority = 7, Miss
numhits = 0
sparkno = -1 + 0 * (map(sparkno) := 0)
hitsound = s2, 800
hitsound.channel = 2
p1facing = 1
p1stateno = 4010
p2stateno = 4020
fall = 1
fall.recover = 0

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

[State 4010, Throw]
type = targetstate
trigger1 = !time
value = 4020

[State 4010, Throw]
type = targetfacing
trigger1 = !time
value = -1

[State 4010, Sound]
type = playsnd
trigger1 = !time
value = 4, 10
channel = 0

[State 4010, Sound]
type = playsnd
trigger1 = !time
value = 5, 8

[State 4010, SFV Snd]
type = playsnd
trigger1 = time = 130
value = 5, 19

[State 4010, Pause]
type = pause
trigger1 = animelemtime(2) >= 0 && animelemtime(34) < 0
time = 2
movetime = 2

[State 4010, Pause]
type = pause
trigger1 = animelemtime(34) = 0
time = 0

[State 4010, Push]
type = playerpush
trigger1 = 1
value = 0

[State 4010, NHB]
type = nothitby
trigger1 = animelemtime(35) < 0
value = SCA
time = 1

[State 4010, imageoff]
type = afterimagetime
trigger1 = animelemtime(5) > 0
time = 0

[State 4010, fadeout]
type = allpalfx
trigger1 = animelemtime(1) = 10
time = 30
sinadd = -255, -255, -255, 120

[State 4010, black]
type = envcolor
trigger1 = animelemtime(2) >= 0 && animelemtime(35) < -1
time = 2
value = 0, 0, 0

[State 4010, Assert]
type = assertspecial
trigger1 = animelemtime(2) >= 0 && animelemtime(35) < 0
flag = nobardisplay
flag2 = noBG
flag3 = noFG

[State 4010, Sprite Priority]
type = sprpriority
trigger1 = animelemtime(35) >= 0
value = 1

[State 4010, Bind]
type = targetbind
trigger1 = animelemtime(35) < 0
pos = 45, 0

[State 4010, Hitadd]
type = hitadd
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15
trigger3 = animelem = 16 || animelem = 17 || animelem = 18 || animelem = 19 || animelem = 20 || animelem = 21 || animelem = 22 || animelem = 23 || animelem = 24 || animelem = 25
trigger4 = animelem = 26 || animelem = 27 || animelem = 28 || animelem = 29 || animelem = 30 || animelem = 31 || animelem = 32 || animelem = 33 || animelem = 34
value = 1

[State 4010, Damage]
type = targetlifeadd
triggerall = numtarget
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9 || animelem = 10
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16 || animelem = 17
trigger3 = animelem = 18 || animelem = 19 || animelem = 20 || animelem = 21 || animelem = 22 || animelem = 23 || animelem = 24 || animelem = 25 || animelem = 26
trigger4 = animelem = 27 || animelem = 28 || animelem = 29 || animelem = 30 || animelem = 31 || animelem = 32 || animelem = 33 || animelem = 34
value = -ceil(17 * map(damagescaling))
dizzy = 0
kill = animelem = 34

[State 4010, givepower]
type = targetpoweradd
triggerall = numtarget
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9 || animelem = 10
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16 || animelem = 17
trigger3 = animelem = 18 || animelem = 19 || animelem = 20 || animelem = 21 || animelem = 22 || animelem = 23 || animelem = 24 || animelem = 25 || animelem = 26
trigger4 = animelem = 27 || animelem = 28 || animelem = 29 || animelem = 30 || animelem = 31 || animelem = 32 || animelem = 33 || animelem = 34
value = 11

[State 4010, HitSound]
type = playsnd
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9 || animelem = 10
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16 || animelem = 17
trigger3 = animelem = 18 || animelem = 19 || animelem = 20 || animelem = 21 || animelem = 22 || animelem = 23 || animelem = 24 || animelem = 25 || animelem = 26
trigger4 = animelem = 27 || animelem = 28 || animelem = 29 || animelem = 30 || animelem = 31 || animelem = 32 || animelem = 33 || animelem = 34
value = 2, ifelse((animelem = 34), 10, 3)
channel = 2

[State 4010, Spark]
type = helper
triggerall = map(cfg_sparks)
triggerall = numtarget
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15
trigger3 = animelem = 16 || animelem = 17 || animelem = 18 || animelem = 19 || animelem = 20 || animelem = 21 || animelem = 22 || animelem = 23 || animelem = 24 || animelem = 25
trigger4 = animelem = 26 || animelem = 27 || animelem = 28 || animelem = 29 || animelem = 30 || animelem = 31 || animelem = 32 || animelem = 33 || animelem = 34
helpertype = normal
stateno = 8012
ID = 8000
name = "Spark"
postype = p1
pos = 45 - 30 + (random % 61), (target, const(size.mid.pos.y)) - 30 + (random % 61)
;pos = 45 + ceil((4 * hitcount) * (random / 1000.0) * (ifelse(random < 500, -1, 1))), (target, const(size.mid.pos.y)) + ceil((2 * hitcount) * (random / 1000.0) * (ifelse(random < 500, -1, 1)))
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
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15
trigger3 = animelem = 16 || animelem = 17 || animelem = 18 || animelem = 19 || animelem = 20 || animelem = 21 || animelem = 22 || animelem = 23 || animelem = 24 || animelem = 25
trigger4 = animelem = 26 || animelem = 27 || animelem = 28 || animelem = 29 || animelem = 30 || animelem = 31 || animelem = 32 || animelem = 33 || animelem = 34
anim = F 3
ID = 8000
postype = p1
pos = 45, (target, const(size.mid.pos.y))
random = 60, 60
supermovetime = -1
pausemovetime = -1
ontop = 1
ownpal = 1

[State 4010, Shake]
type = envshake
trigger1 = animelem = 2 || animelem = 3 || animelem = 4 || animelem = 5 || animelem = 6 || animelem = 7 || animelem = 8 || animelem = 9
trigger2 = animelem = 10 || animelem = 11 || animelem = 12 || animelem = 13 || animelem = 14 || animelem = 15 || animelem = 16 || animelem = 17
trigger3 = animelem = 18 || animelem = 19 || animelem = 20 || animelem = 21 || animelem = 22 || animelem = 23 || animelem = 24 || animelem = 25 || animelem = 26
trigger4 = animelem = 27 || animelem = 28 || animelem = 29 || animelem = 30 || animelem = 31 || animelem = 32 || animelem = 33 || animelem = 34
time = 6
freq = 180
ampl = 2

[State 4010, Kanji]
type = explod
trigger1 = animelem = 35
anim = 6013
ID = 6013
sprpriority = 2
postype = p1
facing = ifelse(facing = 1, 1, -1)
pos = ifelse(facing = 1, 0, 32)
bindtime = -1
removeongethit = 1
ownpal = 1

[State 4010, Sound]
type = playsnd
trigger1 = animelemtime(35) = 10
value = 4, 9
channel = 0

[State 4010, Throw]
type = targetstate
trigger1 = animelemtime(34) >= 0 && numtarget
value = 4021
persistent = 0

[State 4010, Assert]
type = assertspecial
trigger1 = animelemtime(34) >= 0 && animelemtime(35) <= 0
flag = nokoslow

[State 4010, Sound]
type = playsnd
trigger1 = animelem = 35 && !winko
value = 5, 5

[State 4010, Shake]
type = envshake
trigger1 = !winko
trigger1 = animelemtime(35) = 0 || animelemtime(35) = 8 || animelemtime(35) = 16
time = 8
freq = 180
ampl = ifelse(animelemtime(35) = 16, 1, ifelse(animelemtime(35) = 8, 2, 3))

[State 4010, Dust]
type = helper
trigger1 = animelem = 35 && !winko
helpertype = normal
stateno = 8110
ID = 8100
name = "Impact Dust"
postype = p1
pos = 45, 0
ownpal = 1

[State 4010, End]
type = changestate
trigger1 = animelemtime(35) >= 0 && animelemtime(36) < 0 && winko
value = 4090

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
trigger1 = time >= 97 && alive
value = 5120


;======================<MISOGI>=============================
[Statedef 4100]
type = S
physics = S
movetype = A
anim = 4100
ctrl = 0
velset = 0, 0
facep2 = 1
poweradd = -3000 + 0 * (map(superlevel) := 3)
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

[State 4100, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 3
channel = 0

[State 4100, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7520
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-5 * const(size.xscale)), ceil(-45 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 4100, Super Pause]
type = superpause
trigger1 = time = 3
time = 45
movetime = 45
anim = ifelse(map(cfg_superfx), -1, 102)
pos = ceil(-5 * const(size.xscale)), ceil(-45 * const(size.yscale))
sound = s0, 8520
p2defmul = 1
darken = !map(cfg_superfx)

[State 4100, NHB]
type = nothitby
trigger1 = anim = 4100
time = 1
value = SCA

[State 4100, Illusion Purple]
type = explod
trigger1 = anim = 4100
trigger1 = time = 42
anim = 4110
ID = 4110
sprpriority = 1
postype = p1
pos = 0, 0
ownpal = 1
pausemovetime = 300
supermovetime = 300

[State 4100, Illusion Fade]
type = explod
trigger1 = anim = 4100
trigger1 = time = 42
anim = 4112
ID = 4112
sprpriority = 2
postype = p1
pos = 0, 0
ownpal = 1
pausemovetime = 300
supermovetime = 300

[State 4100, Anim]
type = changeanim
trigger1 = anim = 4100
trigger1 = time = 43
value = 4101

[State 4100, Type]
type = statetypeset
trigger1 = anim != 4101
statetype = S
physics = S

[State 4100, Type]
type = statetypeset
trigger1 = anim = 4101
statetype = A
physics = N

[State 4100, Push]
type = playerpush
trigger1 = anim = 4101
trigger2 = movehit
trigger2 = numtarget
value = 0
ignorehitpause = 1

[State 4100, Sprpriority]
type = sprpriority
trigger1 = anim != 4100
value = -1

[State 4100, Teleport]
type = posadd
trigger1 = anim = 4101
trigger1 = animelem = 1
x = p2dist x - 10
y = p2dist y - 180

[State 4100, Sound]
type = playsnd
trigger1 = anim = 4101
trigger1 = animelem = 1
value = 5, 9
persistent = 0

[State 4100, Vel]
type = velset
trigger1 = anim = 4101
trigger1 = animelemtime(2) < 0
x = 0
y = 0

[State 4100, Accel]
type = veladd
trigger1 = anim = 4101
trigger1 = animelemtime(2) >= 0
y = 0.5

[State 4100, Vel]
type = velset
trigger1 = anim = 4101
trigger1 = animelem = 2
y = 15

[State 4100, Hit when Close]
type = changeanim
triggerall = anim = 4101
triggerall = animelemtime(3) < 0
trigger1 = p2dist y < (p2, const(size.height) + 20)
trigger1 = animelemtime(2) > 2
trigger2 = pos y >= -32
trigger2 = animelemtime(1) > 0
value = 4101
elem = 3

[State 4100, Particles]
type = explod
trigger1 = anim = 4101
trigger1 = animelemtime(2) >= 0
vel = 0, -4
anim = 4111
sprpriority = -2
postype = p1
pos = 0, -60
random = 40, 20
facing = -1 + (random < 500) * 2
scale = 0.25, 0.25
ownpal = 1

[State 4100, Hit]
type = hitdef
trigger1 = anim = 4101
trigger1 = animelem = 3
attr = A, HA
damage = 420, 70
dizzypoints = 0
animtype = Hard
hitflag = MAF
guardflag = M
priority = 4, Hit
pausetime = 0, 0
guard.pausetime = 0, 30
sparkno = -1 + 0 * (map(sparkno) := 8014)
guard.sparkno = -1 + 0 * (map(guard.sparkno) := 8001)
sparkxy = -10 + 0 * (map(sparkx.min) := -10) * (map(sparkx.max) := 15), map(sparky) := -30
hitsound = s2, 9
hitsound.channel = 2
guardsound = s2, 0
guardsound.channel = 2
ground.type = High
air.type = High
ground.slidetime = 12
ground.hittime = 1 + 18
ground.velocity = -4.49, 0
ground.cornerpush.veloff = 0
guard.hittime = 1 + 16
guard.ctrltime = 1 + 16
guard.slidetime = 16
air.velocity = 0, 20
yaccel = 0.4850
guard.velocity = 0
guard.cornerpush.veloff = 0
getpower = 0, 0
givepower = 40, 40
envshake.time = 12
envshake.freq = 180
envshake.ampl = ifelse((gametime % 2), -2, 2)
fall = 1
fall.recover = 0
sprpriority = -1
ID = 4100
airguard.ctrltime = 1 + 16
airguard.velocity = ifelse(map(customcombo), -4, -8), -1.5
p1sprpriority = sprpriority
forcestand = 1
palfx.mul = 256, 256, 256
palfx.time = 1

[State 4100, P2 State]
type = targetstate
trigger1 = movehit = 1
trigger1 = numtarget(4100)
trigger1 = (target(4100), stateno = 5000) || (target(4100), stateno = 5010)
value = 1114100
ID = 4100
ignorehitpause = 1

[State 4100, P2 State]
type = targetstate
trigger1 = movehit = 1
trigger1 = numtarget(4100)
trigger1 = target(4100), stateno = 5020
value = 1114110
ID = 4100
ignorehitpause = 1

[State 4100, Cut FX]
type = explod
trigger1 = anim = 4101
trigger1 = animelemtime(3) >= 0
trigger1 = movehit = 1 && numtarget
trigger1 = (target, time = 0) && (target, movetype = H)
anim = 4107
sprpriority = 4
postype = p2
facing = -1
pos = 0, 0
ownpal = 1
ignorehitpause = 1
persistent = 0

[State 4100, Anim]
type = changeanim
trigger1 = anim = 4101
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = ifelse(movehit, 4102, 4103)

[State 4100, Stop]
type = posset
trigger1 = anim = [4102, 4103]
y = 0

[State 4100, Stop]
type = velset
trigger1 = anim = [4102, 4103]
y = 0

[State 4100, Shake]
type = envshake
trigger1 = animelem = 1
trigger1 = anim = 4102 || anim = 4103
time = ifelse((anim = 4102), 30, 15)
freq = 180
ampl = 3

[State 4100, Sound]
type = playsnd
trigger1 = anim = 4102
trigger1 = animelem = 1
value = 5, 7

[State 4100, fire]
type = explod
trigger1 = anim = 4102
trigger1 = animelem = 1
anim = 4105
sprpriority = 4
postype = p1
pos = 0, 0
ownpal = 1

[State 4100, Sound]
type = playsnd
trigger1 = anim = 4103
trigger1 = animelem = 1
value = 5, 10

[State 4100, fire]
type = explod
trigger1 = anim = 4103
trigger1 = animelem = 1
anim = 4106
sprpriority = 4
postype = p1
pos = 0, 0
ownpal = 1

[State 4100, Dust]
type = explod
trigger1 = animelem = 1
trigger1 = anim = 4102 || anim = 4103
anim = 7102
ID = 7102
sprpriority = -2
postype = p1
pos = 0, 0
ownpal = 1
scale = 0.5, 0.5
ignorehitpause = 1
pausemovetime = -1
supermovetime = -1

[State 4100, Dust]
type = explod
trigger1 = anim = 4102
trigger1 = animelemtime(1) = 13
anim = 7107
ID = 7107
sprpriority = 5
postype = p1
pos = 0, 0
ownpal = 1

[State 4100, particles]
type = explod
trigger1 = anim = 4102
trigger1 = animelemtime(1) >= 5 && animelemtime(1) < 17
vel = ceil(5 + random / 100), ceil(1 + random / 500)
accel = -0.4, -0.75
anim = 4108
sprpriority = 3
postype = p1
pos = 2, -40
random = 60, 60
facing = -1 + (random < 500) * 2
ownpal = 1
scale = 0.5, 0.1

[State 4100, particles]
type = explod
trigger1 = anim = 4102
trigger1 = animelemtime(1) >= 3 && animelemtime(1) < 15
vel = -ceil(5 + random / 100), ceil(1 + random / 500)
accel = 0.4, -0.75
anim = 4108
sprpriority = 3
postype = p1
pos = 2, -40
random = 60, 60
facing = -1 + (random < 500) * 2
ownpal = 1
scale = 0.5, 0.1

[State 4100, Sound]
type = playsnd
trigger1 = anim = 4102
trigger1 = animelem = 1
value = 4, 11
channel = 0

[State Idle]
type = statetypeset
trigger1 = anim = 4102 || anim = 4103
movetype = I

[State 4100, End]
type = changestate
trigger1 = winko
trigger1 = anim = 4102
trigger1 = animelemtime(4) >= 0 && animelemtime(5) < 0
value = 4190

[State 4100, End]
type = changestate
trigger1 = !animtime
trigger1 = anim = [4102, 4103]
value = 0
ctrl = 1


;----- TARGET STANDING -----
[Statedef 1114100]
type = S
physics = C
movetype = H
ctrl = 0
velset = 0, 0
sprpriority = 2

[State 1114100, NHB]
type = nothitby
trigger1 = 1
time = 1
value = SCA

[State 1114100, Anim]
type = changeanim
trigger1 = !time
trigger1 = selfanimexist(5950)
value = 5950

[State 1114100, Anim]
type = changeanim2
trigger1 = !time
trigger1 = !selfanimexist(5950)
value = 1114100

[State 1114100, Stop]
type = posset
trigger1 = 1
y = 0

[State 1114100, Dust]
type = explod
trigger1 = anim = 1114100 && animelem = 7
trigger2 = anim = 5950 && animtime = -4
anim = F 60
postype = p1
pos = 0, 0
ownpal = 1
sprpriority = -10

[State 1114100, Sound]
type = playsnd
trigger1 = anim = 1114100 && animelem = 7
trigger2 = anim = 5950 && animtime = -4
value = F7, 0

[State 1114100, Type]
type = statetypeset
trigger1 = time = 60
statetype = L

[State 1114100, Anim]
type = changeanim
trigger1 = time >= 110 && selfanimexist(5111)
value = 5111

[State 1114100, End]
type = selfstate
trigger1 = time >= 110
value = ifelse(alive, 5120, 5150)


;----- TARGET MID-AIR -----
[Statedef 1114110]
type = A
physics = N
movetype = H
ctrl = 0
velset = gethitvar(xvel), gethitvar(yvel)
sprpriority = 2

[State 1114110, NHB]
type = nothitby
trigger1 = 1
time = 1
value = SCA

[State 1114110, Anim]
type = changeanim2
trigger1 = !time
value = 1114110

[State 1114110, Accel]
type = veladd
trigger1 = animelemtime(5) < 0
y = 0.4850;yaccel

[State 1114110, Stop]
type = posset
trigger1 = pos y > 0
y = 0

[State 1114110, Stop]
type = velset
trigger1 = pos y >= 0
y = 0

[State 1114110, Type]
type = statetypeset
trigger1 = pos y >= 0
statetype = L
physics = C

[State 1114110, Anim]
type = changeanim2
trigger1 = pos y >= 0
value = 1114110
elem = 5
persistent = 0

[State 1114110, Dust]
type = explod
trigger1 = animelem = 5
anim = F 62
postype = p1
pos = 0, 0
ownpal = 1
sprpriority = 10

[State 1114110, Sound]
type = playsnd
trigger1 = animelem = 5
value = F7, 2

[State 1114110, End]
type = selfstate
trigger1 = animelemtime(7) >= 110
value = ifelse(alive, 5120, 5150)


;======================<KONGOU KOKURETSU ZAN>=============================
[Statedef 4200]
type = S
physics = S
movetype = A
anim = 4200
ctrl = 0
velset = 0, 0
sprpriority = -1
facep2 = 1
poweradd = -2000 + 0 * (map(superlevel) := 2)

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

[State 4200, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 4200, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 4200, Sound]
type = playsnd
trigger1 = time = 3
value = 3, 5
channel = 0

[State 4200, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7510
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-18 * const(size.xscale)), ceil(-126 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 4200, Super Pause]
type = superpause
trigger1 = time = 3
time = 43
movetime = 43
anim = ifelse(map(cfg_superfx), -1, 101)
pos = ceil(-18 * const(size.xscale)), ceil(-126 * const(size.yscale))
sound = s0, 8510
p2defmul = 1
darken = !map(cfg_superfx)

[State 4200, NHB]
type = nothitby
trigger1 = animelemtime(16) < 0
time = 1
value = SCA

[State 4200, Push]
type = playerpush
trigger1 = animelemtime(17) < 0
value = 0
ignorehitpause = 1

[State 4200, Aura]
type = helper
trigger1 = animelem = 4
helpertype = normal
stateno = 4203
ID = 4203
name = "KKZ Aura"
postype = p1
ownpal = 1
supermovetime = cond(numenemy, (p2, pausetime), 60)

[State 4200, Shake]
type = envshake
trigger1 = animelemtime(15) >= 0 && animelemtime(15) <= 30
trigger1 = !(animelemtime(15) % 4)
time = 4
freq = 180
ampl = 6 - ceil(animelemtime(15) * 0.167)

[State 4200, Sound]
type = playsnd
trigger1 = animelem = 12
value = 4, 6
channel = 0

[State 4200, Sound]
type = playsnd
trigger1 = animelem = 15
value = 5, 15

[State 4200, KKZ]
type = helper
trigger1 = animelem = 15
helpertype = normal
stateno = 4205
ID = 4205
name = "KKZ Center"
postype = p1
pos = -8, 16
ownpal = 1

[State 4200, KKZ]
type = helper
trigger1 = animelemtime(15) = 12
helpertype = normal
stateno = 4206
ID = 4206
name = "KKZ Side"
postype = p1
facing = 1
pos = 0, 0
ownpal = 1

[State 4200, KKZ]
type = helper
trigger1 = animelemtime(15) = 12
helpertype = normal
stateno = 4206
ID = 4206
name = "KKZ Side"
postype = p1
facing = -1
pos = 0, 0
ownpal = 1

[State 4200, shockwave3]
type = explod
trigger1 = animelemtime(15) = 12
anim = 4207
ID = 4207
postype = p1
sprpriority = -3
ownpal = 1

[State 4200, shockwave4]
type = explod
trigger1 = animelemtime(15) = 12
anim = 4207
ID = 4207
postype = p1
sprpriority = -3
ownpal = 1

[State 4200, Dust]
type = helper
trigger1 = animelemtime(15) = 1
helpertype = normal
stateno = 4210
ID = 4210
name = "Purple Dust"
postype = p1
pos = -8, 0
ownpal = 1

[State 4200, imageoff]
type = afterimagetime
trigger1 = animelemtime(17) >= 0
time = 0

[State Idle]
type = statetypeset
trigger1 = animelem = 17
movetype = I

[State 4200, End]
type = changestate
trigger1 = !animtime
value = 0
ctrl = 1


;======================<TENSHOU KAIREKI JIN>=============================
[Statedef 4300]
type = S
physics = S
movetype = A
anim = 4300
ctrl = 0
velset = 0, 0
sprpriority = 2
facep2 = 1
poweradd = -2000 + 0 * (map(superlevel) := 2)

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

[State 4300, Custom Combo End]; currently unused
type = palfx
trigger1 = !time
trigger1 = map(customcombo) > 0
trigger1 = (map(customcombo) := 0) || (map(juggle) := 0) || 1
time = 1

[State 4300, Erase Inputs]
type = mapset
map = "erase_super"
trigger1 = !AIlevel
trigger1 = time <= 0
value = 1
ignorehitpause = 1
persistent = 0

[State 4300, Sound]
type = playsnd
trigger1 = time = 3
value = 4, 4
channel = 0

[State 4300, Super Pause FX]
type = helper
trigger1 = map(cfg_superfx)
trigger1 = time = 3
helpertype = normal
stateno = 7510
ID = 7500
name = "Superpause FX"
postype = p1
pos = ceil(-17 * const(size.xscale)), ceil(-5 * const(size.yscale))
supermovetime = 255
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 4300, Super Pause]
type = superpause
trigger1 = time = 3
time = 43
movetime = 43
anim = ifelse(map(cfg_superfx), -1, 101)
pos = ceil(-17 * const(size.xscale)), ceil(-5 * const(size.yscale))
sound = s0, 8510
p2defmul = 1
darken = !map(cfg_superfx)

[State 4300, NHB]
type = nothitby
trigger1 = animelemtime(7) < 0
time = 1
value = SCA
ignorehitpause = 1

[State 4300, Push]
type = playerpush
trigger1 = animelemtime(6) >= 0
trigger1 = animelemtime(7) < 0
value = 0

[State 4300, Sound]
type = playsnd
trigger1 = animelem = 6
value = 3, 7
channel = 0

[State 4300, Vel]
type = posadd
trigger1 = animelemtime(6) = 1
x = 0
y = -180

[State 4300, Blur]
type = explod
trigger1 = animelemtime(6) >= 0
trigger1 = animelemtime(7) = -7
anim = 4303
ID = 4303
sprpriority = 3
postype = p1
pos = 0, 0
bindtime = 1
removeongethit = 1
ownpal = 1

[State 4300, Particles]
type = explod
trigger1 = animelemtime(6) >= 1
trigger1 = animelemtime(7) < 0
vel = 0, -4
anim = 4111
sprpriority = -2
postype = p1
pos = 15, abs(pos y / 2)
random = 80, abs(pos y)
facing = -1 + (random < 500) * 2
scale = 0.25, 0.25
ownpal = 1

[State 4300, Vel]
type = velset
trigger1 = animelem = 7
x = 0
y = -2

[State 4300, Sound]
type = playsnd
trigger1 = animelem = 6
value = 5, 18

[State 4300, FX]
type = helper
trigger1 = animelem = 6
helpertype = normal
stateno = 4305
ID = 4305
name = "Tenshou Kaireki Jin"
postype = p1
pos = 40, -ceil(pos y)
supermovetime = cond(numenemy, (p2, pausetime), 60)
size.xscale = 1
size.yscale = 1
ownpal = 1

[State 4300, Dust]
type = explod
trigger1 = animelem = 6
anim = 7106
sprpriority = 3
postype = p1
pos = 0, -ceil(pos y)
facing = 1
ownpal = 1

[State 4300, Type]
type = statetypeset
trigger1 = animelem = 6
statetype = A
physics = N

[State 4300, Type]
type = veladd
trigger1 = animelemtime(8) >= 0
y = 0.5

[State Idle]
type = statetypeset
trigger1 = animelem = 8
movetype = I

[State Land]
type = changestate
trigger1 = statetype = A
trigger1 = vel y > 0
trigger1 = pos y > -vel y
value = 1259
