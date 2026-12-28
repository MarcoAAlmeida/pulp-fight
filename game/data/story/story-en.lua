-- written by pulp-fight-story.py
local issues = {
	{mode = "issue1en", number = "No. 1", title = "The Lesson", headline = "REPORTER FIRED FOR LYING!", colour = {150, 30, 25}, p1 = "Dalva", p2 = "King", stage = "stages/STREET_BRAWL.def", ai = 2},
	{mode = "issue2en", number = "No. 2", title = "The Sailor", headline = "STRANGER ON THE DOCKS!", colour = {24, 58, 92}, p1 = "Dalva", p2 = "ryu/normalryu.def", stage = "stages/pulp-dawn.def", ai = 3, film = "data/story/kata-dawn.def"},
	{mode = "issue3en", number = "No. 3", title = "The Evening Star", headline = "WHO IS ESTRELA VÉSPER?", colour = {52, 34, 84}, p1 = "Dalva", p2 = "Estela/Estela.def", stage = "stages/estela-roof.def", ai = 3},
}
assert(loadFile('data/story/shelf.lua'))()(issues, "STORY", "Left / Right: choose      Enter: open      Esc: back")
