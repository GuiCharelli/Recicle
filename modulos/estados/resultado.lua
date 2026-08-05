-- TELA: RESULTADO FINAL
-- Exibe quem venceu a partida (Jogador 1, Jogador 2 ou Empate).
-- Recebe o resultado como parâmetro ao entrar via gestor.switch("resultado", vencedor).
-- Um clique qualquer retorna ao menu principal.


local LG      = love.graphics
local insumos = require("modulos.insumos")
local gestor  = require("modulos.gestorEstados")

local Resultado = {}

-- Guarda o texto do vencedor recebido da tela de jogo
local vencedorFinal = ""


-- enter: chamado ao entrar nessa tela

function Resultado.enter(vencedor)
    vencedorFinal = vencedor
end


-- desenha: exibe a mensagem de resultado

function Resultado.desenha()
    local W = LG.getWidth()
    local H = LG.getHeight()

    LG.clear(insumos.cores.fnd_escuro)

    LG.setFont(insumos.fontes.maxima)

    if vencedorFinal == "Empate" then
        insumos.setColor(insumos.cores.aviso)
        LG.printf("FIM DE JOGO: EMPATE!", 0, H * 0.35, W, "center")
    else
        insumos.setColor(insumos.cores.sucesso)
        LG.printf(vencedorFinal .. " VENCEU!", 0, H * 0.35, W, "center")
    end

    LG.setFont(insumos.fontes.media)
    insumos.setColor(insumos.cores.branco)
    LG.printf("Clique em qualquer lugar para voltar ao Menu", 0, H * 0.55, W, "center")
end


-- mousepressed: qualquer clique volta ao menu

function Resultado.mousepressed(x, y, button)
    if button == 1 then
        gestor.switch("menu")
    end
end

return Resultado