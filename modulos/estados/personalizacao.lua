-- TELA: PERSONALIZAÇÃO DE PERSONAGENS
-- Permite que cada jogador escolha seu personagem antes da partida.
-- Cada jogador navega pelo seu grid e confirma com o botão SELECIONAR.
-- As escolhas são salvas em arquivo pelo módulo escolhasPartida.
-- Todos os posicionamentos são proporcionais à resolução real da tela.


local LG      = love.graphics
local insumos = require("modulos.insumos")
local gestor  = require("modulos.gestorEstados")
local banco   = require("modulos.bancoPersonagens")
local escolhas = require("modulos.escolhasPartida")

local Personalizacao = {}

-- Estado interno desta tela: personagens selecionados e status de confirmação
local p1_char    = 1
local p2_char    = 1
local p1_travado = false  -- true após clicar em SELECIONAR (bloqueia mudança)
local p2_travado = false


-- dentro: verifica se o ponto (x,y) está dentro de um retângulo

local function dentro(x, y, rx, ry, rw, rh)
    return x >= rx and x <= rx + rw and y >= ry and y <= ry + rh
end


-- getLayout: calcula todas as posições proporcionalmente à resolução atual
-- Usa 1920×1080 como referência e escala para a resolução real da tela.
-- Chamada a cada frame para garantir que a UI sempre se ajuste corretamente.

local function getLayout()
    local W  = LG.getWidth()
    local H  = LG.getHeight()
    local sx = W / 1920  -- fator de escala horizontal
    local sy = H / 1080  -- fator de escala vertical
    local e  = math.min(sx, sy)  -- escala uniforme (evita distorção)

    -- Tamanho de célula e espaçamento do grid, escalados uniformemente
    local size    = math.floor(115 * e)
    local spacing = math.floor(25  * e)

    -- Botão de voltar: escalado e posicionado proporcionalmente
    local bvW = math.floor(160 * e)
    local bvH = math.floor(70  * e)

    return {
        W = W, H = H, sx = sx, sy = sy, e = e,
        grid_p1 = {
            x       = math.floor(210  * sx),
            y       = math.floor(335  * sy),
            size    = size,
            spacing = spacing,
        },
        grid_p2 = {
            x       = math.floor(1150 * sx),
            y       = math.floor(335  * sy),
            size    = size,
            spacing = spacing,
        },
        -- Botão SELECIONAR J1
        sel1 = { x = math.floor(280  * sx), y = math.floor(780 * sy),
                 w = math.floor(420  * sx), h = math.floor(95  * sy) },
        -- Botão SELECIONAR J2
        sel2 = { x = math.floor(1220 * sx), y = math.floor(780 * sy),
                 w = math.floor(420  * sx), h = math.floor(95  * sy) },
        -- Botão VOLTAR
        voltar = { x = math.floor(40 * sx), y = math.floor(40 * sy),
                   w = bvW,                  h = bvH },
    }
end


-- enter: chamado ao entrar nessa tela
-- Restaura os personagens escolhidos anteriormente e reseta os locks

function Personalizacao.enter()
    p1_char    = escolhas.obterP1() or 1
    p2_char    = escolhas.obterP2() or 1
    p1_travado = false
    p2_travado = false
end


-- desenha: renderiza toda a tela de personalização a cada frame

