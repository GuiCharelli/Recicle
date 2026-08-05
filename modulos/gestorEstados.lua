-- GESTOR DE ESTADOS (GERENCIADOR DE TELAS)
-- Controla qual tela está ativa no momento (menu, jogo, etc.).
-- Toda navegação entre telas passa por aqui.


local GestorEstados = {}

local estados   = {}  -- tabela com todos os módulos de tela registrados
local atual     = nil -- referência para o estado/tela ativo no momento
local nomeAtual = ""  -- nome da tela atual (usado para lógica do ESC)


-- inicia: registra todos os estados disponíveis no jogo
-- Chamado uma única vez em love.load()

function GestorEstados.inicia()
    estados["menu"]          = require("modulos.estados.menu")
    estados["personalizacao"]= require("modulos.estados.personalizacao")
    estados["jogo"]          = require("modulos.estados.jogo")
    estados["resultado"]     = require("modulos.estados.resultado")
end


-- switch: troca a tela ativa
-- Chama leave() na tela anterior e enter() na nova tela
-- Argumentos extras são repassados para o enter() da nova tela

function GestorEstados.switch(name, ...)
    if estados[name] then
        -- Notifica a tela anterior que está saindo
        if atual and atual.leave then
            atual.leave()
        end

        atual     = estados[name]
        nomeAtual = name

        -- Notifica a nova tela que está entrando
        if atual.enter then
            atual.enter(...)
        end
    end
end


-- atualiza: repassa o delta time para a tela ativa

function GestorEstados.atualiza(dt)
    if atual and atual.atualiza then
        atual.atualiza(dt)
    end
end


-- desenha: repassa o comando de desenho para a tela ativa

function GestorEstados.desenha()
    if atual and atual.desenha then
        atual.desenha()
    end
end


-- mousepressed: repassa o clique do mouse para a tela ativa

function GestorEstados.mousepressed(x, y, button)
    if atual and atual.mousepressed then
        atual.mousepressed(x, y, button)
    end
end

-- keypressed: trata teclas globais e repassa para a tela ativa
-- ESC no menu fecha o jogo; ESC em outra tela volta ao menu

function GestorEstados.keypressed(key)
    if key == "escape" then
        if nomeAtual == "menu" then
            love.event.quit()  -- ESC no menu = fechar o jogo
        else
            GestorEstados.switch("menu")  -- ESC em outra tela = voltar ao menu
        end
        return
    end

    -- Repassa a tecla para o estado atual
    if atual and atual.keypressed then
        atual.keypressed(key)
    end
end

return GestorEstados