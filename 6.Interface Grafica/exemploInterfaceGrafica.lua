-- Variáveis locais no escopo do arquivo para serem acessadas pelos callbacks
local dlg = nil
local dropdownCategoria = nil

-- Função callback acionada ao clicar no botão
local function aoClicarSortear()
    if not dropdownCategoria then return end

    -- get_value() retorna o ID numérico definido no add_value()
    local idEscolhido = dropdownCategoria:get_value()
    local categoria = "favoritas"

    if idEscolhido == 2 then
        categoria = "secundarias"
    elseif idEscolhido == 3 then
        categoria = "terciarias"
    end

    vlc.msg.info("[Filtro Musical] Categoria selecionada: " .. categoria)
end

-- Monta os elementos visuais na grade (grid) da janela
local function criarInterface()
    dlg = vlc.dialog("Filtro Musical por Prioridade")

    -- Linha 1: Rótulo ocupando 2 colunas
    dlg:add_label("Selecione o grupo de gêneros:", 1, 1, 2, 1)

    -- Linha 2: Dropdown ocupando 2 colunas
    dropdownCategoria = dlg:add_dropdown(1, 2, 2, 1)
    dropdownCategoria:add_value("Favoritas", 1)
    dropdownCategoria:add_value("Secundárias", 2)
    dropdownCategoria:add_value("Terciárias", 3)

    -- Linha 3: Botão de ação ocupando 2 colunas
    dlg:add_button("Sortear Próxima Faixa", aoClicarSortear, 1, 3, 2, 1)
end

function activate()
    criarInterface()
end

function deactivate()
    if dlg then
        dlg:delete()
        dlg = nil
    end
end

-- Gancho chamado quando o usuário fecha a janela pelo botão 'X'
function close()
    vlc.deactivate()
end