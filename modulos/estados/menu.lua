-- TELA: MENU PRINCIPAL
-- Primeira tela do jogo. Apresenta o título e dois botões:
-- JOGAR (vai direto para o jogo) e PERSONALIZAÇÃO (escolha de personagens).


local LG      = love.graphics
local insumos = require("modulos.insumos")
local gestor  = require("modulos.gestorEstados")

local Menu = {}


-- POSIÇÕES DOS BOTÕES
-- Calculadas dinamicamente com base na resolução real da tela,
-- usando proporções relativas para funcionar em qualquer dispositivo.

local function getLayout()
    local W  = LG.getWidth()
    local H  = LG.getHeight()
    local e  = insumos.escala()

    local larguraBotao = math.floor(420 * e)
    local alturaBotao  = math.floor(85  * e)
    local btnX         = math.floor(W / 2 - larguraBotao / 2)

    return {
        W = W, H = H,
        larguraBotao = larguraBotao,
        alturaBotao  = alturaBotao,
        btnX         = btnX,
        yJogar       = math.floor(H * (520 / 1080)),
        yPerso       = math.floor(H * (630 / 1080)),
    }
end


-- desenha: renderiza toda a tela do menu a cada frame

function Menu.desenha()
    local L = getLayout()
    local W = L.W
    local H = L.H

    -- Fundo sólido escuro
    LG.clear(insumos.cores.fnd_escuro)

    -- Imagem de fundo opcional (se carregada em insumos)
    if insumos.imagens.tela_menu then
        LG.setColor(1, 1, 1, 1)
        LG.draw(insumos.imagens.tela_menu, 0, 0)
    end

    -- Título principal
    LG.setFont(insumos.fontes.maxima)
    insumos.setColor(insumos.cores.destaque1)
    LG.printf("RECICLE", 0, H * (180 / 1080), W, "center")

    -- Sombra do título para profundidade visual
    insumos.setColor(0, 0, 0, 0.3)
    LG.printf("RECICLE", 0, H * (185 / 1080), W, "center")

    -- Subtítulo descritivo
    LG.setFont(insumos.fontes.media)
    insumos.setColor(insumos.cores.textoDim)
    LG.printf("Separe, Recicle e Salve o Planeta!", 0, H * (280 / 1080), W, "center")

    LG.setFont(insumos.fontes.grande)

    -- Botão JOGAR
    insumos.setColor(insumos.cores.fnd_cartao)
    LG.rectangle("fill", L.btnX, L.yJogar, L.larguraBotao, L.alturaBotao, 20, 20)
    insumos.setColor(insumos.cores.branco)
    LG.printf("JOGAR", 0, L.yJogar + L.alturaBotao * 0.26, W, "center")

    -- Botão PERSONALIZAÇÃO
    insumos.setColor(insumos.cores.fnd_cartao)
    LG.rectangle("fill", L.btnX, L.yPerso, L.larguraBotao, L.alturaBotao, 20, 20)
    insumos.setColor(insumos.cores.branco)
    LG.printf("PERSONALIZAÇÃO", 0, L.yPerso + L.alturaBotao * 0.26, W, "center")

    -- Efeito de hover: destaca levemente o botão sob o cursor
    local mx, my = love.mouse.getPosition()
    if mx >= L.btnX and mx <= L.btnX + L.larguraBotao then
        if my >= L.yJogar and my <= L.yJogar + L.alturaBotao then
            insumos.setColor(insumos.cores.destaque1, 0.15)
            LG.rectangle("fill", L.btnX, L.yJogar, L.larguraBotao, L.alturaBotao, 20, 20)
        elseif my >= L.yPerso and my <= L.yPerso + L.alturaBotao then
            insumos.setColor(insumos.cores.destaque4, 0.15)
            LG.rectangle("fill", L.btnX, L.yPerso, L.larguraBotao, L.alturaBotao, 20, 20)
        end
    end

    -- Rodapé com dica de tecla e versão
    LG.setFont(insumos.fontes.minima)
    insumos.setColor(insumos.cores.textoDim)
    LG.printf("Pressione ESC para voltar • Versão Alpha", 0, H * (1020 / 1080), W, "center")
end


-- mousepressed: detecta cliques nos botões do menu

function Menu.mousepressed(x, y, button)
    if button ~= 1 then return end  -- só botão esquerdo do mouse

    local L = getLayout()

    if x >= L.btnX and x <= L.btnX + L.larguraBotao then
        if y >= L.yJogar and y <= L.yJogar + L.alturaBotao then
            gestor.switch("jogo")           -- inicia a partida diretamente
        elseif y >= L.yPerso and y <= L.yPerso + L.alturaBotao then
            gestor.switch("personalizacao") -- vai para escolha de personagens
        end
    end
end

return Menu