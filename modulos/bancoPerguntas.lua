-- BANCO DE PERGUNTAS: Reciclagem e Consumo Consciente
-- Baseado no documento "Roteiro de Perguntas V2" (BNCC - EF05CI05)
-- 40 perguntas sobre consumo consciente, descarte adequado, reutilização e reciclagem.
-- A alternativa correta é SEMPRE o índice 1 (embaralhamento feito em jogo.lua).

BancoPerguntas = {}

function BancoPerguntas.getTodas()
    return {
        {
            texto = "O que é consumo consciente?",
            opcoes = {
                "Comprar apenas o necessário avaliando o impacto ambiental.",
                "Comprar bastante coisas, desde que todas venham em sacolas recicláveis.",
                "Comprar tudo o que estiver na promoção para economizar dinheiro.",
                "Ir ao shopping de patins e de olhos fechados para não ver os preços.",
            },
            correta = 1,
            explicacao = "O consumo consciente foca em evitar excessos na origem, não apenas em remediar o descarte."
        },
        {
            texto = "Qual cor de lixeira da coleta seletiva é usada para descartar plásticos?",
            opcoes = {
                "Vermelha.",
                "Amarela, porque o plástico brilha como o metal.",
                "Verde, porque a maioria das garrafas de refrigerante são dessa cor.",
                "Cor-de-rosa com glitter para combinar com o estojo.",
            },
            correta = 1,
            explicacao = "Na padronização internacional e nacional, a cor vermelha representa os plásticos."
        },
        {
            texto = "Se você tem um brinquedo antigo que não usa mais, mas está em perfeito estado, o que deve fazer?",
            opcoes = {
                "Doar para outra criança ou instituição, estendendo seu ciclo de uso.",
                "Descartar imediatamente na lixeira vermelha para que vire plástico novo.",
                "Guardar trancado no armário para que ninguém mais mexa nele.",
                "Enterrar no quintal para ver se nasce uma árvore de brinquedos.",
            },
            correta = 1,
            explicacao = "A reutilização e doação vêm antes da reciclagem, pois evitam o gasto de energia de uma nova fabricação."
        },
        {
            texto = "Qual destas ações ajuda diretamente a reduzir a quantidade de lixo gerada na escola?",
            opcoes = {
                "Substituir copos plásticos por uma garrafinha retornável.",
                "Jogar todos os copos plásticos na lixeira orgânica após o recreio.",
                "Usar folhas de papel apenas para fazer desenhos nas duas páginas ao mesmo tempo.",
                "Comer os livros antigos da biblioteca no lanche da tarde.",
            },
            correta = 1,
            explicacao = "Diminuir o uso de itens descartáveis é a forma mais eficiente de redução primária."
        },
        {
            texto = "O que significa o termo \"Reciclar\"?",
            opcoes = {
                "Transformar um material descartado em matéria-prima para um produto novo.",
                "Limpar um pote de sorvete e usá-lo para guardar feijão na geladeira.",
                "Jogar o lixo na calçada para que o caminhão da prefeitura recolha.",
                "Ensinar o lixo de casa a andar de bicicleta sem rodinhas.",
            },
            correta = 1,
            explicacao = "Reciclar envolve transformação industrial ou artesanal da matéria, diferente de reutilizar."
        },
        {
            texto = "Qual das opções abaixo demora centenas de anos para se decompor na natureza?",
            opcoes = {
                "Uma garrafa pet de plástico.",
                "Uma caixa de papelão úmida.",
                "Uma casca de maçã jogada no jardim.",
                "Um soluço de fantasma em uma noite de tempestade.",
            },
            correta = 1,
            explicacao = "Os polímeros plásticos artificiais resistem intensamente à degradação natural por microrganismos."
        },
        {
            texto = "O papel e o papelão limpos devem ser descartados em qual lixeira colorida?",
            opcoes = {
                "Azul.",
                "Verde, porque o papel vem das árvores da floresta.",
                "Cinza, porque caixas de papelão costumam ser escuras.",
                "Na lixeira invisível que fica atrás da porta.",
            },
            correta = 1,
            explicacao = "A lixeira azul é o padrão estabelecido para papéis e papelões que não estejam engordurados."
        },
        {
            texto = "O que fazer com os restos de alimentos, como cascas de frutas e legumes crus?",
            opcoes = {
                "Destinar à compostagem para transformá-los em adubo orgânico.",
                "Jogar na lixeira amarela de metais para que derretam juntos.",
                "Lavar bem e guardar no congelador para sempre.",
                "Usar as cascas como meias para dar um perfume diferente aos pés.",
            },
            correta = 1,
            explicacao = "A compostagem recicla nutrientes orgânicos, devolvendo fertilidade ao solo."
        },
        {
            texto = "Por que não devemos jogar óleo de cozinha usado diretamente na pia?",
            opcoes = {
                "Porque ele contamina milhares de litros de água e entope a rede de esgoto.",
                "Porque o óleo derrete os canos de plástico instantaneamente.",
                "Porque o óleo evapora e polui o ar da cozinha com fumaça preta.",
                "Porque atrai alienígenas famintos procurando batata frita.",
            },
            correta = 1,
            explicacao = "O óleo cria uma película na água que impede a oxigenação, além de encarecer o tratamento do esgoto."
        },
        {
            texto = "Como podemos reutilizar uma caixa de sapatos vazia na escola?",
            opcoes = {
                "Customizando a caixa para criar um organizador de materiais escolares.",
                "Picando o papelão para usar como folha para escrever redações.",
                "Usando como sapato reserva caso o tênis principal molhe na chuva.",
                "Tentando enviar um colega pelo correio dentro dela.",
            },
            correta = 1,
            explicacao = "Reutilizar é dar uma nova função prática a um objeto sem alterar sua estrutura física original."
        },
        {
            texto = "Qual é o principal objetivo dos \"5 Rs\" da sustentabilidade?",
            opcoes = {
                "Reduzir o desperdício e minimizar o impacto ambiental das ações humanas.",
                "Reunir cinco tipos diferentes de lixeiras em todas as salas de aula.",
                "Decorar palavras difíceis que começam com a letra R para tirar dez.",
                "Fazer o som de um motor de trator velho: Rrrrrr!",
            },
            correta = 1,
            explicacao = "Os 5 Rs formam uma metodologia para repensar nossa relação com os recursos do planeta."
        },
        {
            texto = "O que deve ser descartado na lixeira marrom da coleta seletiva?",
            opcoes = {
                "Resíduos orgânicos, como restos de alimentos e folhas secas.",
                "Embalagens de papelão que tenham cor marrom.",
                "Pilhas, baterias e aparelhos eletrônicos velhos.",
                "O esconderijo secreto do bicho-papão durante o dia.",
            },
            correta = 1,
            explicacao = "A lixeira marrom gerencia exclusivamente os resíduos que podem sofrer decomposição biológica."
        },
        {
            texto = "Ao escovar os dentes, qual atitude demonstra o consumo consciente de água?",
            opcoes = {
                "Manter a torneira fechada enquanto escova os dentes.",
                "Abrir a torneira apenas na metade do fluxo durante todo o processo.",
                "Escovar os dentes usando um copo cheio de suco industrializado.",
                "Usar a água da piscina do vizinho com um canudo de três metros.",
            },
            correta = 1,
            explicacao = "Manter a torneira fechada poupa dezenas de litros de água potável tratada a cada escovação."
        },
        {
            texto = "Qual destes materiais deve ser coletado na lixeira amarela?",
            opcoes = {
                "Metais, como latas de alumínio e tampinhas de garrafa metálicas.",
                "Papéis amarelos e caixas de suco degradadas.",
                "Vidros de conserva quebrados ou inteiros.",
                "Queijo prato que passou da data de validade.",
            },
            correta = 1,
            explicacao = "A lixeira amarela serve para centralizar os metais, facilitando a triagem nas cooperativas."
        },
        {
            texto = "O que significa \"Reduzir\" na prática do consumo consciente?",
            opcoes = {
                "Comprar menos produtos e escolher itens com menos embalagens descartáveis.",
                "Guardar as compras em sacolas menores para parecer que comprou pouco.",
                "Deixar de comer o almoço para diminuir o tamanho do prato.",
                "Andar agachado pela escola para parecer menor que os colegas.",
            },
            correta = 1,
            explicacao = "Reduzir consiste em diminuir a geração de resíduos no momento da decisão de compra."
        },
        {
            texto = "Qual é a melhor opção ecológica para carregar as compras do supermercado?",
            opcoes = {
                "Sacolas de pano ou lona retornáveis e laváveis.",
                "Sacolas plásticas comuns, contanto que você use duas para não rasgar.",
                "Levar todos os produtos soltos equilibrados nos braços até o carro.",
                "Treinar uma equipe de formigas carregadoras para levar os produtos.",
            },
            correta = 1,
            explicacao = "Sacolas retornáveis duram anos e quebram a dependência de plásticos de uso único."
        },
        {
            texto = "Onde devemos descartar corretamente pilhas e baterias que não funcionam mais?",
            opcoes = {
                "Em postos de coleta específicos em supermercados ou lojas de eletrônicos.",
                "Na lixeira amarela de metais, pois elas possuem carcaça de metal.",
                "No lixo comum de casa, embrulhadas em uma sacola plástica bem forte.",
                "No bolso do casaco para ver se você ganha superpoderes elétricos.",
            },
            correta = 1,
            explicacao = "Pilhas contêm metais pesados tóxicos. Elas exigem logística reversa e descarte especializado."
        },
        {
            texto = "Qual o destino ideal para papéis escolares que foram escritos apenas de um lado?",
            opcoes = {
                "Reaproveitar o verso limpo como folha de rascunho antes de descartar.",
                "Jogar na lixeira azul imediatamente para liberar espaço na mochila.",
                "Amassar bem e jogar no chão para brincar de basquete de lixo.",
                "Comer as folhas limpas para ver se a matéria entra na cabeça mais rápido.",
            },
            correta = 1,
            explicacao = "Maximizar o uso de um recurso antes do descarte é um pilar essencial da sustentabilidade."
        },
        {
            texto = "Para que serve a lixeira verde no sistema de coleta seletiva?",
            opcoes = {
                "Para o descarte exclusivo de embalagens e objetos de vidro.",
                "Para descartar folhas secas, grama cortada e galhos de árvores.",
                "Para guardar cadernos antigos que tenham a capa verde.",
                "Para prender os duendes que escondem o pote de ouro no fim do arco-íris.",
            },
            correta = 1,
            explicacao = "O vidro é infinitamente reciclável, desde que separado corretamente na lixeira verde."
        },
        {
            texto = "Por que o desperdício de alimentos prejudica o equilíbrio do planeta?",
            opcoes = {
                "Porque desperdiça toda a água, terra e energia usadas na produção da comida.",
                "Porque a comida no lixo atrai chuva ácida diretamente para a região.",
                "Porque o lixão fica muito pesado e pode afundar a cidade inteira.",
                "Porque a comida esquecida pode ganhar vida e tentar dominar a geladeira.",
            },
            correta = 1,
            explicacao = "A produção de alimentos consome grande parte dos recursos hídricos mundiais; jogá-los fora anula esse esforço."
        },
        {
            texto = "O que podemos fazer com pneus velhos para evitar que acumulem água da chuva?",
            opcoes = {
                "Entregá-los para reciclagem ou reutilizá-los como vasos e balanços.",
                "Furar o pneu todo e deixá-lo jogado no fundo do quintal da escola.",
                "Queimar o pneu em um espaço aberto para que ele desapareça no ar.",
                "Tentar comer o pneu achando que é um donut gigante de chocolate.",
            },
            correta = 1,
            explicacao = "Pneus abandonados acumulam água e viram criadouros perfeitos para o mosquito da dengue."
        },
        {
            texto = "Qual é a principal vantagem de escolher produtos que possuem embalagem tipo \"Refil\"?",
            opcoes = {
                "Reduz a quantidade total de plástico produzida, reaproveitando o frasco antigo.",
                "O produto que vem dentro do refil é sempre de qualidade muito superior.",
                "O refil vem acompanhado de brindes e brinquedos de plástico colecionáveis.",
                "Você ganha o direito de gritar \"REFIL!\" bem alto no meio do supermercado.",
            },
            correta = 1,
            explicacao = "Embalagens refil utilizam menos matéria-prima em sua fabricação em comparação com frascos rígidos."
        },
        {
            texto = "O que caracteriza o chamado \"lixo eletrônico\"?",
            opcoes = {
                "Eletrodomésticos, celulares, pilhas e computadores quebrados ou obsoletos.",
                "Mensagens de e-mail indesejadas que ficam guardadas na caixa de entrada.",
                "Jogos de videogame digitais que foram deletados da memória do console.",
                "Robôs de limpeza que se rebelam e começam a jogar sujeira na sala.",
            },
            correta = 1,
            explicacao = "O lixo eletrônico (e-waste) possui componentes químicos complexos e exige descarte próprio."
        },
        {
            texto = "Qual destas atitudes ajuda a economizar energia elétrica de forma consciente na escola?",
            opcoes = {
                "Desligar as luzes e o ar-condicionado ao sair da sala de aula vazia.",
                "Deixar as luzes acesas, mas desligar os computadores puxando o fio.",
                "Usar a sala de aula no escuro total durante o dia inteiro, mesmo na chuva.",
                "Piscar os olhos muito rápido para tentar iluminar o caderno com eletricidade.",
            },
            correta = 1,
            explicacao = "Combater o desperdício em ambientes coletivos vazios reduz significativamente a pegada energética."
        },
        {
            texto = "Como podemos evitar o desperdício de materiais escolares no encerramento do ano letivo?",
            opcoes = {
                "Selecionar cadernos, lápis e estojos em bom estado para usar no próximo ano.",
                "Guardar tudo em uma caixa no sótão e comprar materiais novos idênticos.",
                "Jogar todas as folhas escritas pela janela para comemorar as férias.",
                "Enterrar o estojo no parquinho para ver se ele vira um fóssil pré-histórico.",
            },
            correta = 1,
            explicacao = "A reutilização de materiais escolares poupa recursos das famílias e diminui a demanda industrial."
        },
        {
            texto = "O que não deve ser descartado na lixeira de recicláveis secos comuns?",
            opcoes = {
                "Papel higiênico usado, lenços de papel e fraldas descartáveis.",
                "Latas de suco vazias, mesmo que tenham resíduos mínimos por dentro.",
                "Caixas de papelão amassadas e revistas velhas sem utilidade.",
                "Uma meia velha furada que você usou para limpar o focinho do cachorro.",
            },
            correta = 1,
            explicacao = "Resíduos sanitários e de higiene pessoal são rejeitos perigosos e não entram no ciclo de reciclagem."
        },
        {
            texto = "Qual é o maior impacto gerado pelo descarte incorreto de plástico nos oceanos?",
            opcoes = {
                "Animais marinhos ingerem o plástico confundindo com alimento e morrem.",
                "A água do mar perde o sal e vira água doce por causa dos compostos químicos.",
                "Os peixes começam a usar as sacolas plásticas como fantasias para se esconder.",
                "Os tubarões ficam presos dentro de garrafas pet minúsculas e perdem os dentes.",
            },
            correta = 1,
            explicacao = "A poluição por plásticos e microplásticos devasta ecossistemas marinhos e afeta a cadeia alimentar."
        },
        {
            texto = "Por que devemos amassar e desmontar as caixas de papelão antes de descartá-las?",
            opcoes = {
                "Para reduzir o volume ocupado nas lixeiras e otimizar o transporte da coleta.",
                "Para provar que o papelão está limpo e pode ser molhado sem problemas.",
                "Porque o papelão reciclado só funciona se estiver totalmente amassado.",
                "Para fazer uma caixa de geladeira gigante caber dentro de uma caixa de fósforos.",
            },
            correta = 1,
            explicacao = "Otimizar o espaço físico diminui o número de viagens dos caminhões, reduzindo emissão de gases."
        },
        {
            texto = "Qual é a principal função social e ambiental dos catadores de materiais recicláveis?",
            opcoes = {
                "Coletar, triar e destinar os resíduos para as indústrias de reciclagem.",
                "Fiscalizar se as pessoas nas calçadas estão jogando lixo orgânico na rua.",
                "Recolher papéis velhos exclusivamente para fazer dobraduras e artesanatos.",
                "Procurar mapas de tesouros piratas perdidos dentro dos sacos de lixo.",
            },
            correta = 1,
            explicacao = "Os catadores e cooperativas são a base da logística reversa e da reciclagem efetiva no Brasil."
        },
        {
            texto = "O que fazer se o seu bairro não conta com o serviço de coleta seletiva porta a porta?",
            opcoes = {
                "Separar os materiais e levá-los até um Ponto de Entrega Voluntária (PEV).",
                "Misturar tudo com o lixo comum, já que a prefeitura não oferece o serviço.",
                "Queimar os plásticos e papéis no quintal para não acumular volume em casa.",
                "Cavar um túnel profundo no quintal até o Japão para jogar os plásticos lá.",
            },
            correta = 1,
            explicacao = "Na ausência de coleta domiciliar, o cidadão deve buscar postos de entrega para exercer a responsabilidade compartilhada."
        },
        {
            texto = "O que significa o conceito de \"Repensar\" dentro dos hábitos de consumo diários?",
            opcoes = {
                "Analisar criticamente se realmente precisamos de algo antes de efetuar a compra.",
                "Pensar duas vezes antes de fazer a lição de casa de Ciências sobre meio ambiente.",
                "Tentar adivinhar o preço de todos os produtos do supermercado sem olhar a etiqueta.",
                "Ficar encarando a parede da cozinha até esquecer o que ia comer no lanche.",
            },
            correta = 1,
            explicacao = "Repensar é o primeiro passo para evitar o consumo por impulso e o desperdício sistemático."
        },
        {
            texto = "Por que roupas e sapatos rasgados ou pequenos não devem ir para a lixeira comum?",
            opcoes = {
                "Tecidos podem ser doados, customizados ou desfiados para virar novos panos.",
                "Roupas no lixão derretem e se transformam em poças perigosas de tinta colorida.",
                "Sapatos velhos jogados fora quebram as engrenagens dos caminhões de lixo.",
                "Eles podem ganhar vida durante a noite e voltar andando para o seu guarda-roupa.",
            },
            correta = 1,
            explicacao = "A indústria têxtil consome muitos recursos. Prolongar a vida útil de panos reduz a pegada ecológica."
        },
        {
            texto = "Se um copo ou prato de vidro quebrar na cozinha, qual o procedimento correto de descarte?",
            opcoes = {
                "Embrulhar os cacos em jornal ou colocá-los dentro de uma garrafa pet cortada.",
                "Jogar os cacos diretamente no saco de lixo plástico transparente para ficar visível.",
                "Varrer os cacos para debaixo do tapete ou do fogão para ninguém pisar.",
                "Tentar colar os cacos com fita adesiva escolar e continuar bebendo água nele.",
            },
            correta = 1,
            explicacao = "Embalar materiais cortantes de forma rígida evita acidentes graves com os garis e coletores de lixo."
        },
        {
            texto = "O que caracteriza um produto como sendo \"biodegradável\"?",
            opcoes = {
                "Ele se decompõe rapidamente na natureza através da ação de microrganismos vivos.",
                "Ele nunca estraga, permanecendo intacto mesmo sob o sol e chuva intensos.",
                "Ele foi fabricado por robôs industriais utilizando inteligência artificial biológica.",
                "Ele muda de cor e brilha no escuro se você assoprar bem forte.",
            },
            correta = 1,
            explicacao = "Materiais biodegradáveis se reintegram ao meio ambiente sem deixar resíduos tóxicos persistentes."
        },
        {
            texto = "Qual a melhor forma de aproveitar as folhas em branco restantes nos cadernos do ano anterior?",
            opcoes = {
                "Juntar as folhas limpas para criar um bloco de desenho ou caderno de rascunhos.",
                "Arrancar todas as folhas e usá-las para acender a churrasqueira no final de semana.",
                "Deixar o caderno antigo guardado na gaveta sem mexer até as folhas ficarem amarelas.",
                "Cortar em pedacinhos minúsculos para usar como papel higiênico de emergência.",
            },
            correta = 1,
            explicacao = "A reciclagem do papel consome água e energia; reutilizar as folhas diretamente poupa esse processo."
        },
        {
            texto = "O que acontece com o plástico coletado quando ele chega a uma fábrica de reciclagem?",
            opcoes = {
                "É higienizado, triturado e derretido para virar matéria-prima de novos objetos.",
                "É lavado e costurado para se transformar em roupas térmicas de inverno.",
                "É enterrado sob o chão da fábrica para que vire petróleo cru novamente.",
                "É transformado em chiclete mastigável com sabor artificial de morango e menta.",
            },
            correta = 1,
            explicacao = "O processo mecânico transforma o plástico em grânulos (pellets) prontos para a indústria."
        },
        {
            texto = "Por que as sacolas plásticas descartáveis de supermercado são alvo de restrições em várias cidades?",
            opcoes = {
                "Voam facilmente com o vento, entopem bueiros e causam enchentes urbanas.",
                "Elas rasgam se você colocar mais de um caderno dentro, sendo inúteis para estudantes.",
                "São feitas de um material radioativo que queima as mãos se carregadas por muito tempo.",
                "Elas têm medo de carregar melancias pesadas e começam a chorar no caminho.",
            },
            correta = 1,
            explicacao = "A leveza e o descarte em massa das sacolas plásticas geram sérios problemas na infraestrutura de drenagem."
        },
        {
            texto = "Qual o principal benefício de construir brinquedos com sucata e recicláveis?",
            opcoes = {
                "Exercita a criatividade e evita a compra de novos brinquedos industriais de plástico.",
                "Garante que você ganhe uma nota dez automática em todas as disciplinas da escola.",
                "O brinquedo feito de sucata fica completamente invisível para seus irmãos não pegarem.",
                "O brinquedo ganha superpoderes mecânicos e faz toda a sua lição de casa à noite.",
            },
            correta = 1,
            explicacao = "O brinquedo de sucata promove o ecodesign lúdico, mostrando que resíduos possuem valor e utilidade."
        },
        {
            texto = "O que mede o indicador conhecido como \"Pegada Ecológica\"?",
            opcoes = {
                "A quantidade de recursos naturais necessários para sustentar o estilo de vida de uma pessoa.",
                "O tamanho exato do pé de uma pessoa em centímetros para comprar calçados ecológicos.",
                "A marca física deixada por dinossauros herbívoros em solos de florestas preservadas.",
                "O rastro de lama molhada que você deixa no piso limpo que sua mãe acabou de lavar.",
            },
            correta = 1,
            explicacao = "A pegada ecológica é uma ferramenta de contabilidade ambiental que avalia a demanda humana sobre a biosfera."
        },
        {
            texto = "Qual destas propostas representa uma solução coletiva eficaz para o consumo consciente na escola?",
            opcoes = {
                "Organizar mutirões de coleta seletiva e campanhas internas contra o desperdício.",
                "Proibir que qualquer aluno traga lanche de casa para não gerar embalagens na escola.",
                "Fazer uma greve de silêncio absoluta durante todo o período dentro do colégio.",
                "Expulsar da sala o colega que usar uma caneta de cor azul em vez de preta.",
            },
            correta = 1,
            explicacao = "Soluções coletivas engajam a comunidade escolar, transformando hábitos individuais através de ações estruturadas."
        },
    }
end

return BancoPerguntas