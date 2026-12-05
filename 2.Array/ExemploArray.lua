-- Lista (array) contendo tabelas associativas (objetos)
local playlist = {
    { id = 101, titulo = "Take Five", genero = "Jazz" },
    { id = 102, titulo = "Bohemian Rhapsody", genero = "Rock" },
    { id = 103, titulo = "So What", genero = "Jazz" }
}

local generoAlvo = "Jazz"
local faixasFiltradas = {}

-- 'ipairs' garante a leitura sequencial do índice 1 até #playlist
for indice, faixa in ipairs(playlist) do --no foreach ele automaticamente cria o local
    if faixa.genero == generoAlvo then
        table.insert(faixasFiltradas, faixa)
    end
end

print("Total encontrado: " .. #faixasFiltradas)
print("Primeira faixa filtrada: " .. faixasFiltradas[1].titulo)