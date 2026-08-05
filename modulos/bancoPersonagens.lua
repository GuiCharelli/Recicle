-- BANCO DE PERSONAGENS
-- Guarda as posições dos botões de seleção de personagens na tela
-- e fornece acesso aos sprites carregados em insumos.
-- Usado pela tela de personalização.


local insumos = require("modulos.insumos")

local BancoPersonagens = {}

-- Total de personagens disponíveis no jogo
BancoPersonagens.TOTAL = 12


-- POSIÇÕES DOS BOTÕES DE SELEÇÃO NA TELA DE PERSONALIZAÇÃO
-- Organizados em dois grupos de 6 (lado do J1 e lado do J2)
-- Resolução base: 1920x1080

BancoPersonagens.botoes = {
    -- Grupo Jogador 1 (lado esquerdo)
    { x = 280,  y = 680, w = 90, h = 90 },
    { x = 390,  y = 680, w = 90, h = 90 },
    { x = 500,  y = 680, w = 90, h = 90 },
    { x = 610,  y = 680, w = 90, h = 90 },
    { x = 720,  y = 680, w = 90, h = 90 },
    { x = 830,  y = 680, w = 90, h = 90 },

    -- Grupo Jogador 2 (lado direito)
    { x = 1000, y = 680, w = 90, h = 90 },
    { x = 1110, y = 680, w = 90, h = 90 },
    { x = 1220, y = 680, w = 90, h = 90 },
    { x = 1330, y = 680, w = 90, h = 90 },
    { x = 1440, y = 680, w = 90, h = 90 },
    { x = 1550, y = 680, w = 90, h = 90 },
}


-- get_botao: retorna os dados de posição/tamanho de um botão
-- id: índice do personagem (1 a 12)

function BancoPersonagens.get_botao(id)
    return BancoPersonagens.botoes[id]
end


-- get_sprite: retorna a imagem (sprite) do personagem pelo id
-- Retorna nil se o sprite não foi carregado (arquivo ausente)

function BancoPersonagens.get_sprite(id)
    if insumos.imagens.personagens and insumos.imagens.personagens[id] then
        return insumos.imagens.personagens[id]
    end
    return nil
end

return BancoPersonagens