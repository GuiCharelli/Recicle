-- INSUMOS (RECURSOS GLOBAIS DO JOGO)
-- Centraliza fontes, imagens e cores usadas em todas as telas.
-- Deve ser carregado uma única vez via insumos.load() em love.load().


local LG = love.graphics

local Insumos = {}

-- Fontes e imagens ficam em tabelas para fácil acesso global
Insumos.fontes  = {}
Insumos.imagens = {}


-- PALETA DE CORES DO JOGO
-- Todos os módulos devem usar estas cores para manter consistência visual.
-- Formato: {R, G, B, A} com valores de 0 a 1

Insumos.cores = {
    fnd_escuro = {0.82, 0.88, 0.83, 1},  -- fundo principal: cinza esverdeado claro
    fnd_cartao = {0.70, 0.80, 0.72, 1},  -- fundo de botões e painéis: cinza esverdeado médio
    destaque1  = {0.10, 0.62, 0.35, 1},  -- verde médio (Jogador 1)
    destaque3  = {0.08, 0.75, 0.40, 1},  -- verde vibrante
    destaque4  = {0.04, 0.45, 0.22, 1},  -- verde escuro (Jogador 2)
    branco     = {1,    1,    1,    1},
    preto      = {0,    0,    0,    1},
    textoDim   = {0.30, 0.42, 0.33, 1},  -- texto secundário: verde acinzentado escuro
    sucesso    = {0.08, 0.72, 0.38, 1},  -- confirmação, resposta certa: verde
    aviso      = {0.85, 0.60, 0.10, 1},  -- avisos e empate: âmbar
}


-- SISTEMA DE ESCALA RESPONSIVA
-- Resolução de referência: 1920x1080
-- Todos os tamanhos são escalados proporcionalmente à resolução real.
-- Use Insumos.escala() para obter o fator de escala atual.
-- Use Insumos.s(valor) para escalar qualquer medida.
-- Use Insumos.font(tamanho) para criar fontes escaladas automaticamente.

local REF_W = 1920
local REF_H = 1080

-- escala: retorna o fator de escala uniforme (menor entre x e y)
-- Garante que nada é cortado em nenhuma direção
function Insumos.escala()
    local sx = LG.getWidth()  / REF_W
    local sy = LG.getHeight() / REF_H
    return math.min(sx, sy)
end

-- escalas: retorna fatores separados x e y (para posicionamento)
function Insumos.escalas()
    return LG.getWidth() / REF_W, LG.getHeight() / REF_H
end

-- s: escala um valor de referência para a resolução atual (uniforme)
function Insumos.s(valor)
    return math.floor(valor * Insumos.escala())
end

-- sx / sy: escala apenas horizontal ou vertical (para posições absolutas)
function Insumos.sx(valor)
    return math.floor(valor * (LG.getWidth() / REF_W))
end

function Insumos.sy(valor)
    return math.floor(valor * (LG.getHeight() / REF_H))
end

-- font: cria uma nova fonte com tamanho já escalado
-- IMPORTANTE: evite chamar a cada frame; crie e armazene em cache.
function Insumos.font(tamanho)
    return LG.newFont(math.max(8, Insumos.s(tamanho)))
end


-- load: carrega todas as fontes e imagens do jogo
-- Chamado uma única vez em love.load()

function Insumos.load()
    -- Tamanhos de fonte para diferentes situações da UI (em pixels de referência 1080p)
    -- São escalados automaticamente pelo sistema de escala responsiva
    local e = Insumos.escala()
    local function fs(sz) return math.max(8, math.floor(sz * e)) end

    Insumos.fontes.maxima  = LG.newFont(fs(62))  -- títulos de tela
    Insumos.fontes.grande  = LG.newFont(fs(42))  -- subtítulos e botões principais
    Insumos.fontes.media   = LG.newFont(fs(28))  -- texto de destaque
    Insumos.fontes.pequena = LG.newFont(fs(18))  -- texto normal
    Insumos.fontes.minima  = LG.newFont(fs(14))  -- rodapé e informações secundárias

    -- Carrega os sprites dos 12 personagens disponíveis
    -- Espera arquivos em: Imagens/Personagens/P1.png até P12.png
    Insumos.imagens.personagens = {}
    local path = "Imagens/Personagens/"
    for i = 1, 12 do
        local filename      = path .. "P" .. i .. ".png"
        local success, img  = pcall(LG.newImage, filename)
        if success then
            Insumos.imagens.personagens[i] = img
            print("Personagem " .. i .. " carregado")
        else
            -- Se a imagem não existir, guarda nil (tratado nas telas de desenho)
            print("Personagem " .. i .. " não encontrado: " .. filename)
            Insumos.imagens.personagens[i] = nil
        end
    end

    print("Insumos carregados com sucesso!")
end


-- setColor: aplica uma cor da paleta no LG (love.graphics)
-- Aceita tabela {R,G,B,A} ou número direto (usado como alpha)
-- O parâmetro alpha opcional sobrescreve o alpha da cor

function Insumos.setColor(cor, alpha)
    if type(cor) == "table" then
        LG.setColor(cor[1], cor[2], cor[3], alpha or cor[4] or 1)
    elseif type(cor) == "number" then
        LG.setColor(1, 1, 1, cor)  -- número isolado = branco com aquela opacidade
    else
        LG.setColor(1, 1, 1, 1)   -- fallback para branco total
    end
end

return Insumos