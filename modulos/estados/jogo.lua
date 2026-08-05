-- TELA: JOGO (PARTIDA)
-- Núcleo do Dev Duel. Gerencia toda a lógica da partida:
--   Apresenta perguntas de TI embaralhadas
--   Recebe respostas dos dois jogadores via teclado
--   Contabiliza acertos e verifica a condição de vitória
--   Gerencia o sistema de DEBUFF (remover 1 acerto do adversário)
--   Gerencia o sistema de BUFF (ganhar 1 acerto extra)
--
-- Controles:
--   Jogador 1: A/W/D/S (opções A/B/C/D) | E = usar debuff | Q = usar buff
--   Jogador 2: ←/↑/→/↓ (opções A/B/C/D) | DirCtrl → = debuff | DirShift → = buff
--
-- RESPONSIVIDADE:
--   Toda a UI é calculada a partir da função getLayout(), que escala
--   todos os valores de referência (1920×1080) para a resolução real.
--   Fontes também são recalculadas por resolução via fontCache.


local LG = love.graphics
local LK = love.keyboard

local banco          = require("modulos.bancoPersonagens")
local escolhas       = require("modulos.escolhasPartida")
local gestor         = require("modulos.gestorEstados")
local BancoPerguntas = require("modulos.bancoPerguntas")
local insumos        = require("modulos.insumos")


-- CONSTANTES DA PARTIDA

local MAX_ACERTOS    = 15  -- acertos necessários para vencer a partida
local ACERTOS_DEBUFF = 3   -- a partir daqui o jogador ganha o debuff
local ACERTOS_BUFF   = 9   -- a partir daqui o jogador ganha o buff


-- ESTADO DA PERGUNTA ATUAL

local perguntaAtual  -- tabela com texto, opcoes, correta e explicacao
local opcoes        = {}  -- alternativas já embaralhadas e com letras
local indiceCorreto = 1   -- índice (1-4) da opção correta na rodada atual


-- PLACAR DA PARTIDA

local acertosP1 = 0
local acertosP2 = 0


-- ESTADO DE RESPOSTA DA RODADA ATUAL
-- Cada rodada espera ambos os jogadores responderem antes de avançar

local respondidoP1  = false
local respondidoP2  = false
local escolhaP1     = 0   -- índice (1-4) da opção escolhida pelo J1 (0 = ainda não respondeu)
local escolhaP2     = 0
local contabilizado = false  -- evita contar o mesmo acerto duas vezes

-- Sprites dos personagens carregados na partida
local spriteP1 = nil
local spriteP2 = nil

-- Imagens das setas do teclado (decoração do painel do J2)
local setas = {}


-- FILA DE PERGUNTAS
-- As perguntas do banco são embaralhadas no início da partida
-- e consumidas em sequência para evitar repetição

local filaPerguntas = {}
local indiceFila    = 1


-- SISTEMA DE DEBUFF
local debuffUsadoP1 = false
local debuffUsadoP2 = false
local debuffDispP1  = false
local debuffDispP2  = false
local avisoDebuff   = nil    -- nil | 1 | 2  (qual popup está aberto agora)


-- SISTEMA DE BUFF
local buffUsadoP1 = false
local buffUsadoP2 = false
local buffDispP1  = false
local buffDispP2  = false
local avisoBuff   = nil    -- nil | 1 | 2  (qual popup está aberto agora)

local EstadoJogo = {}


-- CACHE DE FONTES POR RESOLUÇÃO
-- Evita criar novas fontes a cada frame (operação cara).
-- Recria automaticamente quando a resolução muda.

local fontCache = {}
local fontCacheKey = ""

local function getFont(tamanhoRef)
    local e   = insumos.escala()
    local key = tostring(e)
    if fontCacheKey ~= key then
        fontCache    = {}
        fontCacheKey = key
    end
    if not fontCache[tamanhoRef] then
        fontCache[tamanhoRef] = LG.newFont(math.max(8, math.floor(tamanhoRef * e)))
    end
    return fontCache[tamanhoRef]
