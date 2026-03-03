#  Projeto meus jogos da Steam (MySQL)


# Estrutura do Banco de Dados

 -- 1. Criação do Ambiente
O banco `projeto_steam` foi estruturado para mostrar meu aprendizado com a linguagem sql utilizando o MySQL a organização entre jogos que possuo na minha biblioteca da Steam.

-- Inicialização do banco
CREATE DATABASE projeto_steam;
USE projeto_steam;


-- 2. Tabela de Jogos
CREATE TABLE jogos (
    id_jogo INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2),
    desenvolvedora VARCHAR(50),
    data_lancamento DATE
);

-- 3. Tabela de Requisitos (Foco em Hardware)
CREATE TABLE requisitos_hardware (
    id_req INT AUTO_INCREMENT PRIMARY KEY,
    id_jogo INT,
    cpu_minima VARCHAR(50),
    gpu_minima VARCHAR(50),
    ram_gb INT,
    FOREIGN KEY (id_jogo) REFERENCES jogos(id_jogo)
);

CREATE TABLE avaliacoes (
    id_review INT AUTO_INCREMENT PRIMARY KEY,
    id_jogo INT,
    nota_metacritic INT,
    percentual_positivo INT, -- Ex: 85 para 85% de reviews positivas na Steam
    total_reviews INT,
    FOREIGN KEY (id_jogo) REFERENCES jogos(id_jogo)
);

-- para inserir dados para nosso banco:

INSERT INTO jogos (nome, preco, desenvolvedora, data_lancamento) VALUES 
('Dragon Ball Z: Kakarot', 159.90, 'CyberConnect2', '2020-01-17');


INSERT INTO avaliacoes (id_jogo, nota_metacritic, percentual_positivo, total_reviews) VALUES 
(1, 87, 90, 45000), (2, 84, 96, 120000),(3, 76, 78, 25000);

INSERT INTO requisitos_hardware (id_jogo, cpu_minima, gpu_minima, ram_gb) VALUES 
(1, 'Intel Core i5-2400', 'GTX 660', 8),(2, 'Intel Core i3-530', 'GTX 460', 4),
(3, 'Intel Core i5-4460', 'GTX 1060', 8);



-- fazendo algumas buscas utilizando where


select id_jogo, nome, desenvolvedora
from jogos
where desenvolvedora = 'Bandai Namco';

select id_jogo, nome, desenvolvedora
from jogos
where desenvolvedora like '%Bandai%';

select nome, desenvolvedora
from jogos
where nome like '%Dar%'
order by nome desc;


-- fazendo join, para trazer informações da adicionares dos jogos em outras tabelas.

select j.nome, j.desenvolvedora, r.cpu_minima, r.gpu_minima, a.percentual_positivo, a.total_reviews
from jogos j
inner join requisitos_hardware r on j.id_jogo = r.id_jogo
inner join avaliacoes a on j.id_jogo = a.id_jogo
order by a.nota_metacritic desc;


select j.nome, j.desenvolvedora, r.cpu_minima, r.gpu_minima, t.percentual_positivo ,t.total_reviews
from jogos j
inner join requisitos_hardware r 
on j.id_jogo = r.id_jogo
inner join avaliacoes t 
on j.id_jogo = t.id_jogo
where total_reviews > 60000
order by percentual_positivo desc;


-- Parar apagar um registro, tive que realizar um inner join, pois, para apagar um registro da tabela pai, primeiro precisa remover as tabelas filhos 

delimiter $

create procedure pesquisa(id int)
    begin
        select j.id_jogo, r.id_req, a.id_review, j.nome
        from jogos j
        inner join requisitos_hardware r
        on j.id_jogo = r.id_jogo 
        inner join avaliacoes a
        on j.id_jogo = a.id_jogo
        where j.id_jogo = id;
    end $

delimiter ;
 
saída:
+---------+--------+-----------+---------------------+
| id_jogo | id_req | id_review | nome                |
+---------+--------+-----------+---------------------+
|      24 |     24 |        24 | God of War Ragnarok |
+---------+--------+-----------+---------------------+


-- logo depois desse passo, eu realizei uma procedure que apaga de uma só vez um jogo com registros vinculados a ele 


DELIMITER $

CREATE PROCEDURE excluir_jogo_completo(id_alvo INT)
BEGIN
    DELETE FROM requisitos_hardware WHERE id_jogo = id_alvo;
    DELETE FROM avaliacoes WHERE id_jogo = id_alvo;
    
    DELETE FROM jogos WHERE id_jogo = id_alvo;
    

    SELECT CONCAT('Jogo ID ', id_alvo, ' e suas dependências foram removidos com sucesso.') AS status;
END $

DELIMITER ;
saída:
+--------------------------------------------------------------+
| status                                                       |
+--------------------------------------------------------------+
| Jogo ID 24 e suas dependências foram removidos com sucesso.  |
+--------------------------------------------------------------+

-- utilizando view para facilitar a pesquisa 

CREATE VIEW v_performance_jogos AS
SELECT 
    j.nome, 
    j.desenvolvedora, 
    j.preco, 
    a.nota_metacritic,
    a.percentual_positivo
FROM jogos j
INNER JOIN avaliacoes a ON j.id_jogo = a.id_jogo;

SELECT * FROM v_resumo_mercado WHERE Nota > 90;
saída:
/*
+---------------------------------+--------------------+-------+-----------------+---------------------+
| nome                            | desenvolvedora     | preco | nota_metacritic | percentual_positivo |
+---------------------------------+--------------------+-------+-----------------+---------------------+
| Chrono Trigger                  | Square Enix        | 50.00 |              92 |                  98 |
| Disco Elysium                   | ZA/UM              | 75.00 |              93 |                  96 |
| The Elder Scrolls IV: Oblivion  | Bethesda           | 49.00 |              94 |                  95 |
| Baldur's Gate 2                 | BioWare            | 37.00 |              91 |                  93 |
| Divinity: Original Sin 2        | Larian Studios     | 90.00 |              93 |                  97 |
| Hollow Knight                   | Team Cherry        | 27.99 |              90 |                  97 |
| Hades II                        | Supergiant Games   | 88.00 |              90 |                  98 |
| Bloodborne                      | FromSoftware       | 99.00 |              92 |                  96 |
| Cyberpunk 2077: Phantom Liberty | CD Projekt Red     | 99.00 |              89 |                  92 |
| The Witcher 2                   | CD Projekt Red     | 36.00 |              88 |                  94 |
| BlazBlue: Central Fiction       | Arc System Works   | 75.00 |              88 |                  97 |
| Grand Theft Auto V              | Rockstar North     | 69.90 |              96 |                  95 |
| Hollow Knight: Silksong         | Team Cherry        |  0.00 |              95 |                  98 |
| Sea of Stars                    | Sabotage Studio    | 99.99 |              91 |                  96 |
| Dave the Diver                  | MINTROCKET         | 59.99 |              90 |                  97 |
| Batman: Arkham Knight           | Rocksteady Studios | 36.99 |              87 |                  94 |
| Spelunky 2                      | Mossmouth          | 37.99 |              91 |                  96 |
| Vampire Survivors               | poncle             | 12.99 |              86 |                  98 |
| Subnautica                      | Unknown Worlds     | 57.99 |              91 |                  96 |
| Phasmophobia                    | Kinetic Games      | 44.99 |              88 |                  94 |
+---------------------------------+--------------------+-------+-----------------+---------------------+ */


E esta é algumas das minhas habilidades com lingugem de sql usando o MySQL!!
espero que tenham gostado, estou a disposição para quaisquer dúvidas.

att; Lucas Azevedo Miranda
