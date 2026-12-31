-- Uniforms in the menus. A palette can't change a full-colour drawing, so a fighter such as Ryo has
-- each uniform as drawings of their own: palette 2 plays his move + 20000, palette 3 his move + 30000
-- (written into Ryo.air by boterie's ryo-uniforms.py, loaded by main.lua). This shows that move
-- wherever a menu gives a fighter a palette. Fighters without such moves are not affected.
local getData, prepare, setPalette = animGetPreloadedCharData, animPrepare, animSetColorPalette
local animGet, selectReset = start.f_animGet, start.f_selectReset

local wear = 1  -- the palette of the animation being made
local made = {} -- how each animation was made, to make it again in another uniform

local function hasUniforms(ref, move)
	return move ~= nil and move >= 0 and getData(ref, move + 2 * main.uniformMoves, -1) ~= nil
end

function animGetPreloadedCharData(ref, move, number, loop)
	if wear > 1 and number == -1 then
		local a = getData(ref, move + wear * main.uniformMoves, -1, loop)
		if a then return a end
	end
	return getData(ref, move, number, loop)
end

local function make(how, pal, from)
	wear = pal
	local a = animGet(how.ref, how.side, how.member, how.params, how.velParams, how.loop, from)
	wear = 1
	if a and hasUniforms(how.ref, how.params.anim) then
		how.pal = pal
		made[a] = how
	end
	return a
end

function start.f_animGet(ref, side, member, params, velParams, loop, srcAnim)
	if not ref then return nil end
	local sel = params.applypal and start.p[side].t_selected[member]
	local pal = sel and sel.ref == ref and sel.pal or 1
	return make({ref = ref, side = side, member = member, params = params, velParams = velParams, loop = loop}, pal, srcAnim)
end

-- Both of these return another animation, which must remember how it was made.
function animPrepare(a, ref)
	local b = prepare(a, ref)
	made[b] = made[a]
	return b
end

function animSetColorPalette(a, pal)
	local how = made[a]
	if how and how.pal ~= pal then
		made[a] = nil
		-- a copy, so two players with the same uniform don't share one animation
		a = animPrepare(make({ref = how.ref, side = how.side, member = how.member, params = how.params, velParams = how.velParams, loop = how.loop}, pal, a), how.ref)
	end
	local b = setPalette(a, pal)
	made[b] = made[a]
	return b
end

function start.f_selectReset(...)
	made = {}
	return selectReset(...)
end