end


-- getLayout: calcula todas as dimensões e posições para o frame atual
-- Todos os valores são escalados a partir de uma referência 1920×1080.
-- Chamar a cada frame garante ajuste automático a qualquer resolução.

local function getLayout()
    local W  = LG.getWidth()
    local H  = LG.getHeight()
    local e  = insumos.escala()       -- escala uniforme
    local sx = W / 1920               -- escala horizontal (para posições x)
    local sy = H / 1080               -- escala vertical   (para posições y)

    local function sc(v) return math.floor(v * e)  end  -- escala uniforme
    local function px(v) return math.floor(v * sx) end  -- posição horizontal
    local function py(v) return math.floor(v * sy) end  -- posição vertical

    -- Painel de personagem/placar de cada jogador
    local cardW  = sc(150)
    local cardH  = sc(290)
    local panelY = py(500)
    local pad    = sc(10)
    local lblH   = sc(22)
    local chrSz  = sc(140)

    -- Caixa da pergunta (topo da tela)
    local qPad  = sc(20)
    local qW    = W - sc(240)
    local qX    = sc(120)
    local titH  = sc(70)   -- altura reservada para o título acima da caixa
    local qY    = sc(10) + titH
    local qH    = sc(160)

    -- Cruz de alternativas
    local boxW = sc(440)
    local boxH = sc(130)
    local armH = sc(150)
    local armW = sc(290)
    local cx   = W / 2

    local areaTop    = qY + qH
    local areaBottom = H - sc(80)
    local cy_mid     = areaTop + (areaBottom - areaTop) / 2

    local posicoes = {
        [1] = { x = cx - armW - boxW, y = cy_mid - boxH / 2 },
        [2] = { x = cx - boxW / 2,    y = cy_mid - armH - boxH },
        [3] = { x = cx + armW,        y = cy_mid - boxH / 2 },
        [4] = { x = cx - boxW / 2,    y = cy_mid + armH },
    }

    local centros = {
        [1] = { x = posicoes[1].x + boxW / 2, y = cy_mid },
        [2] = { x = cx,                         y = posicoes[2].y + boxH / 2 },
        [3] = { x = posicoes[3].x + boxW / 2, y = cy_mid },
        [4] = { x = cx,                         y = posicoes[4].y + boxH / 2 },
    }

    -- Legenda de cores (rodapé)
    local sqSz    = sc(22)
    local legFntSz = 16
    local spacing = sc(210)
    local legY    = H - sc(45)

    -- Popup de debuff/buff
    local bw = sc(700)
    local bh = sc(340)
    local bx = W / 2 - bw / 2
    local by = H / 2 - bh / 2

    return {
        W=W, H=H, e=e, sx=sx, sy=sy,
        cardW=cardW, cardH=cardH, panelY=panelY,
        pad=pad, lblH=lblH, chrSz=chrSz,
        cardX1 = sc(15),
        cardX2 = W - sc(15) - cardW,
        sc10=sc(10), titH=titH,
        qPad=qPad, qW=qW, qX=qX, qY=qY, qH=qH,
        boxW=boxW, boxH=boxH, armH=armH, armW=armW,
        cx=cx, cy_mid=cy_mid,
        posicoes=posicoes, centros=centros,
        iconeSize = sc(42),
        iconePad  = sc(14),
        sqSz=sqSz, legFntSz=legFntSz, spacing=spacing, legY=legY,
        popupW=bw, popupH=bh, popupX=bx, popupY=by,
    }
end


-- embaralha: embaralha uma tabela in-place usando Fisher-Yates
-- Faz duas passagens para garantir distribuição uniforme mesmo
-- com sementes de baixa resolução.

local function embaralha(t)
    for pass = 1, 2 do
        for i = #t, 2, -1 do
            local j = math.random(1, i)
            t[i], t[j] = t[j], t[i]
        end
    end
