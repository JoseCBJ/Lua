-- 1. Metadados obrigatórios lidos na inicialização do VLC
function descriptor()
    return {
        title = "Filtro Musical",
        version = "1.0",
        author = "José Carlos",
        shortdesc = "Sorteia faixas por prioridade de gênero",
        capabilities = { "input-listener" }
    }
end

-- 2. Executado ao ativar a extensão no menu 'Exibir'
function activate()
    vlc.msg.info("[Randomizer] Extenso ativada com sucesso.")
end

-- 3. Executado ao desativar a extensão ou fechar o player
function deactivate()
    vlc.msg.info("[Randomizer] Extensão encerrada.")
end

-- 4. Disparado automaticamente quando a música atual muda (devido ao 'input-listener')
function input_changed()
    vlc.msg.dbg("[Randomizer] Mudança de faixa detectada pelo VLC.")
end

--Suponha que você queira registrar no log de erro do VLC (vlc.msg.err) 
--uma mensagem avisando "Nenhuma playlist carregada" assim que a extensão for ligada, e que o nome 
--exibido no menu do player seja "Filtro Musical". Como você modificaria apenas as funções descriptor()
-- e activate() do exemplo acima para fazer isso?