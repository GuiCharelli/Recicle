-- ESCOLHAS DA PARTIDA
-- Armazena os índices dos personagens escolhidos por cada jogador
-- e persiste essa informação em arquivo para a próxima sessão.
-- Lido pelo módulo de jogo para saber qual sprite exibir.


local EscolhasPartida = {}

local ARQUIVO = "personagens_escolha.txt"  -- arquivo de save dentro da pasta DevDuel
local TOTAL   = 12                          -- quantidade máxima de personagens

-- Índices padrão ao iniciar o jogo pela primeira vez
EscolhasPartida.p1 = 1
EscolhasPartida.p2 = 2


-- limita: garante que o id fique sempre entre 1 e TOTAL
-- Protege contra valores inválidos lidos do arquivo ou passados

local function limita(id)
    id = tonumber(id) or 1
    if id < 1     then return 1     end
    if id > TOTAL then return TOTAL end
    return id
end


-- obterP1 / obterP2: retornam o índice do personagem escolhido

function EscolhasPartida.obterP1()
    return EscolhasPartida.p1
end

function EscolhasPartida.obterP2()
    return EscolhasPartida.p2
end


-- definirP1 / definirP2: definem o personagem e salvam no arquivo

function EscolhasPartida.definirP1(id)
    EscolhasPartida.p1 = limita(id)
    EscolhasPartida.persistir()
end

function EscolhasPartida.definirP2(id)
    EscolhasPartida.p2 = limita(id)
    EscolhasPartida.persistir()
end


-- definirAmbos: define os dois de uma vez e salva

function EscolhasPartida.definirAmbos(id1, id2)
    EscolhasPartida.p1 = limita(id1)
    EscolhasPartida.p2 = limita(id2)
    EscolhasPartida.persistir()
end


-- carregar: lê o arquivo de save e restaura as escolhas anteriores
-- Chamado em love.load() antes de iniciar qualquer tela

function EscolhasPartida.carregar()
    if not love.filesystem.getInfo(ARQUIVO) then return end  -- arquivo não existe ainda

    local s = love.filesystem.read(ARQUIVO)
    if not s or s == "" then return end

    -- Lê linha por linha: linha 1 = P1, linha 2 = P2
    local linhas = {}
    for line in s:gmatch("[^\r\n]+") do
        linhas[#linhas + 1] = line
    end

    if linhas[1] then EscolhasPartida.p1 = limita(linhas[1]) end
    if linhas[2] then EscolhasPartida.p2 = limita(linhas[2]) end
end


-- persistir: salva as escolhas atuais no arquivo
-- Chamado automaticamente por definirP1, definirP2 e definirAmbos

function EscolhasPartida.persistir()
    love.filesystem.write(ARQUIVO, string.format("%d\n%d", EscolhasPartida.p1, EscolhasPartida.p2))
end

return EscolhasPartida