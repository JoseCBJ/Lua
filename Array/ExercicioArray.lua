local playlist = {
    { id = 101, titulo = "Take Five",         genero = "Jazz", duraco = 160 },
    { id = 102, titulo = "Bohemian Rhapsody", genero = "Rock", duraco = 130 },
    { id = 103, titulo = "So What",           genero = "Jazz", duraco = 250 }
}

local generoAlvo = "Jazz"
local faixasFiltradas = {}
local faixasCurtas = 180
local curtas = {}

for indice, faixa in ipairs(playlist) do
    if faixa.genero == generoAlvo then
        table.insert(faixasFiltradas, faixa)
    end
end

for indice, faixaDois in ipairs(playlist) do
    if faixaDois.duraco < faixasCurtas then
        table.insert(curtas, faixaDois)
    end
end

print("Total encontrado: " .. #faixasFiltradas)
print("Primeira faixa filtrada: " .. faixasFiltradas[1].titulo)
print("Numero de faixas curtas: " .. #curtas)
print("Primeira faixa curta: " .. curtas[1].titulo)
