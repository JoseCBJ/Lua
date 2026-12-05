local dlg = nil
local dropdownSFilter = nil
local filaAtual = {}
local indiceAtual = 1
local modoCustomAtivo = false
local trocandoFaixa = false

function descriptor()
    return {
        title = "Filter Person",
        version = "1.0",
        author = "PandaSC",
        shortdesc = "Fila por preferencia",
        capabilities = { "input-listener" }
    }
end

local function shuffleList(lista)
    for i = #lista, 2, -1 do
        local j = math.random(1, i)
        lista[i], lista[j] = lista[j], lista[i]
    end
end

local function prioriteFill()
    local genreMaps = {
        ["favorita"] = "favorita",
        ["secundaria"] = "secundaria",
        ["terciaria"] = "terciaria"
    }

    local raiz = vlc.playlist.get("playlist", false)

    if not raiz or not raiz.children or #raiz.children == 0 then
        vlc.msg.warn(descriptor().title .. " esta vazia")
        return {}
    end

    local grupos = {
        favorita = {},
        secundaria = {},
        terciaria = {}
    }

    for _, faixa in ipairs(raiz.children) do
        local generoFaixa = (faixa.meta and faixa.meta.genre and string.lower(faixa.meta.genre)) or nil
        local categorie = genreMaps[generoFaixa] or "terciaria"
        table.insert(grupos[categorie], faixa.id)
    end

    shuffleList(grupos.favorita)
    shuffleList(grupos.secundaria)
    shuffleList(grupos.terciaria)

    local finalFill = {}
    for _, id in ipairs(grupos.favorita) do table.insert(finalFill, id) end
    for _, id in ipairs(grupos.secundaria) do table.insert(finalFill, id) end
    for _, id in ipairs(grupos.terciaria) do table.insert(finalFill, id) end

    return finalFill
end

local function aplicarFiltro()
    if not dropdownSFilter then return end

    local escolha = dropdownSFilter:get_value()

    if escolha == 1 then
        modoCustomAtivo = true
        vlc.playlist.random("off")
        filaAtual = prioriteFill()
        indiceAtual = 1

        if #filaAtual > 0 then
            trocandoFaixa = true
            vlc.playlist["goto"](filaAtual[indiceAtual])
            trocandoFaixa = false
        end
    else
        modoCustomAtivo = false
        filaAtual = {}
        vlc.playlist.random("on")
    end
end

local function interfacePerson()
    dlg = vlc.dialog("Filter Person by PandaSC")
    dlg:add_label("Selecione a filtragem:", 1, 1, 2, 1)

    dropdownSFilter = dlg:add_dropdown(1, 2, 2, 1)
    dropdownSFilter:add_value("Custom", 1)
    dropdownSFilter:add_value("Padrao", 2)

    dlg:add_button("Aplicar", aplicarFiltro, 1, 3, 2, 1)
end

function activate()
    math.randomseed(os.time())
    interfacePerson()
end

function input_changed()
    if not modoCustomAtivo or trocandoFaixa or #filaAtual == 0 then
        return
    end

    local idTocando = vlc.playlist.current()

    if idTocando ~= filaAtual[indiceAtual] then
        indiceAtual = indiceAtual + 1

        if indiceAtual <= #filaAtual then
            trocandoFaixa = true
            vlc.playlist["goto"](filaAtual[indiceAtual])
            trocandoFaixa = false
        else
            modoCustomAtivo = false
            vlc.msg.info("[Filter Person] Fim da fila personalizada.")
        end
    end
end

function deactivate()
    modoCustomAtivo = false
    if dlg then
        dlg:delete()
        dlg = nil
    end
end
