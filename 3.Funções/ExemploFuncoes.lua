-- Inicializa o gerador de números aleatórios com o relógio do sistema
math.randomseed(os.time())

-- Função local que recebe a lista e o filtro, retornando apenas os candidatos válidos
local function filtrarPorGenero(listaMusicas, generoDesejado)
    local candidatas = {}
    for _, faixa in ipairs(listaMusicas) do
        if faixa.genero == generoDesejado then
            table.insert(candidatas, faixa)
        end
    end
    return candidatas
end

-- Função que sorteia uma faixa e retorna DOIS valores: a faixa e o índice sorteado
local function sortearFaixa(candidatas)
    if #candidatas == 0 then
        return nil, nil
    end
    local indiceSorteado = math.random(1, #candidatas)
    return candidatas[indiceSorteado], indiceSorteado
end

-- Execução de teste
local acervo = {
    { titulo = "Aquarela",      genero = "MPB" },
    { titulo = "Construcao",    genero = "MPB" },
    { titulo = "Enter Sandman", genero = "Metal" }
}

local mpb = filtrarPorGenero(acervo, "MPB")
local escolhida, pos = sortearFaixa(mpb)

if escolhida then
    print("Tocando agora (" .. pos .. "): " .. escolhida.titulo)
end
