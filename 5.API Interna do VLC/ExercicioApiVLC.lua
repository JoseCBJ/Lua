local function mapearPlaylistVLC()
    --Usando a estrutura do exemplo acima, imagine que você já tenha a lista musicas 
    --preenchida pelo mapearPlaylistVLC() dentro de activate(). Como você escreveria um pequeno 
    --trecho de código para percorrer musicas com ipairs e, caso encontre alguma faixa com genero == 
    --"Rock", chamar vlc.playlist.goto(faixa.id) e encerrar o loop imediatamente com break?
    
    -- Obtém a estrutura da playlist atual do VLC
    local raiz = vlc.playlist.get("playlist", false)
    
    -- Guarda de segurança: verifica se a playlist existe e possui filhos
    if not raiz or not raiz.children or #raiz.children == 0 then
        vlc.msg.warn("[Filtro Musical] A playlist está vazia.")
        return {}
    end

    local acervoMapeado = {}

    for _, item in ipairs(raiz.children) do
        -- Extrai o gênero com fallback para "Desconhecido" caso 'meta' ou 'genre' seja nil
        local generoFaixa = "Desconhecido"
        if item.meta and item.meta.genre then
            generoFaixa = item.meta.genre
        end

        table.insert(acervoMapeado, {
            id = item.id,
            titulo = item.name,
            genero = generoFaixa
        })
    end

    return acervoMapeado
end

function activate()
    -- Desativa o shuffle nativo do VLC para assumirmos o controle
    vlc.playlist.random("off")
    
    local musicas = mapearPlaylistVLC()

    for _, faixa in ipairs(musicas) do
        if faixa.genero == "Rock" then
            vlc.playlist["goto"](faixa.id)
            break
        end
    end
    
    vlc.msg.info("[Filtro Musical] Total de faixas mapeadas: " .. #musicas)
    
    -- Se houver pelo menos uma faixa, manda o VLC tocar a primeira pelo seu ID interno
    if #musicas > 0 then
        vlc.playlist.goto(musicas[1].id)
    end

    --for _, faixas in ipairs(musicas) do
    --    if faixas.genero == "Rock" then
    --        vlc.playlist.goto(faixas.id)
    --        break
    --    end
    --end
end