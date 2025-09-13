-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Tempo de geração: 13/09/2025 às 14:18
-- Versão do servidor: 8.4.0
-- Versão do PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `odonto`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `questions`
--

CREATE TABLE `questions` (
  `id` int NOT NULL,
  `pergunta` text NOT NULL,
  `opcao1` varchar(255) NOT NULL,
  `opcao2` varchar(255) NOT NULL,
  `opcao3` varchar(255) NOT NULL,
  `opcao4` varchar(255) NOT NULL,
  `resposta_correta` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `questions`
--

INSERT INTO `questions` (`id`, `pergunta`, `opcao1`, `opcao2`, `opcao3`, `opcao4`, `resposta_correta`) VALUES
(1, 'Qual o maior dente humano em comprimento total?', 'Canino superior', 'Canino inferior', 'Primeiro molar superior', 'Segundo molar inferior', 2),
(2, 'Qual é a estrutura anatômica que fixa o dente ao osso alveolar?', 'Esmalte', 'Polpa', 'Cemento', 'Ligamento periodontal', 4),
(3, 'O esmalte dentário é formado principalmente por qual mineral?', 'Hidroxiapatita', 'Fosfato de cálcio', 'Carbonato de cálcio', 'Fluoreto', 1),
(4, 'Qual dente possui duas cúspides bem definidas e uma forma de coroa semelhante à de um dente molar?', 'Incisivo lateral', 'Canino superior', 'Primeiro pré-molar', 'Segundo molar', 3),
(5, 'Qual é o nome da camada mais interna de tecido encontrada no dente?', 'Polpa', 'Cemento', 'Dentina', 'Esmalte', 1),
(6, 'O primeiro molar permanente geralmente irrompe em que idade?', '4-5 anos', '6-7 anos', '8-9 anos', '10-11 anos', 2),
(7, 'Qual dente é conhecido como \"dente do siso\"?', 'Primeiro molar', 'Segundo molar', 'Terceiro molar', 'Primeiro pré-molar', 3),
(8, 'Qual parte do dente está acima da gengiva e visível na cavidade oral?', 'Raiz', 'Coroa', 'Ápice', 'Cemento', 2),
(9, 'Qual o número total de dentes em uma dentição permanente normal?', '28', '30', '32', '34', 3),
(10, 'Os incisivos centrais superiores têm qual formato principal de coroa?', 'Triangular', 'Oval', 'Retangular', 'Trapezoidal', 3),
(11, 'Qual é a principal causa da doença periodontal?', 'Má oclusão dental', 'Higiene oral inadequada', 'Uso excessivo de medicamentos', 'Dieta rica em açúcares', 2),
(12, 'Qual é o principal objetivo do tratamento periodontal?', 'Remoção de dentes comprometidos', 'Controle da placa bacteriana', 'Restauração de dentes cariados', 'Alinhamento dentário', 2),
(13, 'Qual é a principal característica da gengivite?', 'Perda óssea', 'Recessão gengival', 'Inflamação sem perda óssea', 'Formação de bolsas periodontais', 3),
(14, 'Qual é o principal fator de risco para a periodontite?', 'Tabagismo', 'Uso de aparelho ortodôntico', 'Consumo de alimentos ácidos', 'Histórico de cáries dentárias', 1),
(15, 'Qual é a profundidade normal da bolsa periodontal em dentes saudáveis?', '1-2 mm', '3-4 mm', '5-6 mm', '7-8 mm', 1),
(16, 'Qual é o principal objetivo da raspagem e alisamento radicular?', 'Remoção de cáries', 'Remoção de tártaro e alisamento da superfície radicular', 'Alinhamento dentário', 'Clareamento dental', 2),
(17, 'Qual é a principal característica da periodontite agressiva?', 'Progressão lenta e estável', 'Progressão rápida e destrutiva', 'Ausência de sintomas', 'Presença de dor intensa', 2),
(18, 'Qual é o principal objetivo da cirurgia periodontal?', 'Remoção de dentes comprometidos', 'Correção de defeitos ósseos e gengivais', 'Clareamento dental', 'Alinhamento dentário', 2),
(19, 'Qual é a principal função do ligamento periodontal?', 'Fixar o dente ao osso alveolar', 'Produzir esmalte dental', 'Produzir saliva', 'Absorver nutrientes', 1),
(20, 'Qual é a principal característica da periodontite crônica?', 'Progressão rápida e destrutiva', 'Progressão lenta e estável', 'Ausência de sintomas', 'Presença de dor intensa', 2),
(21, 'Qual é o principal objetivo da manutenção periodontal?', 'Remoção de dentes comprometidos', 'Controle da placa bacteriana e prevenção de recidivas', 'Clareamento dental', 'Alinhamento dentário', 2),
(22, 'Qual é a principal característica da gengivite ulcerativa necrosante?', 'Presença de dor intensa', 'Formação de abscessos', 'Necrose da papila interdental', 'Formação de bolsas periodontais profundas', 3),
(23, 'Qual é o principal fator de risco para a gengivite?', 'Tabagismo', 'Higiene oral inadequada', 'Consumo excessivo de alimentos ácidos', 'Histórico de cáries dentárias', 2),
(24, 'Qual é a principal função da saliva na saúde periodontal?', 'Neutralizar ácidos', 'Remover tártaro', 'Clarear dentes', 'Produzir esmalte dental', 1),
(25, 'Qual é a principal característica da periodontite necrosante?', 'Presença de dor intensa', 'Formação de abscessos', 'Necrose da papila interdental', 'Formação de bolsas periodontais profundas', 3),
(26, 'Qual é o principal objetivo da terapia antimicrobiana na periodontia?', 'Remoção de cáries', 'Controle da placa bacteriana', 'Clareamento dental', 'Alinhamento dentário', 2),
(27, 'Qual é a principal característica da periodontite associada a doenças sistêmicas?', 'Progressão rápida e destrutiva', 'Progressão lenta e estável', 'Ausência de sintomas', 'Presença de dor intensa', 1),
(28, 'Qual é o principal objetivo da terapia periodontal não cirúrgica?', 'Remoção de dentes comprometidos', 'Controle da placa bacteriana e redução da inflamação', 'Clareamento dental', 'Alinhamento dentário', 2),
(29, 'Qual é a principal característica da periodontite em pacientes imunocomprometidos?', 'Progressão rápida e destrutiva', 'Progressão lenta e estável', 'Ausência de sintomas', 'Presença de dor intensa', 1),
(30, 'Qual é o principal objetivo da terapia periodontal cirúrgica?', 'Remoção de dentes comprometidos', 'Correção de defeitos ósseos e gengivais', 'Clareamento dental', 'Alinhamento dentário', 2),
(31, 'Qual das alternativas é considerada uma condição pré-patológica para o desenvolvimento de doença periodontal?', 'Tabagismo', 'Uso de aparelhos ortodônticos', 'Higiene oral inadequada', 'Diabetes mellitus', 4),
(32, 'O que caracteriza a doença periodontal de início precoce?', 'Idade avançada do paciente', 'Progressão rápida da doença', 'Aparecimento de bolsas periodontais profundas', 'Presença de necrose gengival', 2),
(33, 'Qual dos seguintes fatores contribui para a formação de tártaro dental?', 'Consumo excessivo de açúcar', 'Acúmulo de placa bacteriana mineralizada', 'Uso de medicamentos', 'Excesso de escovação', 2),
(34, 'O que ocorre quando a periodontite não é tratada adequadamente?', 'Aparecimento de cáries dentárias', 'Aumento da mobilidade dentária e perda óssea', 'Clareamento dental', 'Formação de abscessos no tecido gengival', 2),
(35, 'Qual é o exame radiográfico mais utilizado para avaliar a perda óssea em pacientes com doença periodontal?', 'Radiografia panorâmica', 'Tomografia computadorizada', 'Radiografia periapical', 'Radiografia oclusal', 3),
(36, 'O que é a \"célula de defesa\" mais presente na inflamação periodontal?', 'Neutrófilo', 'Macrófago', 'Linfócito', 'Célula dendrítica', 1),
(37, 'A qual estágio da periodontite corresponde a presença de perda óssea moderada?', 'Gengivite', 'Periodontite leve', 'Periodontite moderada', 'Periodontite avançada', 3),
(38, 'O que é mais eficaz no controle de doenças periodontais em pacientes fumantes?', 'Uso de antibióticos', 'Raspagem e alisamento radicular', 'Remoção de dentes comprometidos', 'Uso de laser terapêutico', 2),
(39, 'Qual dos seguintes aspectos é um dos sinais clínicos típicos da gengivite?', 'Dor ao mastigar', 'Recessão gengival', 'Gengiva vermelha e inchada', 'Mobilidade dentária', 3),
(40, 'Quais são os dois tipos principais de periodontite?', 'Aguda e crônica', 'Localizada e generalizada', 'Agressiva e crônica', 'Crônica e leve', 3),
(41, 'A bolsa periodontal é um sinal clínico característico de qual condição?', 'Gengivite', 'Periodontite', 'Cárie dental', 'Abscesso dentário', 2),
(42, 'Qual é a principal consequência da doença periodontal não tratada em longo prazo?', 'Cárie profunda', 'Perda dos dentes', 'Clareamento dental', 'Dor de dente constante', 2),
(43, 'Qual dos fatores abaixo é um fator de risco modificável para a doença periodontal?', 'Idade avançada', 'Tabagismo', 'Gênero', 'Genética', 2),
(44, 'Em qual situação ocorre a perda óssea alveolar em casos de doença periodontal?', 'Gengiva saudável', 'Presença de bolsas periodontais', 'Aparecimento de cáries', 'Não há perda óssea associada', 2),
(45, 'A presença de bolsas periodontais profundas está associada a qual condição?', 'Gengivite', 'Periodontite avançada', 'Periodontite inicial', 'Cárie dental', 2),
(46, 'O que é recomendado para pacientes com periodontite agressiva?', 'Uso de antibióticos e raspagem', 'Uso de clareadores dentais', 'Tratamento ortodôntico', 'Uso de radioterapia', 1),
(47, 'Qual é o papel da enxertia óssea na periodontia?', 'Reduzir a inflamação gengival', 'Promover a regeneração do osso alveolar', 'Clarear dentes manchados', 'Substituir dentes perdidos', 2),
(48, 'Em relação à periodontite, qual das seguintes afirmações é verdadeira?', 'A perda óssea é irreversível', 'Pode ser tratada com a aplicação de flúor', 'É causada apenas pela presença de bactérias', 'Não há risco de perda dentária', 1),
(49, 'A profilaxia periodontal em um paciente saudável deve incluir qual procedimento?', 'Aplicação de antibióticos', 'Raspagem e alisamento radicular', 'Técnicas de escovação e uso de fio dental', 'Remoção de dentes saudáveis', 3),
(50, 'Qual é o tratamento inicial mais comum para pacientes com periodontite?', 'Cirurgia periodontal', 'Raspagem e alisamento radicular', 'Aplicação de flúor', 'Clareamento dental', 2),
(51, 'Qual é a relação entre diabetes e doença periodontal?', 'Diabetes é uma causa direta da periodontite', 'Diabetes pode agravar a doença periodontal', 'Diabetes impede a formação de tártaro', 'Diabetes não tem impacto na saúde periodontal', 2),
(52, 'Qual é o principal objetivo do tratamento endodôntico?', 'Remover cárie dental', 'Restaurar a estética dental', 'Salvar um dente comprometido, preservando sua função', 'Eliminar a dor dental', 3),
(53, 'Qual é o nome do espaço dentro da raiz do dente que contém os nervos e vasos sanguíneos?', 'Dentina', 'Coroa dentária', 'Polpa dental', 'Ligamento periodontal', 3),
(54, 'O que caracteriza a pulpíte?', 'Inflamação da polpa dental', 'Perda de esmalte dental', 'Infeção do ligamento periodontal', 'Cárie profunda', 1),
(55, 'Qual é a causa mais comum de dor dentária aguda relacionada à endodontia?', 'Cárie profunda', 'Gengivite', 'Recessão gengival', 'Periodontite', 1),
(56, 'Qual é a técnica utilizada para limpar os canais radiculares durante o tratamento endodôntico?', 'Raspagem e alisamento radicular', 'Endodontia conservadora', 'Sondagem periodontal', 'Instrumentação e irrigação', 4),
(57, 'O que é obturação do canal radicular?', 'Remoção da cárie dental', 'Preenchimento do canal radicular com material biocompatível', 'Aplicação de flúor', 'Retirada da polpa dental', 2),
(58, 'Quais são os materiais mais comuns utilizados para a obturação dos canais radiculares?', 'Amálgama e resina composta', 'Guta-percha e cimento endodôntico', 'Porcelana e resina composta', 'Cimento de ionômero de vidro e prata', 2),
(59, 'Qual é o principal sinal clínico de necrose da polpa dental?', 'Dor intermitente', 'Dor contínua e intensa', 'Ausência de dor', 'Inchaço gengival', 2),
(60, 'Qual é o nome do procedimento endodôntico realizado quando há infecção nos canais radiculares?', 'Tratamento de canal', 'Extração dentária', 'Raspagem periodontal', 'Enxerto ósseo', 1),
(61, 'O que caracteriza uma infecção endodôntica crônica?', 'Presença de dor intensa e súbita', 'Formação de abscesso no dente afetado', 'Ausência de dor e lesões visíveis', 'Infecção sem sinais clínicos', 2),
(62, 'Qual é o primeiro passo no tratamento endodôntico?', 'Obturação do canal', 'Abertura do acesso ao canal radicular', 'Aplicação de laser terapêutico', 'Remoção da polpa dental', 2),
(63, 'Qual é a causa mais comum de falha do tratamento endodôntico?', 'Uso de material inadequado para obturação', 'Descontinuidade na irrigação do canal radicular', 'Falta de diagnóstico correto', 'Reinfeção ou fratura do dente tratado', 4),
(64, 'O que é a endodontia retratada?', 'Reparo de dentes quebrados', 'Tratamento de canal de dente sem polpa', 'Retentativa de tratamento de canal que falhou', 'Tratamento para dentes com cárie superficial', 3),
(65, 'O que é uma fratura vertical de raiz?', 'Fratura na parte da coroa do dente', 'Fratura na parte da raiz do dente', 'Quebra do esmalte dental', 'Deslocamento do dente', 2),
(66, 'Quando a polpa dental é removida, o que acontece com a sensibilidade do dente?', 'A sensibilidade aumenta', 'O dente perde a sensibilidade', 'A sensibilidade se mantém a mesma', 'A sensibilidade varia dependendo do material utilizado', 2),
(67, 'Qual é a principal diferença entre a endodontia e a periodontia?', 'A endodontia trata problemas da polpa dental e dos canais radiculares, enquanto a periodontia trata as doenças das gengivas e dos tecidos ao redor dos dentes', 'A endodontia se preocupa com a estética dental', 'A endodontia trata as cáries', 'Não há diferença entre as duas', 1),
(68, 'Qual é a principal função da radiografia no tratamento endodôntico?', 'Determinar o grau de infecção', 'Localizar a cárie dental', 'Avaliar a profundidade da lesão dental', 'Verificar a extensão do canal radicular e a presença de infecção', 4),
(69, 'Em um tratamento de canal, qual é o objetivo da irrigação do canal?', 'Limpar o dente', 'Eliminar bactérias e resíduos do canal', 'Higienizar a gengiva', 'Fortalecer a raiz dental', 2),
(70, 'O que é uma apicectomia?', 'Abertura da coroa dental', 'Extração do dente afetado', 'Remoção da ponta da raiz com ou sem tratamento do canal', 'Tratamento com laser dental', 3),
(71, 'Qual é a principal complicação de um tratamento endodôntico mal executado?', 'Necrose dos dentes adjacentes', 'Fraturas dentárias', 'Perda óssea e abscessos', 'Formação de cáries nos dentes vizinhos', 3),
(72, 'Qual é a principal vantagem de um tratamento endodôntico bem-sucedido?', 'Prevenir a perda do dente', 'Restaurar o esmalte dental', 'Diminuir o tempo de tratamento', 'Melhorar a estética dental', 1),
(73, 'Qual é o principal objetivo do procedimento de desinfecção no tratamento endodôntico?', 'Eliminar a cárie dental', 'Reduzir a dor no paciente', 'Eliminar a infecção bacteriana no canal', 'Restaurar a estética dental', 3),
(74, 'Em que situação é indicado o uso de laser no tratamento endodôntico?', 'Na remoção de cáries superficiais', 'Para estimular o crescimento ósseo', 'Na desinfecção de canais radiculares', 'Na aplicação de fluor', 3),
(75, 'Qual das opções é considerada a maior complicação ao realizar um tratamento de canal?', 'Cárie profunda', 'Fratura do dente', 'Perda óssea ao redor do dente', 'Perfuração do canal radicular', 4),
(76, 'O que caracteriza um abscesso periapical?', 'Infecção do ligamento periodontal', 'Inflamação da polpa dental', 'Infecção ao redor da raiz do dente', 'Formação de cárie profunda', 3),
(77, 'Quais são os tipos de dentes mais comuns a serem tratados com endodontia?', 'Dentes posteriores', 'Dentes anteriores', 'Dentes do siso', 'Dentes com dentes adjacentes saudáveis', 1),
(78, 'O que deve ser feito se a obturação do canal radicular se mostrar inadequada?', 'Reiniciar o tratamento com antibióticos', 'Fazer uma apicectomia', 'Refazer o tratamento de canal ou realizar a endodontia retratada', 'Realizar uma extração do dente', 3),
(79, 'Qual é o principal material utilizado para selar o canal radicular?', 'Cemento de ionômero de vidro', 'Cera dental', 'Guta-percha', 'Resina composta', 3),
(80, 'Qual é o nome do tratamento realizado quando o dente apresenta uma fratura na raiz?', 'Tratamento de canal', 'Apicectomia', 'Endodontia retratada', 'Tratamento de restauração', 2),
(81, 'Em um tratamento de canal, qual é o material mais utilizado para a formação do preenchimento final?', 'Amálgama', 'Resina composta', 'Guta-percha', 'Cimento resinoso', 3),
(82, 'Qual é a principal indicação para a realização de uma apicectomia?', 'Quando o dente apresenta cárie profunda', 'Quando a fratura da coroa é irreparável', 'Quando o canal radicular não pode ser tratado adequadamente', 'Quando a polpa está saudável', 3),
(83, 'O que caracteriza a síndrome de dor pós-tratamento endodôntico?', 'Dor intensa e constante após a realização do tratamento', 'Dor intermitente antes do tratamento', 'Ausência de dor após o tratamento', 'Dor no dente adjacente ao tratado', 1),
(84, 'Qual é o principal papel do dentista ao realizar a instrumentação do canal radicular?', 'Reduzir o tamanho do dente', 'Eliminar os tecidos necróticos e as bactérias do canal', 'Aumentar o tamanho do dente', 'Melhorar a estética do dente tratado', 2),
(85, 'O que deve ser feito quando uma perfuração do canal radicular ocorre durante o tratamento?', 'Ignorar a perfuração', 'Realizar uma cirurgia de remoção do dente', 'Selar a perfuração com material adequado e continuar o tratamento', 'Substituir o dente por um implante', 3),
(86, 'Qual é a razão principal para o aparecimento de dor após um tratamento de canal?', 'Fratura do dente', 'Infeção persistente ou inadequada obturação', 'Cárie profunda não removida', 'Uso excessivo de medicamentos', 2),
(87, 'Qual é o principal fator de risco para o desenvolvimento de infecções após um tratamento endodôntico?', 'Uso de resina composta', 'Inadequada desinfecção do canal radicular', 'Uso de materiais de preenchimento', 'Tratamento de dentes posteriores', 2),
(88, 'Em que situação o tratamento endodôntico pode falhar?', 'Quando não há dor', 'Quando a cárie é superficial', 'Quando o dente tem a raiz muito curvada', 'Quando o paciente não segue as orientações pós-tratamento', 3),
(89, 'Qual é o principal indicativo para realizar o exame radiográfico durante o tratamento de canal?', 'Avaliar a perda óssea', 'Localizar a cárie dental', 'Verificar a profundidade da lesão e o estado do canal radicular', 'Ajustar a restauração final', 3),
(90, 'Quais complicações podem ocorrer caso o tratamento endodôntico não seja realizado adequadamente?', 'Clareamento dental', 'Fraturas e reinfeções', 'Cárie no dente adjacente', 'Aumento da mobilidade dentária', 2),
(91, 'O que é a endodontia conservadora?', 'Tratamento de dentes em estágio avançado de cárie', 'Uso de materiais alternativos para tratamentos radiculares', 'Tratamento de dentes com polpa saudável ou minimamente comprometida', 'Enxerto ósseo para fixação dos dentes', 3),
(92, 'Quais são as principais causas de insucesso do tratamento endodôntico?', 'Uso de materiais inadequados', 'Fraturas e infecção persistente', 'Excesso de escovação', 'Lesões nas gengivas adjacentes', 2),
(93, 'Qual é a principal indicação para uma cirurgia bucomaxilofacial?', 'Remoção de dentes impactados', 'Correção de deformidades faciais', 'Tratamento de cáries dentárias', 'Tratamento de lesões gengivais', 2),
(94, 'Qual é o principal objetivo da cirurgia ortognática?', 'Restaurar a estética dentária', 'Corrigir a posição dos dentes e ossos da face', 'Reduzir a dor facial', 'Prevenir cáries dentárias', 2),
(95, 'Quais são as principais complicações pós-operatórias em uma cirurgia bucomaxilofacial?', 'Dor e inchaço', 'Perda de dentes', 'Deslocamento do maxilar', 'Cárie nos dentes adjacentes', 1),
(96, 'Qual técnica é utilizada para a remoção de dentes do siso impactados?', 'Exodontia simples', 'Exodontia complicada', 'Cirurgia ortognática', 'Cirurgia de apicectomia', 2),
(97, 'Em uma cirurgia para correção de fraturas mandibulares, qual é o principal objetivo do tratamento?', 'Estabilizar a fratura e promover a cicatrização óssea', 'Reduzir a dor nos dentes', 'Restaurar a estética facial', 'Reparar o esmalte dentário', 1),
(98, 'Qual é a principal função de uma osteotomia no contexto da cirurgia bucomaxilofacial?', 'Alterar o tamanho dos dentes', 'Corrigir deformidades ósseas faciais', 'Ajustar o alinhamento dos dentes', 'Ajustar a posição das gengivas', 2),
(99, 'Em que casos é indicada a realização de uma cirurgia de Le Fort?', 'Em casos de maloclusão dentária', 'Para correção de fraturas faciais', 'Para tratamento de lesões periodontais', 'Para corrigir deformidades ósseas do maxilar superior', 4),
(100, 'O que é um cisto dentígero?', 'Uma infecção na gengiva', 'Um cisto que se forma ao redor de um dente incluso', 'Uma cárie profunda', 'Uma lesão no esmalte dental', 2),
(101, 'Qual é a principal característica de uma cirurgia bucomaxilofacial para tratamento de um abscesso dentário?', 'Remoção de cárie', 'Drenagem do abscesso e controle da infecção', 'Reposição de dentes', 'Alinhamento dos dentes', 2),
(102, 'Quando é indicada uma cirurgia de correção da mordida cruzada?', 'Quando o paciente apresenta dentes tortos', 'Quando há uma assimetria nos dentes', 'Quando há uma disfunção na articulação temporomandibular', 'Quando há um problema no alinhamento dos ossos da face', 4),
(103, 'O que caracteriza uma fratura de mandíbula?', 'Fratura na parte superior da face', 'Fratura no maxilar superior', 'Fratura no osso da mandíbula', 'Fratura no esmalte dental', 3),
(104, 'Qual é o nome da técnica cirúrgica que remove a mandíbula inferior para correção de deformidades faciais?', 'Osteotomia de Le Fort', 'Osteotomia mandibular', 'Osteotomia de Maxwell', 'Osteotomia de Von Langenbeck', 2),
(105, 'Qual é a principal vantagem da cirurgia de enxerto ósseo no tratamento de deformidades bucomaxilofaciais?', 'Promover a regeneração dos dentes', 'Corrigir a posição dos ossos faciais', 'Restaurar a estética da gengiva', 'Aumentar a produção de saliva', 2),
(106, 'Em casos de fraturas no osso zigomático, qual é o tratamento indicado?', 'Reposição de dentes', 'Reposicionamento do osso e fixação com placas', 'Exodontia simples', 'Tratamento com resinas compostas', 2),
(107, 'Quando é indicada a cirurgia de plastia nasal em cirurgia bucomaxilofacial?', 'Quando há deformidades nas gengivas', 'Quando há deformidades no nariz relacionadas a fraturas faciais', 'Quando há cáries dentárias profundas', 'Quando há infecção na mandíbula', 2),
(108, 'O que é a disfunção temporomandibular (DTM)?', 'Alteração no alinhamento dos dentes', 'Problema nas articulações da mandíbula', 'Inflamação nos dentes', 'Lesão no esmalte dental', 2),
(109, 'O que é uma cirurgicamente indicada para tratamento de neoplasias bucais?', 'Exodontia de dentes', 'Cirurgia para remoção de tumores orais', 'Restaurar dentes com resina', 'Tratamento ortodontico', 2),
(110, 'Qual é a principal complicação do pós-operatório de uma cirurgia ortognática?', 'Dor nas articulações temporomandibulares', 'Infecção nas gengivas', 'Inchaço facial e dor', 'Quebra do dente tratado', 3),
(111, 'Quando uma exodontia é realizada no contexto bucomaxilofacial?', 'Quando há um problema na raiz do dente', 'Quando há uma fratura no dente', 'Quando o dente precisa ser extraído devido a cáries ou impacto', 'Quando há infecção no maxilar superior', 3),
(112, 'O que é uma fratura de maxilar?', 'Fratura do osso frontal', 'Fratura do maxilar superior', 'Fratura do osso nasal', 'Fratura de dentes', 2),
(113, 'Qual é o papel da radiografia no planejamento de uma cirurgia bucomaxilofacial?', 'Avaliar o número de dentes do paciente', 'Determinar a necessidade de ortodontia', 'Identificar fraturas e deformidades ósseas', 'Medir a profundidade das cáries', 3),
(114, 'Qual é o principal objetivo da cirurgia bucomaxilofacial para correção da síndrome de Apneia Obstrutiva do Sono?', 'Ajuste na posição da mandíbula e palato', 'Remoção de dentes comprometidos', 'Restaurar a estética da gengiva', 'Exclusivamente restauração dental', 1),
(115, 'Quando é necessário realizar uma cirurgia para a remoção de dentes inclusos?', 'Quando o dente está causando dor', 'Quando o dente não emerge na posição correta', 'Quando o dente está completamente erupcionado', 'Quando o dente causa sensibilidade ao frio', 2),
(116, 'O que é uma cirurgia para correção de deformidades de sorriso?', 'Osteotomia para reposicionamento da mandíbula', 'Enxerto ósseo para reconstrução de tecidos moles', 'Cirurgia para remoção de cáries profundas', 'Ajuste nos dentes com ortodontia', 1),
(117, 'Qual o principal sintoma de uma fratura do osso frontal?', 'Dor intensa e inchaço no nariz', 'Dor e inchaço no rosto e dificuldade para respirar', 'Dor no maxilar superior e infecção', 'Dificuldade de mastigação e deglutição', 2),
(118, 'O que caracteriza o Código de Ética Profissional?', 'Normas e diretrizes para o comportamento profissional', 'Regras de conduta jurídica', 'Padrões de produção científica', 'Exigências administrativas sobre documentação', 1),
(119, 'Qual é a principal responsabilidade do profissional frente ao cliente segundo o Código de Ética?', 'Cumprir todas as obrigações contratuais', 'Garantir a melhor solução possível para o cliente', 'Atender as solicitações do cliente sem questionamento', 'Proteger os interesses do cliente e manter a confidencialidade', 4),
(120, 'De acordo com o Código de Ética, o profissional pode atuar em concorrência desleal?', 'Sim, se for autorizado pelo cliente', 'Não, é vedado', 'Sim, se houver necessidade de diferenciação no mercado', 'Sim, desde que não prejudique outros profissionais', 2),
(121, 'Qual é a atitude ética adequada quando um profissional percebe que outro está cometendo um erro?', 'Ignorar o erro e continuar o trabalho', 'Informar o erro ao cliente diretamente', 'Avisar o erro ao colega de forma respeitosa e buscar solução conjunta', 'Denunciar imediatamente à entidade responsável', 3),
(122, 'É correto que um profissional aceite presentes de clientes?', 'Sim, desde que o valor seja baixo', 'Sim, se for um presente de agradecimento', 'Não, isso configura conflito de interesses', 'Sim, desde que não envolva trocas financeiras', 3),
(123, 'De acordo com a legislação profissional, o profissional pode divulgar seus serviços em redes sociais?', 'Sim, sem qualquer limitação', 'Sim, mas com respeito à ética e à imagem do profissional', 'Não, porque a publicidade é proibida', 'Sim, mas apenas com links para seus sites de pagamento', 2),
(124, 'Qual a conduta ética adequada caso um profissional perceba uma irregularidade em seu campo de atuação?', 'Fazer ajustes por conta própria', 'Denunciar a irregularidade às autoridades competentes', 'Falar diretamente ao cliente sobre a irregularidade', 'Ignorar a irregularidade, pois não é responsabilidade do profissional', 2),
(125, 'O que caracteriza o sigilo profissional?', 'É a obrigação de comunicar tudo que se sabe sobre o cliente a terceiros', 'É o compromisso de manter em segredo as informações pessoais e profissionais do cliente', 'É a obrigação de divulgar todas as ações do cliente', 'É a permissão para revelar segredos sobre o cliente apenas se autorizado', 2),
(126, 'A ética profissional exige que o profissional nunca prejudique outros profissionais para benefício próprio. O que caracteriza a violação dessa ética?', 'A utilização de métodos inovadores sem consultar os outros profissionais', 'Prejudicar a imagem de outros profissionais com falsas informações', 'Colaborar com outros profissionais para ampliar o conhecimento', 'Buscar competir em melhores condições com outros profissionais', 2),
(127, 'Quando o profissional pode recusar um cliente?', 'Quando o cliente não está disposto a pagar', 'Quando o cliente apresenta comportamento indevido ou incompatível com a ética', 'Quando o cliente questiona os preços', 'Quando o cliente está em outro estado', 2),
(128, 'O que o Código de Ética diz sobre a relação entre profissionais da mesma área?', 'O profissional deve sempre se destacar e ser o único a oferecer soluções', 'A cooperação e o respeito mútuo devem prevalecer entre os profissionais', 'Deve haver uma relação de competição direta entre eles', 'Profissionais não devem colaborar, pois isso gera confusão', 2),
(129, 'De acordo com a legislação, o profissional é responsável por erros cometidos por sua equipe?', 'Sim, desde que o erro tenha ocorrido por negligência da equipe', 'Não, a equipe é responsável por seus próprios erros', 'Sim, se o erro for relacionado a falhas técnicas', 'Não, desde que o erro tenha sido externo', 1),
(130, 'O que é vedado pela legislação profissional em relação à cobrança de honorários?', 'Cobrar de forma clara e transparente, sempre com contrato', 'Cobrar valores abusivos e sem justificativa', 'Cobrar em valor fixo por serviço prestado', 'Cobrar somente por serviços prestados sem compromisso com o cliente', 2),
(131, 'Como deve ser tratada a concorrência entre profissionais?', 'Com agressividade para garantir a liderança no mercado', 'Com respeito e transparência, evitando práticas desleais', 'Com sigilo para evitar o crescimento de outros', 'Com marketing pesado e táticas de desinformação', 2),
(132, 'Quando o profissional pode divulgar resultados de seus serviços?', 'Sempre, como forma de publicidade', 'Quando o cliente autorizar expressamente', 'Quando o cliente não se opuser', 'Nunca, mesmo com autorização', 2),
(133, 'O que o Código de Ética diz sobre o exercício da profissão sem o devido registro?', 'É permitido apenas em casos de emergência', 'É proibido e passível de punição', 'É permitido se o profissional for muito experiente', 'É permitido se o profissional for da área acadêmica', 2),
(134, 'Quando o profissional pode fazer publicidade sobre seu serviço?', 'Quando desejar atrair mais clientes', 'Somente se for feito de forma discreta e sem prometer resultados', 'Somente com informações de qualidade e sem exageros', 'Quando houver uma autorização da associação profissional', 3),
(135, 'O que caracteriza um conflito de interesse?', 'Quando um profissional age em benefício de outro sem ser solicitado', 'Quando o profissional tem múltiplos clientes com interesses opostos e age em favor de ambos', 'Quando um profissional decide atuar em áreas fora de sua competência', 'Quando um profissional ajuda outro a resolver um problema', 2),
(136, 'O que é proibido em relação à ética profissional no que diz respeito ao relacionamento com clientes?', 'Realizar contatos frequentes e persuasivos', 'Manter a confidencialidade das informações do cliente', 'Exercer a profissão com honestidade e respeito', 'Assumir uma postura de servidão ao cliente', 1),
(137, 'O que deve fazer o profissional caso seja abordado para realizar um serviço que viole a ética?', 'Aceitar o serviço, desde que seja rentável', 'Recusar educadamente e denunciar a situação à entidade competente', 'Negociar o serviço de maneira que atenda aos interesses do cliente', 'Considerar a situação e realizar o serviço com cautela', 2),
(138, 'Quais são as responsabilidades do profissional em relação ao meio ambiente?', 'Não existem responsabilidades ambientais para profissionais', 'Cumprir as normas ambientais gerais, dentro de sua área de atuação', 'Proteger o ambiente apenas se for solicitado', 'Cumprir apenas as normas administrativas', 2),
(139, 'O que é necessário para um profissional regularizar sua situação perante o conselho profissional?', 'Realizar um pagamento anual', 'Participar de eventos de sua área', 'Possuir formação acadêmica regularizada e atender às normas de registro', 'Ter uma licença de operação temporária', 3),
(140, 'Como o profissional deve se comportar quando tiver dúvidas sobre questões éticas?', 'Consultando o Código de Ética ou pedindo orientação ao conselho', 'Agindo conforme sua interpretação pessoal', 'Consultando colegas de profissão que já passaram pela situação', 'Adotando a solução mais rápida e simples', 1),
(141, 'O que caracteriza a violação do sigilo profissional?', 'Falar sobre a experiência de um cliente com outros profissionais de forma confidencial', 'Revelar informações sobre o cliente sem autorização ou necessidade legal', 'Informar um colega sobre o progresso de um cliente', 'Comentar publicamente sobre o trabalho de um cliente', 2),
(142, 'O profissional pode fazer alterações em contratos sem consultar o cliente?', 'Sim, desde que ele não questione', 'Sim, se houver uma mudança de condições externas', 'Não, qualquer alteração deve ser discutida e acordada com o cliente', 'Sim, desde que o cliente tenha assinado anteriormente', 3),
(143, 'Qual é a principal função de um Código de Ética Profissional?', 'Definir a política salarial do setor', 'Estabelecer diretrizes para o comportamento ético e legal dos profissionais', 'Normatizar a publicidade e propaganda', 'Garantir benefícios e vantagens para os profissionais', 2),
(144, 'O que caracteriza a ética na prática profissional?', 'Cumprir todas as exigências legais e de mercado', 'Garantir que o cliente sempre esteja satisfeito, independentemente dos métodos', 'Seguir normas e princípios que visam o bem-estar do cliente e da sociedade', 'Trabalhar somente com a intenção de lucro', 3),
(145, 'Qual é a principal função da radiografia panorâmica?', 'Avaliar a estrutura óssea do crânio', 'Avaliar os dentes e tecidos adjacentes', 'Visualizar a articulação temporomandibular', 'Verificar a presença de cáries', 2),
(146, 'Em que momento é indicado o uso da radiografia periapical?', 'Para avaliar dentes doentes', 'Para examinar a articulação temporomandibular', 'Para verificar a saúde dos tecidos periodontais', 'Para investigar lesões no tecido ósseo e raiz do dente', 4),
(147, 'Qual é a técnica radiológica utilizada para visualizar as estruturas dentárias e ósseas em três dimensões?', 'Radiografia panorâmica', 'Tomografia computadorizada', 'Radiografia periapical', 'Radiografia oclusal', 2),
(148, 'O que pode ser visualizado com a radiografia oclusal?', 'O interior do canal radicular', 'A anatomia da arcada dentária e ossos maxilares', 'Fraturas ósseas pequenas', 'A articulação temporomandibular', 2),
(149, 'Qual é a principal vantagem da radiografia digital sobre a convencional?', 'Menor custo', 'Maior clareza na visualização de dentes', 'Menor exposição à radiação', 'Facilidade de armazenamento', 3),
(150, 'A tomografia computadorizada odontológica é indicada para qual tipo de situação?', 'Avaliação de cáries dentárias', 'Diagnóstico de lesões periodontais', 'Planejamento de implantes e avaliação das vias aéreas', 'Visualização de lesões na polpa dental', 3),
(151, 'O que é a técnica de radiografia intraoral?', 'Técnica que utiliza filmes externos ao paciente', 'Técnica que utiliza uma película colocada dentro da boca do paciente', 'Técnica de imagem 3D', 'Técnica apenas para avaliação do maxilar inferior', 2),
(152, 'Qual é a função do filme radiográfico na radiologia odontológica?', 'Produzir imagens radiográficas para análise', 'Detectar a densidade óssea', 'Avaliar a saúde gengival', 'Medir o nível de radiação emitido', 1),
(153, 'A radiografia panorâmica pode ser usada para avaliar quais estruturas?', 'Dentes, ossos da face, articulações temporomandibulares', 'Somente os dentes superiores', 'Somente os dentes inferiores', 'Somente a gengiva e os tecidos moles', 1),
(154, 'Qual é a principal desvantagem da radiografia convencional em relação à digital?', 'Maior custo', 'Maior exposição à radiação', 'Dificuldade na visualização de imagens', 'Falta de precisão nas imagens', 2),
(155, 'Qual é o fator principal que determina a qualidade da imagem radiográfica?', 'Tempo de exposição à radiação', 'A qualidade do filme', 'A habilidade do operador', 'A densidade do paciente', 1),
(156, 'O que são artefatos em radiologia odontológica?', 'Diferenças entre dentes e ossos', 'Imagens que não correspondem ao que está sendo examinado devido a falhas no equipamento ou técnica', 'Efeitos causados pela exposição inadequada à radiação', 'Causas naturais de alteração no diagnóstico', 2),
(157, 'Qual é a principal utilização da radiografia de bitewing?', 'Verificar cáries interdentais e a altura do osso alveolar', 'Examinar a articulação temporomandibular', 'Avaliar a densidade óssea do crânio', 'Visualizar dentes afetados por traumas', 1),
(158, 'O que é necessário para garantir a qualidade e segurança das radiografias odontológicas?', 'Ajuste da radiação em todos os casos', 'Manutenção dos equipamentos, treinamento adequado e uso correto de proteção', 'Uso contínuo de radiografia panorâmica', 'Radiografias apenas de dentes afetados por cáries', 2),
(159, 'Qual é o tipo de radiação utilizado na radiologia odontológica?', 'Radiação alfa', 'Radiação beta', 'Radiação gama', 'Radiação X', 4),
(160, 'O que caracteriza uma radiografia digital?', 'Utiliza filme fotográfico convencional', 'Utiliza detector digital em vez de filme fotográfico', 'Exige alta dose de radiação', 'Oferece menos detalhes que a convencional', 2),
(161, 'Qual é a principal vantagem da tomografia computadorizada na odontologia?', 'Baixa exposição à radiação', 'Alta precisão no diagnóstico de lesões ósseas e de tecidos moles', 'Baixo custo de implementação', 'Fácil acesso e rápida realização', 2),
(162, 'A radiografia periapical é indicada para detectar quais condições?', 'Fraturas ósseas na mandíbula', 'Lesões no canal radicular e tecidos ao redor da raiz', 'Alterações na gengiva', 'Infecções nos dentes superiores', 2),
(163, 'O que deve ser feito para reduzir a exposição do paciente à radiação?', 'Reduzir a dose de radiação sem prejudicar a qualidade da imagem', 'Realizar exames frequentes sem qualquer proteção', 'Aumentar o tempo de exposição', 'Realizar radiografias apenas em adultos', 1),
(164, 'Como a radiografia pode auxiliar no diagnóstico de doenças periodontais?', 'Detectando cáries em estágio inicial', 'Mostrando a profundidade das bolsas periodontais e o nível do osso alveolar', 'Observando a saúde das gengivas', 'Revelando problemas na articulação temporomandibular', 2),
(165, 'Qual é a função da técnica de radiografia de mordida em \"bitewing\"?', 'Exame do interior do canal radicular', 'Avaliação da altura do osso alveolar e da presença de cáries interproximais', 'Visualização de lesões malignas', 'Exame da arcada dentária superior e inferior', 2),
(166, 'Qual é o principal objetivo da radiografia oclusal?', 'Exame de cáries interdentais', 'Exame de lesões em dentes incisivos', 'Avaliação de fraturas no maxilar e mandíbula', 'Avaliação das articulações temporomandibulares', 3),
(167, 'O que é necessário para a correta execução de uma radiografia periapical?', 'O paciente deve ser posicionado corretamente e o filme deve cobrir toda a região afetada', 'A radiografia deve ser feita em alta exposição para capturar melhor os detalhes', 'A radiografia deve ser feita com baixa dose de radiação', 'A posição do paciente não afeta a qualidade da radiografia', 1),
(168, 'Como a radiografia computadorizada pode ser benéfica no planejamento de implantes dentários?', 'Ela oferece uma visão detalhada das estruturas ósseas e da posição dos nervos', 'Ela pode detectar cáries em estágios iniciais', 'Ela ajuda a avaliar a presença de dentes afetados por traumas', 'Ela proporciona uma visão panorâmica da boca do paciente', 1),
(169, 'Quando a radiografia é contraindicado?', 'Quando o paciente tem uma infecção na gengiva', 'Quando a exposição à radiação pode representar risco para o paciente, como em grávidas', 'Quando o paciente não coopera durante o exame', 'Quando o paciente tem dentes muito sensíveis', 2),
(170, 'O que caracteriza a radiografia odontológica digital?', 'Uso de filmes de raio X convencionais', 'Uso de sensores digitais que convertem as imagens diretamente em formato eletrônico', 'Exposição elevada à radiação', 'Exige muito tempo para análise das imagens', 2),
(171, 'Qual é o impacto da radiografia odontológica digital na eficiência do tratamento?', 'Melhora a precisão no diagnóstico e permite armazenamento mais fácil das imagens', 'Aumenta a duração do tratamento', 'Dificulta a visualização detalhada das imagens', 'Reduz a precisão no diagnóstico', 1),
(172, 'A radiografia panorâmica é útil para diagnóstico de:', 'Cáries interdentais', 'Lesões de tecidos moles', 'Estruturas ósseas, dentes e articulação temporomandibular', 'Lesões da polpa dental', 3),
(173, 'Qual é a desvantagem da radiografia periapical?', 'A exposição à radiação é mais alta', 'Não oferece visão panorâmica da cavidade oral', 'Não é útil para avaliação de dentes posteriores', 'É difícil de realizar em pacientes com limitação de abertura da boca', 2),
(174, 'A radiografia panorâmica é indicada para:', 'Avaliar a saúde da polpa dental', 'Diagnóstico de cáries interdentais', 'Exame de fraturas no maxilar e mandíbula', 'Visualizar a arcada dentária superior e inferior', 4),
(175, 'Qual técnica radiográfica é mais indicada para avaliar a saúde das raízes dentárias e das estruturas periodontais?', 'Radiografia panorâmica', 'Radiografia periapical', 'Radiografia oclusal', 'Tomografia computadorizada', 2),
(176, 'A radiografia periapical é fundamental para diagnosticar:', 'Cáries interdentais', 'Lesões na polpa e nos tecidos periapicais', 'Fraturas na mandíbula', 'Alterações nos dentes posteriores', 2),
(177, 'Qual dos seguintes tipos de radiografia odontológica é capaz de avaliar a altura do osso alveolar?', 'Radiografia periapical', 'Radiografia oclusal', 'Radiografia panorâmica', 'Radiografia de mordida', 1),
(178, 'A principal função da radiografia panorâmica é:', 'Diagnóstico de cáries', 'Exame das articulações temporomandibulares', 'Avaliação de lesões ósseas e dentes', 'Exame dos tecidos moles da boca', 3),
(179, 'Em relação à radiologia odontológica digital, qual das afirmações abaixo é verdadeira?', 'Utiliza filmes fotográficos', 'Oferece imagens menos nítidas que a radiologia convencional', 'A exposição à radiação é mais baixa', 'É mais cara que a radiologia convencional', 3),
(180, 'A radiografia de mordida em \"bitewing\" é mais indicada para:', 'Avaliar a arcada dentária superior', 'Detectar cáries interdentais e avaliar a altura do osso alveolar', 'Visualizar a articulação temporomandibular', 'Exame da mandíbula', 2),
(181, 'Em qual situação a tomografia computadorizada odontológica é mais indicada?', 'Avaliar cáries em dentes anteriores', 'Diagnóstico de lesões ósseas e de tecidos moles em alta resolução', 'Exame da articulação temporomandibular', 'Avaliar cáries interdentais em dentes posteriores', 2),
(182, 'A radiografia oclusal é indicada para avaliar:', 'A raiz dos dentes', 'A articulação temporomandibular', 'As fraturas dos dentes anteriores', 'A altura do osso alveolar e fraturas em ossos faciais', 4),
(183, 'Quando é contraindicado o uso de radiografia em odontologia?', 'Quando o paciente tem cáries profundas', 'Durante o tratamento de gengivite', 'Em gestantes, exceto quando absolutamente necessário', 'Quando o paciente apresenta problemas nas articulações temporomandibulares', 3),
(184, 'A radiografia digital possui a vantagem de:', 'Reduzir a exposição à radiação', 'Oferecer menos detalhes nas imagens', 'Exigir mais tempo para análise das imagens', 'Ser menos precisa que a radiografia convencional', 1),
(185, 'Qual é o principal benefício da radiografia digital em relação à convencional?', 'Aumenta a exposição à radiação', 'Facilita o armazenamento e envio das imagens', 'Aumenta a distorção das imagens', 'Exige maior tempo de exposição', 2),
(186, 'Qual é a principal vantagem da tomografia computadorizada sobre a radiografia convencional?', 'Menor custo', 'Visualização tridimensional das estruturas dentárias e ósseas', 'Maior exposição à radiação', 'Redução na resolução das imagens', 2),
(187, 'Para o planejamento de implantes dentários, qual exame é indicado?', 'Radiografia de mordida', 'Radiografia panorâmica', 'Tomografia computadorizada', 'Radiografia periapical', 3),
(188, 'A radiografia panorâmica pode ser útil para detectar:', 'Cáries em dentes anteriores', 'Fraturas ósseas e alterações em dentes e articulações', 'Lesões na gengiva', 'Alterações na polpa dental', 2),
(189, 'Quais são os principais tipos de radiografia utilizadas na odontologia?', 'Panorâmica e oclusal', 'Periapical, panorâmica, oclusal e digital', 'Periapical e de mordida', 'Oclusal e tomografia', 2),
(190, 'Qual é a vantagem da radiografia digital em comparação à convencional no diagnóstico odontológico?', 'Maior exposição à radiação', 'Facilidade no armazenamento e envio de imagens', 'Maior custo', 'Menor capacidade de armazenamento', 2),
(191, 'A radiografia digital permite:', 'Exposição maior à radiação', 'Visualização em tempo real', 'Armazenamento em nuvem de todas as imagens radiográficas', 'Melhor resolução, porém com maior custo', 3),
(192, 'Para diagnosticar cáries interdentais, qual radiografia é mais indicada?', 'Radiografia panorâmica', 'Radiografia periapical', 'Radiografia de mordida', 'Radiografia oclusal', 3),
(193, 'Qual das seguintes opções é uma vantagem da radiografia digital?', 'Menor exposição à radiação', 'Mais difícil de armazenar', 'Maior custo de manutenção', 'Menor qualidade de imagem', 1),
(194, 'A radiografia periapical é indicada para:', 'Avaliar dentes em estágio inicial de cárie', 'Visualizar os dentes de forma panorâmica', 'Verificar lesões nas raízes e nos tecidos periapicais', 'Observar a saúde das gengivas', 3),
(195, 'O uso de radiografias no diagnóstico de lesões periodontais pode auxiliar na avaliação de:', 'A presença de cáries interdentais', 'A profundidade das bolsas periodontais e a perda óssea', 'A articulação temporomandibular', 'A saúde da polpa dental', 2),
(196, 'A principal utilidade da radiografia de mordida é:', 'Exame de dentes posteriores', 'Diagnóstico de cáries interdentais', 'Visualização da articulação temporomandibular', 'Avaliação de dentes anteriores', 2),
(197, 'A tomografia computadorizada permite a avaliação de:', 'Lesões periodontais em dentes posteriores', 'Cáries em dentes anteriores', 'Estruturas ósseas e tecidos moles em detalhes', 'A articulação temporomandibular', 3),
(198, 'Quando a radiografia é realizada com baixa exposição à radiação?', 'Em radiografias panorâmicas', 'Em radiografias de mordida', 'Na radiografia digital', 'Em radiografias convencionais', 3),
(199, 'A radiografia panorâmica é eficaz para identificar:', 'Cáries interdentais', 'Fraturas ósseas e dentes comprometidos', 'Lesões na polpa dental', 'Alterações nas articulações temporomandibulares', 2),
(200, 'A radiografia oclusal é utilizada principalmente para:', 'Exame das raízes dentárias', 'Visualização de cáries interdentais', 'Exame do maxilar e mandíbula', 'Avaliação do nível do osso alveolar', 3),
(201, 'Qual das opções abaixo é uma vantagem da radiografia panorâmica?', 'Permite uma avaliação detalhada das raízes dos dentes', 'Requer menor tempo de exposição à radiação', 'Visualiza dentes e tecidos moles', 'Fornece uma visão detalhada das articulações temporomandibulares', 2),
(202, 'A principal desvantagem da radiografia convencional é:', 'A alta resolução das imagens', 'A necessidade de muito tempo para análise', 'Maior exposição à radiação', 'Falta de precisão na imagem', 3),
(203, 'O principal benefício da radiografia digital é:', 'Redução do tempo de exposição à radiação', 'Maior capacidade de diagnóstico das cáries', 'Aumento do custo do exame', 'Maior necessidade de equipamentos especializados', 1),
(204, 'Qual é a principal vantagem da radiografia oclusal?', 'Ela oferece uma visão detalhada das raízes dentárias', 'Avalia a saúde das articulações temporomandibulares', 'Identifica alterações no maxilar e mandíbula', 'É útil para diagnosticar cáries interdentais', 3),
(205, 'Em que situação a radiografia de mordida é mais indicada?', 'Para avaliar dentes posteriores', 'Para visualização de cáries interdentais', 'Para diagnóstico de lesões nas raízes', 'Para diagnóstico de doenças nas articulações temporomandibulares', 2),
(206, 'Qual é a principal limitação da radiografia periapical na avaliação de lesões periapicais?', 'Capacidade limitada de detectar fraturas ósseas', 'Dificuldade em visualizar lesões em dentes anteriores', 'Inabilidade de avaliar a presença de infecção nas gengivas', 'Limitação na avaliação de dentes em desenvolvimento', 1),
(207, 'Qual é o principal risco associado à tomografia computadorizada em odontologia?', 'Distorção nas imagens de dentes anteriores', 'Maior exposição à radiação do que em radiografias convencionais', 'Dificuldade em avaliar tecidos moles', 'Não ser útil para o diagnóstico de cáries interdentais', 2),
(208, 'Quais são os fatores que influenciam diretamente a qualidade da imagem radiográfica?', 'Tamanho do filme e a distância entre o filme e a fonte de radiação', 'Velocidade do filme e o tempo de exposição', 'Tipo de câmara utilizada e o tempo de exposição', 'O uso de contraste e o tipo de radiação', 1),
(209, 'Qual é o impacto da radiografia digital em relação à redução da exposição à radiação em comparação à radiografia convencional?', 'A exposição à radiação é a mesma, mas a qualidade da imagem é superior', 'A exposição à radiação é reduzida em até 80%', 'A exposição à radiação é superior devido à maior resolução das imagens', 'A exposição à radiação não é influenciada, mas a imagem é processada mais rapidamente', 2),
(210, 'Quando um paciente apresenta um quadro clínico de fratura mandibular e a radiografia panorâmica não é suficiente, qual exame complementar é mais indicado?', 'Radiografia periapical', 'Tomografia computadorizada de feixe cônico (CBCT)', 'Radiografia oclusal', 'Ressonância magnética', 2),
(211, 'Qual é a função da radiografia de mordida no diagnóstico odontológico avançado?', 'Detectar cáries interproximais em dentes posteriores', 'Avaliar a articulação temporomandibular', 'Avaliar a presença de cáries radiculares', 'Avaliar lesões de cáries profundas em dentes anteriores', 1),
(212, 'Em uma avaliação radiográfica, qual é a diferença entre uma lesão cística e uma lesão tumoral?', 'As lesões císticas têm limites bem definidos, enquanto as tumorais são mais difusas e irregulares', 'As lesões císticas têm margens irregulares, enquanto as tumorais têm margens bem definidas', 'As lesões císticas não afetam os dentes, enquanto as tumorais causam perda óssea', 'As lesões císticas são mais visíveis em radiografias panorâmicas do que as tumorais', 1),
(213, 'A radiografia panorâmica é mais indicada para:', 'Avaliar fraturas na região da mandíbula e maxilar', 'Exame detalhado de cáries em dentes anteriores', 'Avaliar exclusivamente as raízes dentárias', 'Diagnóstico de alterações periodontais em dentes posteriores', 1),
(214, 'Qual é a vantagem do uso da tomografia computadorizada (CT) sobre a radiografia panorâmica na avaliação de lesões maxilares?', 'Maior exposição à radiação e maior custo', 'Imagens em alta resolução em três dimensões, permitindo uma avaliação mais precisa', 'É menos eficaz na avaliação de lesões ósseas', 'Menor precisão nas imagens', 2),
(215, 'Em radiologia odontológica, qual técnica é mais indicada para avaliar a presença de abscessos periapicais?', 'Radiografia panorâmica', 'Radiografia periapical', 'Tomografia computadorizada', 'Radiografia oclusal', 2);
INSERT INTO `questions` (`id`, `pergunta`, `opcao1`, `opcao2`, `opcao3`, `opcao4`, `resposta_correta`) VALUES
(216, 'A principal característica de uma radiografia bem posicionada é:', 'A redução da resolução da imagem', 'A clara visualização das áreas de interesse com mínima distorção', 'A exposição à radiação de forma mais intensa', 'O aumento da sobrecarga de radiação no paciente', 2),
(217, 'Quais são os principais cuidados que o profissional deve ter ao solicitar uma tomografia computadorizada (CT) em um paciente?', 'Minimizar a exposição à radiação, principalmente em gestantes', 'Usar sempre a tomografia para todos os casos, independente do tipo de lesão', 'Sempre usar tomografia em pacientes idosos', 'Solicitar tomografia apenas para exames de rotina', 1),
(218, 'O que a técnica de radiografia digital permite ao profissional odontológico que não é possível na radiografia convencional?', 'Visualização imediata da imagem após a exposição', 'Redução do tempo de exame', 'Exposição maior à radiação', 'Aumento na utilização de contrastes', 1),
(219, 'Na radiografia panorâmica, qual é a principal limitação ao se avaliar a área de dentes posteriores superiores?', 'Superexposição da imagem devido à posição incorreta do paciente', 'Distorção e sobreposição de estruturas anatômicas', 'A falta de visualização das raízes dentárias', 'Dificuldade na avaliação do osso alveolar', 2),
(220, 'Em relação ao uso da radiografia digital, qual é a principal vantagem de sua utilização para diagnóstico de cáries interdentais?', 'Aumento da capacidade de detecção das cáries devido à alta resolução e contraste', 'Menor tempo de exposição à radiação', 'O diagnóstico é feito mais rapidamente, porém com maior custo', 'A imagem é mais difícil de interpretar', 1),
(221, 'Qual a razão para o uso de radiografias de mordida para avaliação de cáries?', 'Facilita o diagnóstico de lesões cariosas interproximais em dentes posteriores', 'Avalia exclusivamente a saúde das gengivas', 'Identifica lesões nas articulações temporomandibulares', 'Aproxima as arcadas superior e inferior, criando uma visão mais clara dos dentes', 1),
(222, 'Quais são as implicações clínicas do uso inadequado de técnicas radiográficas em pacientes grávidas?', 'Aumento na possibilidade de danos ao feto', 'Nenhuma implicação, pois as radiografias odontológicas são inofensivas para grávidas', 'Redução na qualidade da imagem devido a alterações hormonais', 'Aumento da dificuldade em avaliar os dentes durante o exame', 1),
(223, 'Quando é indicada a utilização de uma tomografia computadorizada de feixe cônico (CBCT) em odontologia?', 'Quando se deseja avaliar a relação entre dentes e articulação temporomandibular', 'Quando é necessário obter imagens detalhadas em 3D de ossos faciais e estruturas dentárias', 'Em casos de pacientes com dentes sensíveis', 'Quando se deseja realizar o diagnóstico de cáries em dentes posteriores', 2),
(224, 'Em uma radiografia periapical, qual das seguintes situações pode indicar a presença de uma lesão periapical?', 'Aumento na densidade óssea', 'Presença de uma área radiolúcida ao redor da raiz do dente afetado', 'Aumento na espessura da cortical', 'Presença de cáries em dentes anteriores', 2),
(225, 'Em um exame radiográfico, qual é a melhor forma de distinguir uma lesão benigna de uma maligna?', 'Pelo formato e bordas da lesão, que são irregulares nas malignas e regulares nas benignas', 'Pela cor da imagem radiográfica', 'Pela falta de evidência de tecidos ósseos', 'Pelo número de dentes envolvidos', 1),
(226, 'Quais são os principais cuidados que o radiologista deve ter ao avaliar radiografias panorâmicas?', 'Considerar a possibilidade de sobreposição de estruturas, o que pode prejudicar o diagnóstico', 'Focar apenas nas estruturas dentárias, sem observar outras áreas', 'Avaliar apenas a posição dos dentes em relação ao maxilar', 'Ignorar pequenas variações anatômicas que podem interferir no diagnóstico', 1),
(227, 'A principal vantagem da utilização de radiografia digital na ortodontia é:', 'A possibilidade de armazenar e compartilhar rapidamente as imagens', 'A exposição à radiação é muito maior que em métodos convencionais', 'A radiografia digital tem resolução menor que a convencional', 'Dificuldade na análise das imagens', 1),
(228, 'No que a tomografia computadorizada (CT) auxilia no diagnóstico de lesões em tecidos moles?', 'Permite ver lesões ósseas e tumores em 3D', 'Melhora a visualização de dentes em movimento', 'Avalia a articulação temporomandibular', 'Avalia exclusivamente os dentes posteriores', 1),
(229, 'Qual é a principal desvantagem do uso de tomografia computadorizada em odontologia?', 'Maior exposição à radiação', 'Não permite visualização de lesões ósseas', 'As imagens são de menor qualidade', 'Não permite avaliação precisa dos dentes anteriores', 1),
(230, 'Em um exame radiográfico, o que uma área radiolúcida na região periapical indica?', 'Presença de cáries superficiais', 'Infecção ou abscesso periapical', 'Lesões tumorais benignas', 'Fratura dental', 2),
(231, 'Em qual circunstância a radiografia digital pode ser mais vantajosa do que a convencional?', 'Quando o paciente precisa de exames rápidos e com a menor exposição à radiação possível', 'Quando é necessário realizar exames de rotina sem urgência', 'Em exames de fraturas que não envolvem dentes anteriores', 'Quando o paciente não tem condições de realizar o exame devido a dor', 1),
(232, 'Qual é a principal vantagem da radiografia digital na avaliação de implantes dentários?', 'Exposição mais baixa à radiação e alta resolução para avaliação precisa', 'Possibilidade de fazer diagnósticos em tempo real', 'Necessidade de mais radiação para maior definição das imagens', 'Maior dificuldade em visualizar os detalhes do implante', 1),
(233, 'Qual é o principal objetivo da movimentação ortodôntica das raízes dentárias?', 'Ajustar a posição dos dentes na arcada', 'Proporcionar espaço para dentes permanentes', 'Corrigir discrepâncias nos arcos maxilares', 'Alterar a posição dos dentes para melhorar a oclusão funcional', 4),
(234, 'Qual é a função da análise cefalométrica no planejamento ortodôntico?', 'Avaliar o impacto da posição dos dentes nas vias respiratórias', 'Medir o crescimento craniofacial e planejar o tratamento', 'Determinar o número de dentes a serem extraídos', 'Ajustar a posição do maxilar inferior', 2),
(235, 'Qual técnica ortodôntica é indicada para o tratamento de pacientes com grande discrepância esquelética entre as maxilas?', 'Ortopedia funcional dos maxilares', 'Uso de alinhadores transparentes', 'Uso de mini-implantes para ancoragem', 'Uso de aparelhos fixos convencionais', 1),
(236, 'No diagnóstico ortodôntico, o que significa o termo \"overjet\"?', 'Distância entre os incisivos superiores e inferiores', 'Inclinação dos dentes superiores', 'Inclinação dos dentes inferiores', 'Projeção anterior dos dentes superiores em relação aos inferiores', 4),
(237, 'Em relação ao uso de mini-implantes ortodônticos, qual é a principal vantagem sobre os aparelhos convencionais?', 'Permite movimentações dentárias sem a necessidade de extrações', 'Requer menor tempo de tratamento', 'Oferece controle mais preciso sobre o movimento dentário', 'Não é necessário realizar ajustes periódicos', 3),
(238, 'Qual é a principal vantagem da utilização de alinhadores transparentes no tratamento ortodôntico?', 'Facilidade na higienização e estética', 'Melhor controle da movimentação dentária em casos complexos', 'Menor custo em comparação aos aparelhos fixos', 'Maior conforto durante o tratamento', 1),
(239, 'Em que situação o uso de extrações dentárias é mais indicado no tratamento ortodôntico?', 'Quando há espaço insuficiente na arcada dentária para os dentes permanentes', 'Quando o paciente apresenta sobremordida', 'Quando a oclusão está correta, mas os dentes não estão alinhados', 'Em casos de mordida aberta', 1),
(240, 'Qual é o principal efeito colateral do uso prolongado de dispositivos de ancoragem esquelética em ortodontia?', 'Dor intensa nas articulações temporomandibulares', 'Risco aumentado de infecção na área de instalação', 'Mudança no contorno facial', 'Alterações no crescimento dos ossos faciais', 2),
(241, 'Quando é indicado o uso de aparelhos de expansão rápida da maxila (ERM)?', 'Quando há uma mordida cruzada unilateral ou bilateral', 'Quando os dentes estão apenas desalinhados, sem problemas de oclusão', 'Quando o paciente tem dentes temporários ainda presentes', 'Quando há dor na articulação temporomandibular', 1),
(242, 'Em relação à classificação de Angle, qual é a característica da classe III?', 'Projeção excessiva dos incisivos superiores', 'Oclusão em que os dentes inferiores estão posicionados mais para frente que os superiores', 'A falta de contato entre os dentes superiores e inferiores', 'Projeção excessiva dos incisivos inferiores', 2),
(243, 'Qual é o principal fator etiológico da mordida cruzada?', 'Diferença no crescimento dos maxilares', 'A presença de hábitos orais deletérios, como sucção do dedo', 'A má formação dos dentes permanentes', 'Exposição excessiva a radiação durante a infância', 1),
(244, 'Como a sobrecarga oclusal pode afetar a ortodontia?', 'Pode causar dor e deslocamento dentário', 'Pode aumentar o tempo de tratamento', 'Não tem impacto no sucesso do tratamento', 'Pode causar a perda dos dentes tratados', 2),
(245, 'Quais são as principais complicações associadas ao uso inadequado de aparelhos fixos durante o tratamento ortodôntico?', 'Desgaste prematuro dos dentes e desgaste ósseo', 'Cáries e gengivite devido à dificuldade de higiene', 'Fraturas dos dentes devido ao excesso de força aplicada', 'Não há complicações, apenas desconforto', 2),
(246, 'Qual é a técnica ortodôntica mais indicada para pacientes com mordida aberta anterior?', 'Uso de aparelhos fixos com mecânica de fechamento', 'Uso de alinhadores transparentes', 'Uso de aparelhos de expansão rápida da maxila', 'Uso de ortodontia interceptativa', 1),
(247, 'No caso de pacientes com dentes impactados, qual é a abordagem inicial no tratamento ortodôntico?', 'Exposição cirúrgica do dente impactado seguida de movimentação', 'Extração do dente impactado', 'Uso de aparelhos de contenção', 'Uso de aparelho fixo para ajustes na oclusão', 1),
(248, 'Qual é a função dos brackets no tratamento ortodôntico?', 'Manter os dentes alinhados de maneira passiva', 'Atuar como suportes para o fio ortodôntico e auxiliar na movimentação dos dentes', 'Controlar a velocidade de movimentação dos dentes', 'Ajudar na mastigação durante o tratamento', 2),
(249, 'Em que fase do tratamento ortodôntico é comum o uso de elásticos intermaxilares?', 'Durante a fase de alinhamento', 'Durante a fase de detalhamento e acabamento', 'No início do tratamento, para correção de arcos', 'Após o tratamento, para manutenção dos resultados', 2),
(250, 'Como o uso de retenção pós-tratamento ortodôntico pode prevenir o retorno dos dentes para a posição original?', 'Mantendo os dentes na posição final após a movimentação ortodôntica', 'Aumentando a força de movimento dentário', 'Ajudando na remoção de aparelhos fixos', 'Fornecendo uma forma alternativa de movimento dentário', 1),
(251, 'Qual é a principal diferença entre o uso de aparelhos fixos convencionais e aparelhos autoligados?', 'Os aparelhos autoligados não requerem ligaduras elásticas', 'Os aparelhos fixos convencionais oferecem mais conforto', 'Os aparelhos autoligados são indicados apenas para pacientes com dentes temporários', 'Os aparelhos fixos convencionais causam menos desconforto', 1),
(252, 'Qual é o papel da avaliação do crescimento craniofacial no planejamento ortodôntico?', 'Permite prever as mudanças no perfil facial durante o tratamento', 'Não tem impacto, pois a oclusão é a única preocupação', 'Ajuda apenas no diagnóstico das maloclusões', 'Determina a necessidade de cirurgia ortognática', 1),
(253, 'Como a análise da relação de molares é importante no diagnóstico ortodôntico?', 'Para classificar a maloclusão e direcionar o tipo de tratamento', 'Para avaliar o crescimento da mandíbula', 'Para ajustar a oclusão dos dentes anteriores', 'Para escolher o tipo de material a ser usado no aparelho', 1),
(254, 'Qual é a principal indicação do uso de ortodontia interceptativa?', 'Corrigir problemas de crescimento ósseo e dentário em crianças', 'Alinhar dentes em adultos', 'Corrigir dentes posteriores', 'Melhorar a estética dental sem considerar a oclusão', 1),
(255, 'Em relação ao tratamento ortodôntico de pacientes adultos, qual é o principal desafio em comparação ao tratamento infantil?', 'A maior rigidez óssea e a dificuldade de movimento dos dentes', 'O crescimento facial rápido, que facilita o tratamento', 'A necessidade de aparelhos mais pesados', 'A presença de dentes temporários', 1),
(256, 'Em ortodontia, o que é considerado um caso de \"mordida aberta\"?', 'Quando há ausência de contato entre os dentes anteriores quando o paciente está em oclusão', 'Quando os dentes superiores e inferiores se tocam, mas não há contato entre os molares', 'Quando os dentes superiores estão muito acima dos inferiores', 'Quando os dentes inferiores estão sobrepondo os superiores', 1),
(257, 'Qual é a principal complicação que pode ocorrer devido ao uso inadequado de elásticos intermaxilares?', 'Mudança na posição da linha média dental', 'Aumento da sobrecarga nas articulações temporomandibulares', 'Cáries dentárias devido à dificuldade de higienização', 'Alterações no formato da arcada dentária', 2),
(258, 'Qual é o principal benefício da ortodontia digital no planejamento do tratamento?', 'Permite simular os movimentos dentários e visualizar os resultados antes do início do tratamento', 'Aumenta a intensidade do movimento dentário', 'Reduz a necessidade de consultas', 'Elimina a necessidade de aparelhos fixos', 1),
(259, 'Quais são os tipos de aparelhos mais indicados para pacientes com sobremordida profunda?', 'Aparelhos fixos com mecânica de intrusão dos dentes superiores', 'Aparelhos removíveis', 'Aparelhos de expansão da maxila', 'Aparelhos de contenção', 1),
(260, 'Qual é a principal indicação para o uso de próteses totais?', 'Quando todos os dentes de uma arcada estão ausentes', 'Quando há apenas um dente ausente', 'Quando o paciente deseja melhorar a estética dental', 'Quando há problemas na articulação temporomandibular', 1),
(261, 'O que caracteriza uma prótese fixa?', 'Ela é removível e pode ser substituída facilmente', 'É fixada ao dente natural ou implante', 'Ela é feita de resina composta', 'É uma prótese que pode ser ajustada em consulta', 2),
(262, 'Quais são as vantagens das próteses sobre implantes em relação às próteses removíveis?', 'Maior estabilidade e durabilidade', 'Menor custo', 'Maior estética', 'Maior facilidade de higienização', 1),
(263, 'Qual é o material mais utilizado na confecção de coroas dentárias de prótese fixa?', 'Resina composta', 'Cerâmica', 'Liga metálica', 'Aço inoxidável', 2),
(264, 'Em relação à técnica de impressão para prótese fixa, qual é o material de escolha para uma impressão de alta precisão?', 'Alginato', 'Agar', 'Silicone de adição', 'Gesso', 3),
(265, 'Qual a função da barra de conexão em próteses parciais removíveis?', 'Estabilizar os dentes artificiais', 'Unir as bases protéticas', 'Proteger os dentes naturais da sobrecarga', 'Melhorar a estética da prótese', 2),
(266, 'Em que situações é indicada a utilização de uma prótese parcial removível?', 'Quando o paciente possui perda parcial de dentes em uma arcada', 'Quando o paciente deseja melhorar a estética dental', 'Quando todos os dentes são naturais, mas é necessário corrigir o alinhamento', 'Quando a saúde bucal do paciente está comprometida', 1),
(267, 'Quais são as principais vantagens das próteses de porcelana sobre as de metal?', 'Melhor estética e maior biocompatibilidade', 'Maior durabilidade e resistência', 'Menor custo de produção', 'Maior resistência à tração', 1),
(268, 'Qual é a principal complicação associada ao uso de próteses removíveis mal adaptadas?', 'Dores articulares', 'Inflamação gengival e cáries secundárias nos dentes de suporte', 'Perda óssea', 'Infeções nos tecidos moles', 2),
(269, 'Quais são os principais tipos de próteses fixas?', 'Coroas, pontes e facetas', 'Próteses totais e parciais', 'Coroas, dentes artificiais e barras de conexão', 'Próteses removíveis e provisórias', 1),
(270, 'Qual é o principal objetivo das próteses sobre implantes?', 'Substituir dentes ausentes com maior estabilidade e durabilidade', 'Melhorar a estética dos dentes naturais', 'Ajudar na mastigação de alimentos mais duros', 'Corrigir a oclusão dentária', 1),
(271, 'No caso de uma prótese parcial removível, o que são os dentes de apoio?', 'Dentes naturais que ajudam a segurar a prótese', 'Dentes artificiais implantados', 'Os dentes de silicone que servem para o ajuste da prótese', 'Dentes artificiais que são fixados à base metálica', 1),
(272, 'Qual é a principal função de uma prótese total removível?', 'Restaurar a função de mastigação e estética de uma arcada totalmente desdentada', 'Corrigir a oclusão em pacientes com mordida cruzada', 'Substituir dentes temporários após a extração', 'Alinhar os dentes permanentes', 1),
(273, 'Em relação ao uso de próteses sobre implantes, qual é a principal vantagem em comparação à prótese convencional?', 'Menor necessidade de desgaste dos dentes naturais', 'Maior estética', 'Menor custo de manutenção', 'Maior resistência ao desgaste', 1),
(274, 'Quando é indicada a utilização de uma prótese provisória?', 'Quando o tratamento definitivo não pode ser realizado imediatamente', 'Quando o paciente precisa de uma prótese removível', 'Quando há necessidade de alinhamento ortodôntico', 'Quando não há espaço suficiente para a prótese definitiva', 1),
(275, 'Qual é o material mais utilizado para a base de próteses parciais removíveis?', 'Aço inoxidável', 'Resina acrílica', 'Porcelana', 'Cerâmica', 2),
(276, 'Qual é a função do sistema de fixação em uma prótese parcial removível?', 'Fixar a prótese de forma estável na boca', 'Melhorar a estética dos dentes artificiais', 'Ajustar a mordida durante o tratamento', 'Ajudar no ajuste da prótese fixa', 1),
(277, 'Quais são as etapas de confecção de uma prótese fixa sobre implante?', 'Planejamento, escaneamento, modelagem, moldagem e instalação', 'Extração do dente, confecção do molde, instalação da prótese', 'Impressão, ajuste da prótese, fixação do implante', 'Seleção de materiais, esculpimento, ajuste da prótese e fixação', 1),
(278, 'Qual é a principal característica das coroas de porcelana fundida sobre metal?', 'Excelente estética e boa resistência', 'Baixa durabilidade, mas com boa estética', 'Boa resistência, mas com estética limitada', 'Preço elevado e estética superior', 1),
(279, 'Qual é a principal indicação de uma prótese metálica?', 'Quando há necessidade de alta resistência', 'Quando o paciente deseja maior estética', 'Para casos de dentes temporários', 'Para pacientes que têm cáries extensas', 1),
(280, 'Em relação ao uso de próteses totais, qual é o fator mais importante para garantir a retenção da prótese?', 'A adaptação da prótese ao contorno dos tecidos moles', 'O material utilizado para confeccionar a prótese', 'O número de dentes de apoio', 'O uso de fixadores permanentes', 1),
(281, 'Quais são as principais funções das próteses overdenture?', 'Proteger dentes remanescentes e fornecer uma base estável', 'Corrigir a oclusão dental', 'Corrigir problemas na articulação temporomandibular', 'Restaurar dentes artificiais em pessoas com deficiência mastigatória', 1),
(282, 'Qual é o benefício de uma prótese parcial removível com dentes artificiais acrílicos?', 'Maior estética e menor custo', 'Maior durabilidade e resistência', 'Melhor estabilidade', 'Facilidade na adaptação aos dentes naturais', 1),
(283, 'Qual é o objetivo do uso de uma prótese total sobre implantes?', 'Substituir dentes ausentes com estabilidade maior', 'Proporcionar uma alternativa temporária enquanto o dente natural cicatriza', 'Melhorar a estética sem afetar a função mastigatória', 'Corrigir a oclusão nos dentes naturais', 1),
(284, 'O que caracteriza uma prótese imediata?', 'Ela é instalada logo após a extração dos dentes', 'É removível e pode ser ajustada facilmente', 'É feita de porcelana e substitui os dentes temporários', 'É indicada apenas para casos de dentes faltantes em adultos', 1),
(285, 'Qual é a função principal das próteses de suportes para dentes remanescentes em arcadas parcialmente desdentadas?', 'Restaurar a função de mastigação e estabilidade', 'Corrigir o alinhamento dos dentes permanentes', 'Ajudar no fechamento de espaços entre dentes', 'Oferecer uma solução estética sem necessidade de cirurgia', 1),
(286, 'Quais são as vantagens das próteses de resina composta em relação às de porcelana?', 'Maior facilidade de ajuste e menor custo', 'Maior resistência ao desgaste', 'Melhor estética a longo prazo', 'Maior durabilidade', 1),
(287, 'Qual é a principal razão para o uso de uma prótese sobre implante em pacientes edêntulos?', 'Oferecer uma solução de substituição dentária mais duradoura e funcional', 'Proporcionar um tratamento ortodôntico mais acessível', 'Permitir a reabilitação estética sem a necessidade de cirurgia', 'Corrigir a oclusão de forma rápida e simples', 1),
(288, 'Quando se utiliza uma prótese provisória, qual é a principal função dela?', 'Manter a estética e a função mastigatória enquanto se aguarda a prótese definitiva', 'Ajudar na correção do alinhamento dental', 'Permitir a reabilitação temporária da arcada dentária', 'Facilitar a cicatrização dos dentes extraídos', 1),
(289, 'Qual o principal benefício da prótese overdenture?', 'Preservação de dentes naturais remanescentes e melhora da estabilidade', 'Redução do número de consultas odontológicas', 'Facilidade na limpeza', 'Menor custo de produção', 1),
(290, 'Qual a principal função do cemento dental?', 'Fixar o dente ao osso alveolar', 'Proteger a dentina contra estímulos térmicos', 'Proteger o esmalte dental de cáries', 'Facilitar a movimentação do dente', 1),
(291, 'Qual é a estrutura anatômica que conecta o esmalte à dentina nos dentes permanentes?', 'Junção amelocementária', 'Junção cementodentinária', 'Câmara pulpar', 'Zona de calcificação', 1),
(292, 'Aonde se localiza a câmara pulpar nos dentes?', 'No centro do dente, dentro da coroa dental', 'Na parte externa do dente, no esmalte', 'Na raiz do dente, na porção radicular', 'Ao redor da dentina', 1),
(293, 'Qual das características da raiz dos dentes permanentes é responsável pela maior resistência à forças oclusais?', 'A anatomia da raiz, com forma cônica e múltiplos canais', 'A densidade do esmalte', 'A espessura do cemento', 'A presença da câmara pulpar', 1),
(294, 'O que caracteriza a formação do esmalte dental?', 'É a substância mais mineralizada do corpo humano', 'É rica em colágeno', 'Possui alta quantidade de água em sua composição', 'Tem uma composição predominantemente lipídica', 1),
(295, 'Qual é a principal diferença entre os dentes incisivos superiores e inferiores?', 'O tamanho e a angulação das coroas', 'A quantidade de raízes', 'A presença de cúspides', 'O comprimento das raízes', 1),
(296, 'Em termos de anatomia dental, o que caracteriza um dente com três raízes?', 'Molar superior', 'Incisivo inferior', 'Canino superior', 'Pré-molar inferior', 1),
(297, 'Qual é a função dos dentes molares?', 'Mastigar e triturar os alimentos', 'Cortar os alimentos', 'Perfurar os alimentos', 'Mastigar alimentos líquidos', 1),
(298, 'Nos dentes permanentes, qual dente possui a raiz mais curta?', 'Os incisivos superiores', 'Os molares superiores', 'Os caninos inferiores', 'Os molares inferiores', 3),
(299, 'O que é a linha de esmalte?', 'É a linha que separa a superfície do esmalte da dentina', 'É a linha de desgaste do dente devido ao atrito', 'É a linha de transição entre o cemento e a gengiva', 'É uma linha visível no esmalte quando ele é desgastado', 1),
(300, 'A partir de qual estrutura é formado o tecido dentário chamado dentina?', 'Do órgão do esmalte', 'Do saco dental', 'Da papila dental', 'Da câmara pulpar', 3),
(301, 'O que caracteriza os dentes caninos?', 'Possuem um único cúspide e são utilizados para rasgar os alimentos', 'Possuem várias cúspides e são utilizados para triturar os alimentos', 'São dentes com duas raízes e usados para cortar alimentos', 'Possuem raiz única e são usados para perfurar os alimentos', 1),
(302, 'Qual é a função dos ligamentos periodontais?', 'Conectar o dente ao osso alveolar e permitir seu movimento durante a mastigação', 'Proteger o esmalte contra cáries', 'Suprir os dentes com nutrientes', 'Facilitar a movimentação do dente na cavidade bucal', 1),
(303, 'A anatomia do dente pode ser dividida em duas regiões principais: coroa e raiz. O que caracteriza a coroa dental?', 'A porção visível do dente, coberta por esmalte', 'A parte do dente que está abaixo da gengiva', 'A região que contém os nervos e vasos sanguíneos', 'A parte do dente responsável pela fixação ao osso alveolar', 1),
(304, 'O que é a junção cemento-dentinária?', 'A linha de transição entre a dentina e o cemento, na raiz do dente', 'A transição entre o esmalte e a dentina na coroa', 'A linha entre a câmara pulpar e a raiz do dente', 'A região onde o esmalte encontra a gengiva', 1),
(305, 'Qual a principal função da papila dental durante o desenvolvimento do dente?', 'Formar a dentina e a polpa dental', 'Formar o esmalte e o cemento', 'Desenvolver o ligamento periodontal', 'Desenvolver a estrutura óssea ao redor da raiz do dente', 1),
(306, 'Qual é a característica da dentina primária?', 'É formada antes do nascimento e durante a erupção dentária', 'É formada após o nascimento e permanece por toda a vida', 'Tem uma consistência mais densa que a dentina secundária', 'É completamente mineralizada e resistente', 1),
(307, 'Qual a função do cemento na dentição?', 'Proteger a raiz e ajudar a fixar o dente ao osso alveolar', 'Proteger a coroa do dente contra desgaste', 'Formar a dentina nos dentes primários', 'Promover a regeneração da polpa dental', 1),
(308, 'O que caracteriza a câmara pulpar nos dentes decíduos?', 'Ela é maior proporcionalmente em relação à dentina', 'Ela é menor do que nos dentes permanentes', 'Ela é formada por esmalte e cimento', 'Ela é praticamente inexistente nos dentes decíduos', 1),
(309, 'Qual é o principal componente da estrutura do esmalte dental?', 'Hidroxiapatita', 'Colágeno', 'Fosfato de cálcio', 'Proteínas não colagenosas', 1),
(310, 'Nos dentes posteriores, qual é a principal característica das cúspides?', 'Elas são usadas para triturar os alimentos', 'Elas são mais arredondadas e usadas para cortar alimentos', 'Elas são pequenas e pouco desenvolvidas', 'Elas estão localizadas na raiz do dente', 1),
(311, 'Qual a principal função dos dentes incisivos?', 'Cortar alimentos', 'Rasgar alimentos', 'Mastigar alimentos', 'Triturar alimentos', 1),
(312, 'O que é a linha de Hunter-Schreger no esmalte dental?', 'Uma linha visível que ocorre devido ao arranjo de prismas de esmalte', 'Uma linha de defeito no esmalte devido à cárie', 'A linha entre o esmalte e a dentina', 'Uma linha de calcificação da câmara pulpar', 1),
(313, 'Qual a função da polpa dental?', 'Proporcionar nutrição e sensibilidade ao dente', 'Formar a dentina e proteger o esmalte', 'Auxiliar na formação do cemento', 'Ajudar na fixação do dente ao osso alveolar', 1),
(314, 'Qual é o principal tipo de célula presente na polpa dental?', 'Fibroblastos', 'Osteoblastos', 'Odontoblastos', 'Adipócitos', 3),
(315, 'No contexto de anatomia dentária, o que é o sulco da face oclusal?', 'Uma depressão na superfície de mastigação dos dentes', 'A linha entre os dentes e a gengiva', 'A área entre os dentes da arcada', 'Uma área de desgaste do esmalte', 1),
(316, 'Qual a principal característica dos dentes pré-molares?', 'Possuem duas cúspides e são usados para triturar alimentos', 'Possuem uma única cúspide e são usados para cortar alimentos', 'Possuem múltiplas raízes e servem para perfurar alimentos', 'São dentes de apoio que não entram em contato com os alimentos', 1),
(317, 'Em que região do dente podemos encontrar a junção amelocementária?', 'Na transição entre a coroa e a raiz', 'Na transição entre a dentina e a câmara pulpar', 'Na transição entre o esmalte e a dentina', 'Na porção mais profunda da raiz', 1),
(318, 'Quais são os principais componentes da dentina?', 'Colágeno e hidroxiapatita', 'Elastina e fibras nervosas', 'Hidroxiapatita e cristais de fosfato de cálcio', 'Colágeno e proteínas não colagenosas', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `attempt_id` int NOT NULL,
  `user_id` int NOT NULL,
  `total_correct` int NOT NULL,
  `time_taken` int NOT NULL,
  `attempt_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `quiz_attempts`
--

INSERT INTO `quiz_attempts` (`attempt_id`, `user_id`, `total_correct`, `time_taken`, `attempt_date`) VALUES
(1, 2, 8, 146, '2024-12-21 15:36:21'),
(2, 2, 8, 194, '2024-12-21 15:43:05'),
(3, 2, 7, 289, '2024-12-21 16:14:07'),
(4, 2, 8, 232, '2024-12-21 16:19:28'),
(5, 2, 7, 284, '2024-12-21 16:30:32'),
(6, 2, 8, 201, '2024-12-21 16:34:56'),
(7, 1, 3, 0, '2024-12-21 16:56:46'),
(8, 2, 8, 0, '2024-12-21 17:00:36'),
(9, 2, 8, 0, '2024-12-21 17:04:28'),
(10, 1, 4, 32, '2024-12-21 17:25:51');

-- --------------------------------------------------------

--
-- Estrutura para tabela `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `data_nascimento` date NOT NULL,
  `escolaridade` enum('Ensino Fundamental','Ensino Médio','Ensino Superior','Pós-Graduação') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `users`
--

INSERT INTO `users` (`id`, `nome`, `email`, `senha`, `data_nascimento`, `escolaridade`) VALUES
(1, 'MARCIO ALBERTO DE BARROS', 'mrcbarros@gmail.com', '$2y$10$dZQEw1mH2kbaHjwhciZciOI8FnEBUKn6GfGX3gAds0UjSCAjky8te', '1973-10-25', 'Pós-Graduação'),
(2, 'Jeisa Samara morais de Souza ', 'jeisamorais@hotmail.com', '$2y$10$sPna62EnEQ0efGepQEKJMe6vw939lIdHFzVZ1t42hAJ6oD/sSPDh6', '1989-04-05', 'Ensino Superior'),
(3, 'Marcio Barros', 'marcio@gmail.com', '$2y$10$fdOWyCwMoo//QW9NP29ESe5NLN3wvcKJtE/l4L4CPz90OWRvlvDMG', '1973-10-25', 'Pós-Graduação');

-- --------------------------------------------------------

--
-- Estrutura para tabela `user_answers`
--

CREATE TABLE `user_answers` (
  `id` int NOT NULL,
  `attempt_id` int NOT NULL,
  `question_id` int NOT NULL,
  `user_answer` int NOT NULL,
  `is_correct` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `user_answers`
--

INSERT INTO `user_answers` (`id`, `attempt_id`, `question_id`, `user_answer`, `is_correct`) VALUES
(1, 1, 19, 1, 1),
(2, 1, 28, 2, 1),
(3, 1, 8, 2, 1),
(4, 1, 12, 2, 1),
(5, 1, 22, 3, 1),
(6, 1, 20, 1, 0),
(7, 1, 1, 1, 0),
(8, 1, 24, 1, 1),
(9, 1, 11, 2, 1),
(10, 1, 3, 1, 1),
(11, 2, 31, 4, 1),
(12, 2, 68, 4, 1),
(13, 2, 61, 4, 0),
(14, 2, 7, 3, 1),
(15, 2, 20, 2, 1),
(16, 2, 72, 1, 1),
(17, 2, 46, 1, 1),
(18, 2, 26, 2, 1),
(19, 2, 52, 3, 1),
(20, 2, 35, 1, 0),
(21, 3, 34, 2, 1),
(22, 3, 225, 1, 1),
(23, 3, 222, 1, 1),
(24, 3, 283, 1, 1),
(25, 3, 248, 2, 1),
(26, 3, 315, 1, 1),
(27, 3, 135, 3, 0),
(28, 3, 203, 1, 1),
(29, 3, 83, 4, 0),
(30, 3, 63, 3, 0),
(31, 4, 129, 1, 1),
(32, 4, 245, 3, 0),
(33, 4, 301, 1, 1),
(34, 4, 288, 1, 1),
(35, 4, 248, 2, 1),
(36, 4, 188, 2, 1),
(37, 4, 57, 2, 1),
(38, 4, 13, 3, 1),
(39, 4, 304, 4, 0),
(40, 4, 132, 2, 1),
(41, 5, 282, 4, 0),
(42, 5, 207, 4, 0),
(43, 5, 255, 1, 1),
(44, 5, 97, 1, 1),
(45, 5, 290, 1, 1),
(46, 5, 297, 1, 1),
(47, 5, 177, 1, 1),
(48, 5, 81, 3, 1),
(49, 5, 188, 2, 1),
(50, 5, 211, 2, 0),
(51, 6, 119, 1, 0),
(52, 6, 238, 1, 1),
(53, 6, 30, 2, 1),
(54, 6, 255, 1, 1),
(55, 6, 107, 2, 1),
(56, 6, 73, 3, 1),
(57, 6, 205, 2, 1),
(58, 6, 88, 3, 1),
(59, 6, 227, 1, 1),
(60, 6, 134, 4, 0),
(61, 7, 279, 1, 1),
(62, 7, 125, 2, 1),
(63, 7, 187, 2, 0),
(64, 7, 273, 2, 0),
(65, 7, 21, 3, 0),
(66, 7, 68, 2, 0),
(67, 7, 27, 2, 0),
(68, 7, 117, 3, 0),
(69, 7, 105, 2, 1),
(70, 7, 205, 3, 0),
(71, 8, 243, 1, 1),
(72, 8, 215, 2, 1),
(73, 8, 228, 1, 1),
(74, 8, 9, 3, 1),
(75, 8, 172, 1, 0),
(76, 8, 144, 3, 1),
(77, 8, 13, 3, 1),
(78, 8, 208, 3, 0),
(79, 8, 253, 1, 1),
(80, 8, 57, 2, 1),
(81, 9, 257, 1, 0),
(82, 9, 90, 2, 1),
(83, 9, 81, 3, 1),
(84, 9, 77, 1, 1),
(85, 9, 29, 2, 0),
(86, 9, 297, 1, 1),
(87, 9, 70, 3, 1),
(88, 9, 41, 2, 1),
(89, 9, 294, 1, 1),
(90, 9, 217, 1, 1),
(91, 10, 128, 2, 1),
(92, 10, 225, 3, 0),
(93, 10, 68, 2, 0),
(94, 10, 284, 3, 0),
(95, 10, 295, 3, 0),
(96, 10, 179, 3, 1),
(97, 10, 220, 3, 0),
(98, 10, 211, 1, 1),
(99, 10, 206, 1, 1),
(100, 10, 299, 2, 0);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`attempt_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Índices de tabela `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `user_answers`
--
ALTER TABLE `user_answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attempt_id` (`attempt_id`),
  ADD KEY `question_id` (`question_id`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=319;

--
-- AUTO_INCREMENT de tabela `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  MODIFY `attempt_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de tabela `user_answers`
--
ALTER TABLE `user_answers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `quiz_attempts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Restrições para tabelas `user_answers`
--
ALTER TABLE `user_answers`
  ADD CONSTRAINT `user_answers_ibfk_1` FOREIGN KEY (`attempt_id`) REFERENCES `quiz_attempts` (`attempt_id`),
  ADD CONSTRAINT `user_answers_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
