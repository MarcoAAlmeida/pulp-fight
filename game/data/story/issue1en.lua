-- issue1en: written by pulp-fight-story.py
local dir = 'data/story/issue1en-'
if launchStoryboard(dir .. 'cover.def') and esc() then setMatchNo(-1) return end
while true do
	local ok = launchFight{
		p1char = {'Dalva'}, p1pal = 1, p1numchars = 1, p1teammode = 'single', p1rounds = 1,
		p2char = {'King'}, p2pal = 1, p2numchars = 1, p2teammode = 'single', p2rounds = 1,
		stage = 'stages/STREET_BRAWL.def', ai = 2,
		continue = false, vsscreen = false, victoryscreen = false, winscreen = false,
	}
	if not ok then break end
	if getWinnerTeam() == 1 then
		launchStoryboard(dir .. 'win.def')
		break
	end
	launchStoryboard(dir .. 'lose.def')
end
setMatchNo(-1)
