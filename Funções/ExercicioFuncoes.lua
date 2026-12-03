--Como você escreveria uma local function chamada
--contarPorGenero que receba dois parâmetros
--(lista e generoAlvo), percorra a tabela contando quantas
--faixas possuem aquele gênero e retorne esse número total?

math.randomseed(os.time())

local function filtroPorGenero(ListaMusicas, generoDesejado)
    local canditatas = {}
    for _, faixa in ipairs(ListaMusicas) do
        if faixa.genero == generoDesejado then
            table.insert(canditatas, faixa)
        end
    end
    return canditatas
end

local function sortearFaixa(canditadas)
    if #canditadas == 0 then
        return nil, nil
    end
    local indiceSorteado = math.random(1, #canditadas)
    return canditadas[indiceSorteado], indiceSorteado
end

local function contarGenero(lista, generoAlvo)
    local totalCandidatas = filtroPorGenero(lista, generoAlvo)
    return #totalCandidatas
    -- ou return #filtroPorGenero(lista, generoAlvo)
end

--Main
local acervo = {
    { titulo = "Aquarela",      genero = "MPB" },
    { titulo = "Construcao",    genero = "MPB" },
    { titulo = "Enter SandMan", genero = "Metal" }
}

local mpb = filtroPorGenero(acervo, "MPB")
local escolhida, pos = sortearFaixa(mpb)
local totalMusicas = contarGenero(acervo, "MPB")

if escolhida then
    print("Tocando agora (" .. pos .. "): " .. escolhida.titulo)
    print("Existem " .. totalMusicas .. " do genero " .. escolhida.genero)
end
