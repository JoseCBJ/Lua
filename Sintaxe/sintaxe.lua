local generoAlvo = "Rock"
local generoMusica = "Rock"
local duracaoSegundos = 215
local faixaValida = false

if generoMusica == generoAlvo and duracaoSegundos >= 60 then
    faixaValida = true
elseif generoMusica ~= generoAlvo then
    faixaValida = false
end

if faixaValida then
    print("Faixa aprovada: " .. generoMusica .. " (" .. duracaoSegundos .. "s)")
else
    print("Faixa ignorada. Status: " .. tostring(faixaValida))
end