end


-- embaralhaAlternativas: recebe uma pergunta do banco e devolve
-- uma cópia com as opções em ordem aleatória.

local function embaralhaAlternativas(pergunta)
    local itens = {}
    for i, txt in ipairs(pergunta.opcoes) do
        itens[#itens + 1] = { texto = txt, eCorreta = (i == pergunta.correta) }
    end

    embaralha(itens)

    local novasOpcoes = {}
    local novaCorreta = 1

    for i, item in ipairs(itens) do
        local semPrefixo = item.texto:gsub("^%a%)%s*", "")
        novasOpcoes[i]   = semPrefixo
        if item.eCorreta then novaCorreta = i end
    end

    return {
        texto      = pergunta.texto,
        opcoes     = novasOpcoes,
        correta    = novaCorreta,
        explicacao = pergunta.explicacao,
    }
end


-- montaFila: busca todas as perguntas do banco e embaralha a ordem

local function montaFila()
    if not BancoPerguntas or not BancoPerguntas.getTodas then return end

    local todas    = BancoPerguntas.getTodas()
    filaPerguntas  = {}
    for _, p in ipairs(todas) do
        filaPerguntas[#filaPerguntas + 1] = p
    end
    embaralha(filaPerguntas)
    indiceFila = 1
end


-- verificaDebuff: chamado após contabilizar os acertos de uma rodada.

local function verificaDebuff(acertosAntes1, acertosAntes2)
    if acertosP1 >= ACERTOS_DEBUFF and acertosAntes1 < ACERTOS_DEBUFF and not debuffUsadoP1 then
        debuffDispP1 = true
        avisoDebuff  = 1
    end
    if acertosP2 >= ACERTOS_DEBUFF and acertosAntes2 < ACERTOS_DEBUFF and not debuffUsadoP2 then
        debuffDispP2 = true
        if avisoDebuff == nil then avisoDebuff = 2 end
    end

    if acertosP1 >= ACERTOS_BUFF and acertosAntes1 < ACERTOS_BUFF and not buffUsadoP1 then
        buffDispP1 = true
        if avisoDebuff == nil and avisoBuff == nil then avisoBuff = 1 end
    end
    if acertosP2 >= ACERTOS_BUFF and acertosAntes2 < ACERTOS_BUFF and not buffUsadoP2 then
        buffDispP2 = true
        if avisoDebuff == nil and avisoBuff == nil then avisoBuff = 2 end
    end
end


-- enter: chamado ao iniciar a partida

function EstadoJogo.enter()
    print("RECICLE")

    -- Reinicia a semente aleatória com alta resolução (microssegundos via love.timer)
    -- Evita que partidas iniciadas no mesmo segundo usem a mesma sequência
    math.randomseed(math.floor(love.timer.getTime() * 1000000))

    acertosP1     = 0
    acertosP2     = 0
    respondidoP1  = false
    respondidoP2  = false
    escolhaP1     = 0
    escolhaP2     = 0
    contabilizado = false
    EstadoJogo.delay = nil
    filaPerguntas = {}
    indiceFila    = 1

    debuffUsadoP1 = false
    debuffUsadoP2 = false
    debuffDispP1  = false
    debuffDispP2  = false
    avisoDebuff   = nil

    buffUsadoP1 = false
    buffUsadoP2 = false
    buffDispP1  = false
    buffDispP2  = false
    avisoBuff   = nil

    -- Invalida cache de fontes ao entrar no jogo (resolução pode ter mudado)
    fontCache    = {}
    fontCacheKey = ""

    local idP1 = escolhas.obterP1()
    local idP2 = escolhas.obterP2()
    spriteP1   = banco.get_sprite(idP1)
    spriteP2   = banco.get_sprite(idP2)

    local function loadImg(path)
        local ok, img = pcall(LG.newImage, path)
        return ok and img or nil
    end
    setas.cima  = loadImg("Imagens/Setas/seta_cima.png")
    setas.baixo = loadImg("Imagens/Setas/seta_baixo.png")
    setas.esq   = loadImg("Imagens/Setas/seta_esq.png")
    setas.dir   = loadImg("Imagens/Setas/seta_dir.png")

    montaFila()
    EstadoJogo.carregarNovaPergunta()
end


function EstadoJogo.carregarNovaPergunta()
    if #filaPerguntas == 0 then return end

    if indiceFila > #filaPerguntas then
        embaralha(filaPerguntas)
        indiceFila = 1
    end

    local base = filaPerguntas[indiceFila]
    indiceFila = indiceFila + 1

    local p       = embaralhaAlternativas(base)
    perguntaAtual = p
    opcoes        = p.opcoes
    indiceCorreto = p.correta

    respondidoP1  = false
    respondidoP2  = false
    escolhaP1     = 0
    escolhaP2     = 0
    contabilizado = false
end


function EstadoJogo.atualiza(dt)
    if avisoDebuff or avisoBuff then return end

    if respondidoP1 and respondidoP2 and escolhaP1 > 0 and escolhaP2 > 0 then

        if not contabilizado then
            contabilizado = true

            local antes1 = acertosP1
            local antes2 = acertosP2

            if escolhaP1 == indiceCorreto then acertosP1 = acertosP1 + 1 end
            if escolhaP2 == indiceCorreto then acertosP2 = acertosP2 + 1 end

            if acertosP1 >= MAX_ACERTOS or acertosP2 >= MAX_ACERTOS then
                local vencedor
                if   acertosP1 >= MAX_ACERTOS and acertosP2 >= MAX_ACERTOS then
                    vencedor = "Empate"
                elseif acertosP1 >= MAX_ACERTOS then
                    vencedor = "Jogador 1"
                else
                    vencedor = "Jogador 2"
                end
                EstadoJogo.delay = nil
                gestor.switch("resultado", vencedor)
                return
            end

            verificaDebuff(antes1, antes2)
        end

        if avisoDebuff or avisoBuff then return end

        if not EstadoJogo.delay then
            EstadoJogo.delay = 2.0
        end

        EstadoJogo.delay = EstadoJogo.delay - dt

        if EstadoJogo.delay <= 0 then
            EstadoJogo.carregarNovaPergunta()
            EstadoJogo.delay = nil
        end
    end
end


-- desenhaAvisoDebuff: popup modal ao ganhar o debuff
-- Totalmente responsivo: dimensões e fontes escaladas pelo layout.

local function desenhaAvisoDebuff(jogador, L)
    local w, h  = L.W, L.H
    local bw    = L.popupW
    local bh    = L.popupH
    local bx    = L.popupX
    local by    = L.popupY
    local e     = L.e

    LG.setColor(0, 0, 0, 0.72)
    LG.rectangle("fill", 0, 0, w, h)

    local corBorda = jogador == 1 and {0.10, 0.62, 0.35, 1} or {0.04, 0.45, 0.22, 1}
    LG.setColor(0.78, 0.86, 0.80, 1)
    LG.rectangle("fill", bx, by, bw, bh, 22, 22)
    LG.setColor(corBorda)
    LG.setLineWidth(math.max(2, e * 4))
    LG.rectangle("line", bx, by, bw, bh, 22, 22)

    LG.setFont(getFont(32))
    LG.setColor(0.85, 0.60, 0.10, 1)
    LG.printf("PARABÉNS, JOGADOR " .. jogador .. "!", bx, by + e * 28, bw, "center")

    LG.setFont(getFont(22))
    LG.setColor(0.05, 0.15, 0.08, 1)
    local teclaDebuff = jogador == 1 and "E" or "DirCtrl"
    LG.printf(
        "Você acertou " .. ACERTOS_DEBUFF .. " perguntas e ganhou um DEBUFF!\n" ..
        "Aperte  " .. teclaDebuff .. "  para remover 1 acerto do seu adversário.",
        bx + e * 30, by + e * 100, bw - e * 60, "center"
    )

    LG.setFont(getFont(19))
    LG.setColor(0.30, 0.42, 0.33, 1)
    LG.printf("(O debuff pode ser usado a qualquer momento durante a partida)", bx + e * 20, by + e * 195, bw - e * 40, "center")

    local btnW = e * 320
    local btnH = e * 54
    local btnX = bx + bw / 2 - btnW / 2
    local btnY = by + bh - btnH - e * 22
    LG.setColor(0.70, 0.80, 0.72, 1)
    LG.rectangle("fill", btnX, btnY, btnW, btnH, 14, 14)
    LG.setColor(0.10, 0.62, 0.35, 1)
    LG.setLineWidth(2)
    LG.rectangle("line", btnX, btnY, btnW, btnH, 14, 14)
    LG.setFont(getFont(20))
    LG.setColor(0.04, 0.30, 0.15, 1)
    LG.printf("Aperte ESPAÇO para fechar", btnX, btnY + btnH * 0.28, btnW, "center")
end


-- desenhaAvisoBuff: popup modal ao ganhar o buff

local function desenhaAvisoBuff(jogador, L)
    local w, h  = L.W, L.H
    local bw    = L.popupW
    local bh    = L.popupH
    local bx    = L.popupX
    local by    = L.popupY
    local e     = L.e

    LG.setColor(0, 0, 0, 0.72)
    LG.rectangle("fill", 0, 0, w, h)

    local corBorda = jogador == 1 and {0.10, 0.62, 0.35, 1} or {0.04, 0.45, 0.22, 1}
    LG.setColor(0.78, 0.86, 0.80, 1)
    LG.rectangle("fill", bx, by, bw, bh, 22, 22)
    LG.setColor(corBorda)
    LG.setLineWidth(math.max(2, e * 4))
    LG.rectangle("line", bx, by, bw, bh, 22, 22)

    LG.setFont(getFont(32))
    LG.setColor(0.08, 0.72, 0.38, 1)
    LG.printf("PARABÉNS, JOGADOR " .. jogador .. "!", bx, by + e * 28, bw, "center")

    LG.setFont(getFont(22))
    LG.setColor(0.05, 0.15, 0.08, 1)
    local teclaBuff = jogador == 1 and "Q" or "DirShift"
    LG.printf(
        "Você acertou " .. ACERTOS_BUFF .. " perguntas e ganhou um BUFF!\n" ..
        "Aperte  " .. teclaBuff .. "  para ganhar 1 acerto extra.",
        bx + e * 30, by + e * 100, bw - e * 60, "center"
    )

    LG.setFont(getFont(19))
    LG.setColor(0.30, 0.42, 0.33, 1)
    LG.printf("(O buff pode ser usado a qualquer momento durante a partida)", bx + e * 20, by + e * 195, bw - e * 40, "center")

    local btnW = e * 320
    local btnH = e * 54
    local btnX = bx + bw / 2 - btnW / 2
    local btnY = by + bh - btnH - e * 22
    LG.setColor(0.70, 0.80, 0.72, 1)
    LG.rectangle("fill", btnX, btnY, btnW, btnH, 14, 14)
    LG.setColor(0.08, 0.72, 0.38, 1)
    LG.setLineWidth(2)
    LG.rectangle("line", btnX, btnY, btnW, btnH, 14, 14)
    LG.setFont(getFont(20))
    LG.setColor(0.04, 0.30, 0.15, 1)
    LG.printf("Aperte ESPAÇO para fechar", btnX, btnY + btnH * 0.28, btnW, "center")
end


-- desenha: renderiza toda a tela de jogo a cada frame

function EstadoJogo.desenha()
    LG.clear(0.82, 0.88, 0.83)
    local L  = getLayout()
    local w  = L.W
    local h  = L.H
    local e  = L.e

    -- Título do jogo no topo (acima da caixa de pergunta, com espaço garantido)
    LG.setColor(0.04, 0.35, 0.18)
    LG.setFont(getFont(42))
    LG.printf("RECICLE", 0, L.sc10, w, "center")

    -- Caixa da pergunta (começa abaixo do título)
    local textoQ = perguntaAtual and perguntaAtual.texto or "Carregando..."
    LG.setColor(0.70, 0.80, 0.72, 1)
    LG.rectangle("fill", L.qX, L.qY, L.qW, L.qH, 18, 18)
    -- Borda preta fina
    LG.setColor(0, 0, 0, 0.55)
    LG.setLineWidth(math.max(1, e * 1.5))
    LG.rectangle("line", L.qX, L.qY, L.qW, L.qH, 18, 18)
    LG.setColor(0.04, 0.20, 0.10)
    LG.setFont(getFont(26))
    LG.printf(textoQ, L.qX + L.qPad, L.qY + L.qPad, L.qW - L.qPad * 2, "center")

    -- Linhas da cruz de alternativas
    LG.setColor(0.30, 0.42, 0.33, 0.6)
    LG.setLineWidth(math.max(1, e * 3))
    LG.line(L.centros[1].x, L.cy_mid, L.centros[3].x, L.cy_mid)
    LG.line(L.cx, L.centros[2].y, L.cx, L.centros[4].y)

    -- Cores dos ícones de cada alternativa
    local coresIcone = {
        [1] = {0.00, 0.45, 1.00},
        [2] = {1.00, 0.08, 0.08},
        [3] = {1.00, 0.85, 0.00},
        [4] = {0.08, 0.72, 0.38},
    }

    local iconeSize = L.iconeSize
    local iconePad  = L.iconePad
    LG.setFont(getFont(19))

    for i = 1, 4 do
        local bx = L.posicoes[i].x
        local by = L.posicoes[i].y

        local cor = {0.70, 0.80, 0.72}

        if respondidoP1 and respondidoP2 then
            local ambosErraram = (escolhaP1 ~= indiceCorreto) and (escolhaP2 ~= indiceCorreto)
            if i == indiceCorreto then
                cor = ambosErraram and {0.29, 0.56, 1.00} or {0.1, 0.75, 0.1}
            elseif (i == escolhaP1) or (i == escolhaP2) then
                cor = {1.00, 0.08, 0.08}
            end
        end

        LG.setColor(cor)
        LG.rectangle("fill", bx, by, L.boxW, L.boxH, 20, 20)
        LG.setColor(0, 0, 0, 0.75)
        LG.setLineWidth(math.max(1, e * 3))
        LG.rectangle("line", bx, by, L.boxW, L.boxH, 20, 20)

        local textoSemLetra = opcoes[i]:gsub("^%a%)%s*", "")

        local iconeX = bx + iconePad
        local iconeY = by + (L.boxH - iconeSize) / 2
        local textoX = iconeX + iconeSize + iconePad
        local textoW = L.boxW - iconeSize - iconePad * 3
        local textoY = by + (L.boxH - getFont(19):getHeight()) / 2

        LG.setFont(getFont(19))
        LG.setColor(0.04, 0.20, 0.10)
        LG.printf(textoSemLetra, textoX, textoY, textoW, "left")

        LG.setColor(coresIcone[i])
        LG.rectangle("fill", iconeX, iconeY, iconeSize, iconeSize, 9, 9)
        LG.setColor(0, 0, 0, 0.85)
        LG.setLineWidth(math.max(1, e * 3))
        LG.rectangle("line", iconeX, iconeY, iconeSize, iconeSize, 9, 9)
    end

    -- PAINEL JOGADOR 1 (lado esquerdo)
    local cardX1 = L.cardX1
    local cardW  = L.cardW
    local cardH  = L.cardH
    local panelY = L.panelY
    local pad    = L.pad
    local lblH   = L.lblH
    local chrSz  = L.chrSz

    LG.setColor(0.70, 0.80, 0.72, 1)
    LG.rectangle("fill", cardX1, panelY, cardW, cardH, 14, 14)
    LG.setColor(0, 0, 0, 0.50)
    LG.setLineWidth(math.max(1, e * 3))
    LG.rectangle("line", cardX1, panelY, cardW, cardH, 14, 14)
    LG.setColor(0.10, 0.62, 0.35, 1)
    LG.setFont(getFont(17))
    LG.printf("JOGADOR 1", cardX1, panelY + pad, cardW, "center")

    local sY1 = panelY + pad + lblH + pad
    if spriteP1 then
        LG.setColor(1, 1, 1, 1)
        local s = chrSz / math.max(spriteP1:getWidth(), spriteP1:getHeight())
        LG.draw(spriteP1, cardX1 + cardW / 2, sY1 + chrSz / 2,
            0, s, s, spriteP1:getWidth() / 2, spriteP1:getHeight() / 2)
    else
        LG.setColor(0.70, 0.85, 0.72)
        LG.rectangle("fill", cardX1 + pad, sY1, cardW - pad * 2, chrSz, 8, 8)
    end

    LG.setColor(0.04, 0.20, 0.10)
    LG.setFont(getFont(18))
    LG.printf("Acertos: " .. acertosP1 .. "/" .. MAX_ACERTOS, cardX1, sY1 + chrSz + pad, cardW, "center")

    if debuffDispP1 then
        LG.setColor(0.85, 0.60, 0.10, 1)
        LG.setFont(getFont(15))
        LG.printf("[ E ] Usar debuff", cardX1, sY1 + chrSz + pad + getFont(18):getHeight() + pad, cardW, "center")
    end

    if buffDispP1 then
        LG.setColor(0.08, 0.72, 0.38, 1)
        LG.setFont(getFont(15))
        local off = debuffDispP1 and (pad + getFont(18):getHeight() + pad + getFont(15):getHeight() + pad)
                                  or (pad + getFont(18):getHeight() + pad)
        LG.printf("[ Q ] Usar buff", cardX1, sY1 + chrSz + off, cardW, "center")
    end

    -- PAINEL JOGADOR 2 (lado direito)
    local cardX2 = L.cardX2

    LG.setColor(0.70, 0.80, 0.72, 1)
    LG.rectangle("fill", cardX2, panelY, cardW, cardH, 14, 14)
    LG.setColor(0, 0, 0, 0.50)
    LG.setLineWidth(math.max(1, e * 1.5))
    LG.rectangle("line", cardX2, panelY, cardW, cardH, 14, 14)
    LG.setColor(0.04, 0.45, 0.22, 1)
    LG.setFont(getFont(17))
    LG.printf("JOGADOR 2", cardX2, panelY + pad, cardW, "center")

    local sY2 = panelY + pad + lblH + pad
    if spriteP2 then
        LG.setColor(1, 1, 1, 1)
        local s = chrSz / math.max(spriteP2:getWidth(), spriteP2:getHeight())
        LG.draw(spriteP2, cardX2 + cardW / 2, sY2 + chrSz / 2,
            0, s, s, spriteP2:getWidth() / 2, spriteP2:getHeight() / 2)
    else
        LG.setColor(0.70, 0.85, 0.72)
        LG.rectangle("fill", cardX2 + pad, sY2, cardW - pad * 2, chrSz, 8, 8)
    end

    LG.setColor(0.04, 0.20, 0.10)
    LG.setFont(getFont(18))
    LG.printf("Acertos: " .. acertosP2 .. "/" .. MAX_ACERTOS, cardX2, sY2 + chrSz + pad, cardW, "center")

    if debuffDispP2 then
        LG.setColor(0.85, 0.60, 0.10, 1)
        LG.setFont(getFont(15))
        LG.printf("[ DirCtrl ] Usar debuff", cardX2, sY2 + chrSz + pad + getFont(18):getHeight() + pad, cardW, "center")
    end

    if buffDispP2 then
        LG.setColor(0.08, 0.72, 0.38, 1)
        LG.setFont(getFont(15))
        local off = debuffDispP2 and (pad + getFont(18):getHeight() + pad + getFont(15):getHeight() + pad)
                                  or (pad + getFont(18):getHeight() + pad)
        LG.printf("[ DirShift ] Usar buff", cardX2, sY2 + chrSz + off, cardW, "center")
    end

    -- Legenda de cores (rodapé)
    local legenda = {
        { cor = {0.1,  0.75, 0.1 }, texto = "Resposta certa"      },
        { cor = {0.85, 0.1,  0.1 }, texto = "Resposta errada"     },
        { cor = {0.29, 0.56, 1.00}, texto = "Ninguém acertou"     },
        { cor = {0.82, 0.93, 0.84}, texto = "Aguardando resposta" },
    }

    local sqSz    = L.sqSz
    local spacing = L.spacing
    local legY    = L.legY
    local startX  = w / 2 - (#legenda * spacing) / 2 + spacing * 0.25

    LG.setFont(getFont(L.legFntSz))
    for idx, item in ipairs(legenda) do
        local ix = startX + (idx - 1) * spacing
        LG.setColor(item.cor)
        LG.rectangle("fill", ix, legY, sqSz, sqSz, 6, 6)
        LG.setColor(0.10, 0.62, 0.35, 0.4)
        LG.setLineWidth(1)
        LG.rectangle("line", ix, legY, sqSz, sqSz, 6, 6)
        LG.setColor(0.04, 0.25, 0.12, 1)
        LG.print(item.texto, ix + sqSz + e * 8, legY + e * 3)
    end

    -- Popups desenhados por último (ficam por cima de tudo)
    if avisoDebuff then desenhaAvisoDebuff(avisoDebuff, L) end
    if avisoBuff   then desenhaAvisoBuff(avisoBuff, L)     end
end


function EstadoJogo.mousepressed() end


function EstadoJogo.keypressed(key)

    if avisoDebuff then
        if key == "space" then avisoDebuff = nil end
        return
    end

    if avisoBuff then
        if key == "space" then avisoBuff = nil end
        return
    end

    if key == "e" then
        if debuffDispP1 then
            debuffDispP1  = false
            debuffUsadoP1 = true
            acertosP2     = math.max(0, acertosP2 - 1)
        end
        return
    end

    if key == "q" then
        if buffDispP1 then
            buffDispP1  = false
            buffUsadoP1 = true
            acertosP1   = math.min(MAX_ACERTOS, acertosP1 + 1)
        end
        return
    end

    if key == "rctrl" then
        if debuffDispP2 then
            debuffDispP2  = false
            debuffUsadoP2 = true
            acertosP1     = math.max(0, acertosP1 - 1)
        end
        return
    end

    if key == "rshift" then
        if buffDispP2 then
            buffDispP2  = false
            buffUsadoP2 = true
            acertosP2   = math.min(MAX_ACERTOS, acertosP2 + 1)
        end
        return
    end

    if EstadoJogo.delay then return end

    if not respondidoP1 then
        if     key == "a" then escolhaP1 = 1; respondidoP1 = true
        elseif key == "w" then escolhaP1 = 2; respondidoP1 = true
        elseif key == "d" then escolhaP1 = 3; respondidoP1 = true
        elseif key == "s" then escolhaP1 = 4; respondidoP1 = true
        end
    end

    if not respondidoP2 then
        if     key == "left"  then escolhaP2 = 1; respondidoP2 = true
        elseif key == "up"    then escolhaP2 = 2; respondidoP2 = true
        elseif key == "right" then escolhaP2 = 3; respondidoP2 = true
        elseif key == "down"  then escolhaP2 = 4; respondidoP2 = true
        end
    end
end


function EstadoJogo.leave()
    EstadoJogo.delay = nil
    avisoDebuff      = nil
    avisoBuff        = nil
end

return EstadoJogo