function Personalizacao.desenha()
    local L = getLayout()
    local W = L.W
    local H = L.H
    local e = L.e

    LG.clear(0.82, 0.88, 0.83, 1)

    -- Título da tela
    LG.setFont(insumos.fontes.maxima)
    insumos.setColor(insumos.cores.destaque1)
    LG.printf("ESCOLHA OS PERSONAGENS", 0, H * (80 / 1080), W, "center")

    -- JOGADOR 1 (lado esquerdo) --
    LG.setFont(insumos.fontes.grande)
    insumos.setColor(insumos.cores.destaque1)
    LG.printf("JOGADOR 1", 0, H * (220 / 1080), W / 2, "center")

    -- Grid de personagens do J1
    local g1 = L.grid_p1
    for i = 1, 12 do
        local row    = math.floor((i - 1) / 4)
        local col    = (i - 1) % 4
        local x      = g1.x + col * (g1.size + g1.spacing)
        local y      = g1.y + row * (g1.size + g1.spacing)
        local sprite = banco.get_sprite(i)

        if sprite then
            local escala = (g1.size / math.max(sprite:getWidth(), sprite:getHeight())) * 0.88
            LG.setColor(1, 1, 1, 1)
            LG.draw(sprite,
                x + g1.size / 2, y + g1.size / 2,
                0, escala, escala,
                sprite:getWidth() / 2, sprite:getHeight() / 2)
        end

        -- Destaque (borda) no personagem atualmente selecionado pelo J1
        if i == p1_char then
            insumos.setColor(insumos.cores.destaque1)
            LG.setLineWidth(math.max(2, math.floor(7 * e)))
            LG.rectangle("line", x - math.floor(10 * e), y - math.floor(10 * e),
                g1.size + math.floor(20 * e), g1.size + math.floor(20 * e), 18, 18)
        end
    end

    -- Botão SELECIONAR do J1
    local s1 = L.sel1
    insumos.setColor(p1_travado and insumos.cores.sucesso or insumos.cores.fnd_cartao)
    LG.rectangle("fill", s1.x, s1.y, s1.w, s1.h, 22, 22)
    insumos.setColor(insumos.cores.branco)
    LG.setFont(insumos.fontes.grande)
    LG.printf(p1_travado and "CONFIRMADO" or "SELECIONAR", s1.x, s1.y + s1.h * 0.28, s1.w, "center")

    -- JOGADOR 2 (lado direito) --
    insumos.setColor(insumos.cores.destaque4)
    LG.printf("JOGADOR 2", W / 2, H * (220 / 1080), W / 2, "center")

    -- Grid de personagens do J2
    local g2 = L.grid_p2
    for i = 1, 12 do
        local row    = math.floor((i - 1) / 4)
        local col    = (i - 1) % 4
        local x      = g2.x + col * (g2.size + g2.spacing)
        local y      = g2.y + row * (g2.size + g2.spacing)
        local sprite = banco.get_sprite(i)

        if sprite then
            local escala = (g2.size / math.max(sprite:getWidth(), sprite:getHeight())) * 0.88
            LG.setColor(1, 1, 1, 1)
            LG.draw(sprite,
                x + g2.size / 2, y + g2.size / 2,
                0, escala, escala,
                sprite:getWidth() / 2, sprite:getHeight() / 2)
        end

        -- Destaque (borda) no personagem atualmente selecionado pelo J2
        if i == p2_char then
            insumos.setColor(insumos.cores.destaque4)
            LG.setLineWidth(math.max(2, math.floor(7 * e)))
            LG.rectangle("line", x - math.floor(10 * e), y - math.floor(10 * e),
                g2.size + math.floor(20 * e), g2.size + math.floor(20 * e), 18, 18)
        end
    end

    -- Botão SELECIONAR do J2
    local s2 = L.sel2
    insumos.setColor(p2_travado and insumos.cores.sucesso or insumos.cores.fnd_cartao)
    LG.rectangle("fill", s2.x, s2.y, s2.w, s2.h, 22, 22)
    insumos.setColor(insumos.cores.branco)
    LG.setFont(insumos.fontes.grande)
    LG.printf(p2_travado and "CONFIRMADO" or "SELECIONAR", s2.x, s2.y + s2.h * 0.28, s2.w, "center")

    -- Botão VOLTAR
    local bv = L.voltar
    insumos.setColor(insumos.cores.fnd_cartao)
    LG.rectangle("fill", bv.x, bv.y, bv.w, bv.h, 12)
    insumos.setColor(insumos.cores.branco)
    LG.setFont(insumos.fontes.media)
    LG.printf("VOLTAR", bv.x, bv.y + bv.h * 0.28, bv.w, "center")

    LG.setColor(1, 1, 1, 1)
end


-- mousepressed: trata cliques nos grids e botões desta tela

function Personalizacao.mousepressed(x, y, button)
    if button ~= 1 then return end

    local L  = getLayout()
    local bv = L.voltar

    -- Botão voltar
    if dentro(x, y, bv.x, bv.y, bv.w, bv.h) then
        gestor.switch("menu")
        return
    end

    -- Verifica clique em cada personagem dos dois grids
    for i = 1, 12 do
        local row = math.floor((i - 1) / 4)
        local col = (i - 1) % 4

        -- Grid do Jogador 1
        local g1  = L.grid_p1
        local gx1 = g1.x + col * (g1.size + g1.spacing)
        local gy1 = g1.y + row * (g1.size + g1.spacing)
        if dentro(x, y, gx1, gy1, g1.size, g1.size) then
            if not p1_travado then p1_char = i end
            return
        end

        -- Grid do Jogador 2
        local g2  = L.grid_p2
        local gx2 = g2.x + col * (g2.size + g2.spacing)
        local gy2 = g2.y + row * (g2.size + g2.spacing)
        if dentro(x, y, gx2, gy2, g2.size, g2.size) then
            if not p2_travado then p2_char = i end
            return
        end
    end

    -- Botão SELECIONAR do Jogador 1
    local s1 = L.sel1
    if dentro(x, y, s1.x, s1.y, s1.w, s1.h) then
        p1_travado = true
        escolhas.definirP1(p1_char)
        return
    end

    -- Botão SELECIONAR do Jogador 2
    local s2 = L.sel2
    if dentro(x, y, s2.x, s2.y, s2.w, s2.h) then
        p2_travado = true
        escolhas.definirP2(p2_char)
        return
    end
end

return Personalizacao