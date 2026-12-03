function descriptor()
    return {
        title = "Filtro Musical",
        version = "1.0",
        author = "José Carlos",
        shortdesc = "Sorteia faixas por prioridade de gênero",
        capabilities = { "input-listener" }
    }
end

function activate()
    vlc.msg.err("[Filtro Musical] Extensao não ativada, playlist nao carregada")
end

function deactivate()
    vlc.msg.info("[Randomizer] Extensão encerrada.")
end

function input_changed()
    vlc.msg.dbg("[Randomizer] Mudança de faixa detectada pelo VLC.")
end
