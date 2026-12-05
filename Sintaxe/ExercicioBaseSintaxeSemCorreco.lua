local generoAtual = "Jazz"
local generoAceito = "Jazz"
local jaTocada = false

if generoAtual == generoAceito then
    jaTocada = true
else
    jaTocada = false
end

if generoAtual == generoAceito and jaTocada then
    print("Faixa aprovada: " .. generoAtual)
else
    print("Faixa nao aprovada: " .. generoAtual .. "diferente de " .. generoAceito)
end
