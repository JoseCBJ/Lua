--Suponha que você queira adicionar um segundo botão na Linha 4 da janela (ocupando as mesmas 2 colunas: 1, 4, 2, 1) com o texto
--"Atualizar Playlist" que chame uma função local chamada aoClicarAtualizar (que apenas escreve "Playlist recarregada" via vlc.msg.info).
-- Como você escreveria essa local function aoClicarAtualizar() e a chamada dlg:add_button(...) dentro de criarInterface()?

local dlg = nil
local dropdownCategoria = nil

local function aoClicarSortear()
    if not dropdownCategoria then return end

    local idEscolhido = dropdownCategoria:get_value()
    local categoria = "favoritas"

    if idEscolhido == 2 then
        categoria = "secundarias"
    elseif idEscolhido == 3 then
        categoria = "terciarias"
    end

    vlc.msg.info("[Filtro Musical] Categoria selecionada: " .. categoria)
end

local function aoClicarAtualizar()
    vlc.msg.info("Playlist recarregada.")
end

local function criarInterface()
    dlg = vlc.dialog("Filtro Musical por Prioridade")

    dlg:add_label("Selecione o grupo de gêneros:", 1, 1, 2, 1)

    dropdownCategoria = dlg:add_dropdown(1, 2, 2, 1)
    dropdownCategoria:add_value("Favoritas", 1)
    dropdownCategoria:add_value("Secundárias", 2)
    dropdownCategoria:add_value("Terciárias", 3)

    dlg:add_button("Sortear Próxima Faixa", aoClicarSortear, 1, 3, 2, 1)
    dlg:add_button("Atualizar Playlist", aoClicarAtualizar, 1, 4, 2, 1)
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

function close()
    vlc.deactivate()
end
