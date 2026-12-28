-- written by pulp-fight-story.py
local issues = {
	{mode = "issue1pt", number = "Nº 1", title = "A Lição", headline = "REPÓRTER DEMITIDA POR MENTIR!", colour = {150, 30, 25}, p1 = "Dalva", p2 = "King", stage = "stages/STREET_BRAWL.def", ai = 2},
	{mode = "issue2pt", number = "Nº 2", title = "O Marinheiro", headline = "ESTRANHO NO CAIS!", colour = {24, 58, 92}, p1 = "Dalva", p2 = "ryu/normalryu.def", stage = "stages/pulp-dawn.def", ai = 3, film = "data/story/kata-dawn.def"},
	{mode = "issue3pt", number = "Nº 3", title = "A Estrela da Tarde", headline = "QUEM É ESTRELA VÉSPER?", colour = {52, 34, 84}, p1 = "Dalva", p2 = "Estela/Estela.def", stage = "stages/estela-roof.def", ai = 3},
}
assert(loadFile('data/story/shelf.lua'))()(issues, "HISTÓRIA", "Esquerda / Direita: escolher      Enter: abrir      Esc: voltar")
