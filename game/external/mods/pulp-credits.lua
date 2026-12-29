-- CREDITS in the main menu: the screen that also closes arcade mode.
-- scripts/pulp.py writes it from roster.toml (data/ikemen1/credits.def).
main.t_itemname['credits'] = function(t, item)
	hook.run("main.t_itemname", t, item)
	return function()
		main.f_storyboard(motif.end_credits.storyboard)
		fadeInInit(motif[main.group].fadein.FadeData)
		playBgm({source = "motif.title", interrupt = true})
	end
end
