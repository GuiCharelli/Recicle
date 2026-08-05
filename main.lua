-- ARQUIVO PRINCIPAL DO JOGO (PONTO DE ENTRADA)
-- É o primeiro arquivo executado pelo LÖVE2D.
-- Inicializa o jogo, configura a janela e conecta todos os módulos.


local gestor  = require("modulos.gestorEstados")   -- gerencia as telas (menu, jogo, etc.)
local insumos = require("modulos.insumos")          -- fontes, imagens e cores globais
local escolhas = require("modulos.escolhasPartida") -- personagens escolhidos pelos jogadores


-- love.load: executado UMA VEZ ao iniciar o jogo
-- Configura janela, carrega recursos e define a tela inicial

function love.load()
    math.randomseed(os.time())  -- garante ordem aleatória diferente a cada execução

    love.filesystem.setIdentity("Recicle") -- pasta de salvamento do jogo

    -- Entra em tela cheia usando as dimensões nativas do monitor (desktop fullscreen)
    -- fullscreentype = "desktop" usa a resolução atual do sistema operacional,
    -- evitando cortes ou distorções em qualquer aparelho/resolução
    love.window.setMode(0, 0, {
        fullscreen     = true,
        fullscreentype = "desktop",
        vsync          = true,
        resizable      = false
    })

    love.window.setTitle("Recicle")

    -- Carrega todos os recursos visuais e fontes
    insumos.load()

    -- Lê do arquivo qual personagem cada jogador escolheu antes
    escolhas.carregar()

    -- Registra e ativa a tela inicial (menu)
    gestor.inicia()
    gestor.switch("menu")
end


-- love.update: executado a cada frame (lógica do jogo)
-- dt = tempo em segundos desde o último frame

function love.update(dt)
    gestor.atualiza(dt)
end


-- love.draw: executado a cada frame (desenho na tela)

function love.draw()
    gestor.desenha()
end


-- love.mousepressed: captura cliques do mouse

function love.mousepressed(x, y, button)
    gestor.mousepressed(x, y, button)
end

-- love.keypressed: captura teclas pressionadas

function love.keypressed(key)
    gestor.keypressed(key)
end