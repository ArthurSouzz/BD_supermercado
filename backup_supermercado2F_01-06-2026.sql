-- --------------------------------------------------------
-- Servidor:                     127.0.0.1
-- Versão do servidor:           8.0.42 - MySQL Community Server - GPL
-- OS do Servidor:               Win64
-- HeidiSQL Versão:              12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Copiando estrutura do banco de dados para supermercado2f
DROP DATABASE IF EXISTS `supermercado2f`;
CREATE DATABASE IF NOT EXISTS `supermercado2f` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `supermercado2f`;

-- Copiando estrutura para tabela supermercado2f.cargo
DROP TABLE IF EXISTS `cargo`;
CREATE TABLE IF NOT EXISTS `cargo` (
  `codCargo` int NOT NULL AUTO_INCREMENT,
  `nomeCargo` varchar(100) NOT NULL,
  `setor` varchar(100) NOT NULL,
  `salarioInicial` float NOT NULL,
  `cargaHorariaDiaria` float NOT NULL,
  PRIMARY KEY (`codCargo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela supermercado2f.cargo: ~5 rows (aproximadamente)
INSERT INTO `cargo` (`codCargo`, `nomeCargo`, `setor`, `salarioInicial`, `cargaHorariaDiaria`) VALUES
	(1, 'GERENTE', 'Administrativo', 4500.75, 8),
	(2, 'Padeiro', 'Padaria', 2000, 8),
	(3, 'AÇOUGUEIRO', 'Açougue', 2100, 8),
	(4, 'Repositor', 'Estoque', 1621, 8),
	(5, 'Caixa', 'Caixa', 1621, 8);

-- Copiando estrutura para tabela supermercado2f.categoria
DROP TABLE IF EXISTS `categoria`;
CREATE TABLE IF NOT EXISTS `categoria` (
  `codCategoria` int NOT NULL AUTO_INCREMENT,
  `nomeCategoria` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`codCategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela supermercado2f.categoria: ~17 rows (aproximadamente)
INSERT INTO `categoria` (`codCategoria`, `nomeCategoria`) VALUES
	(1, 'PADARIA'),
	(2, 'CARNES E DERIVADOS'),
	(3, 'HIGIENE'),
	(4, 'PERECÍVEIS'),
	(5, 'BEBIDAS ALCOÓLICAS'),
	(6, 'LIMPEZA'),
	(7, 'BEBIDAS NÃO ALCOÓLICAS'),
	(8, 'FRIOS'),
	(9, 'DOCES'),
	(10, 'HORTIFRUTI'),
	(11, 'FRUTOS DO MAR'),
	(12, 'UTENSÍLIO'),
	(13, 'CEREAIS'),
	(14, 'COSMÉTICOS'),
	(15, 'PETSHOP'),
	(19, 'AUTOMOTIVO'),
	(20, 'SOBREMESAS'),
	(21, 'MERCEARIA'),
	(22, 'LATICINIOS');

-- Copiando estrutura para tabela supermercado2f.cliente
DROP TABLE IF EXISTS `cliente`;
CREATE TABLE IF NOT EXISTS `cliente` (
  `codCliente` int NOT NULL AUTO_INCREMENT,
  `nomeCliente` varchar(300) NOT NULL,
  `cpf` varchar(15) DEFAULT NULL,
  `endereco` varchar(150) DEFAULT NULL,
  `bairro` varchar(150) DEFAULT NULL,
  `cep` varchar(150) DEFAULT '37.750-000',
  `cidade` varchar(150) DEFAULT 'Machado',
  `estado` char(2) DEFAULT 'MG',
  `dataNascimento` date DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefones` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`codCliente`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;

-- Copiando dados para a tabela supermercado2f.cliente: ~5 rows (aproximadamente)
INSERT INTO `cliente` (`codCliente`, `nomeCliente`, `cpf`, `endereco`, `bairro`, `cep`, `cidade`, `estado`, `dataNascimento`, `email`, `telefones`) VALUES
	(1, 'Cliente à vista', NULL, NULL, NULL, '37.750-000', 'Machado', 'MG', '2026-05-21', NULL, NULL),
	(2, 'Alfredo Telles', NULL, NULL, NULL, '37.135-254', 'Alfenas', 'MG', '2000-11-15', NULL, NULL),
	(3, 'Amanda Pereira', NULL, NULL, NULL, '37.210-000', 'Itumirim', 'MG', '1949-02-20', NULL, NULL),
	(4, 'Alberto Telles Silva', NULL, NULL, NULL, '37.750-000', 'Machado', 'MG', NULL, NULL, NULL),
	(5, 'Tiago Carvalho', '888.888.888-88', 'Praça Antônio Carlos, 54', 'Centro', '', '', '', '2001-07-25', 'tiago_carvalho2001@gmail.com', '(35)98844-4455');

-- Copiando estrutura para tabela supermercado2f.funcionario
DROP TABLE IF EXISTS `funcionario`;
CREATE TABLE IF NOT EXISTS `funcionario` (
  `codFuncionario` int NOT NULL AUTO_INCREMENT,
  `cargo_codCargo` int NOT NULL,
  `nomeFuncionario` varchar(300) NOT NULL,
  `cpf` varchar(15) NOT NULL,
  `rg` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `carteiraTrabalho` varchar(15) NOT NULL,
  `dataNascimento` date NOT NULL,
  `telefone` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `endereco` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `bairro` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cep` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `cidade` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `estado` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `dataAdmissao` date DEFAULT NULL,
  `dataDemissao` date DEFAULT NULL,
  `curriculo` longtext,
  `salarioAtual` float DEFAULT NULL,
  PRIMARY KEY (`codFuncionario`),
  KEY `FK_funcionario_cargo` (`cargo_codCargo`),
  CONSTRAINT `FK_funcionario_cargo` FOREIGN KEY (`cargo_codCargo`) REFERENCES `cargo` (`codCargo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela supermercado2f.funcionario: ~5 rows (aproximadamente)
INSERT INTO `funcionario` (`codFuncionario`, `cargo_codCargo`, `nomeFuncionario`, `cpf`, `rg`, `carteiraTrabalho`, `dataNascimento`, `telefone`, `endereco`, `bairro`, `cep`, `cidade`, `estado`, `dataAdmissao`, `dataDemissao`, `curriculo`, `salarioAtual`) VALUES
	(1, 1, 'Carlos Gomes', '123.456.789-10', 'MG 11.999.777', 'M 1212', '1985-04-15', '(35)3295-4545', 'Avenida Arthur Bernardes, 23', 'Centro', '37.750-000', 'Machado', 'MG', NULL, NULL, NULL, 5100),
	(2, 2, 'Reinaldo Alves', '999.888.888-23', 'MG 55.555.555', 'M 2345', '1980-08-18', '(35)98844-4545', 'Rua Beija Flor, 55', 'Vila Centenária', '37.750-000', 'Machado', 'MG', NULL, NULL, NULL, 2200.5),
	(3, 4, 'Gustavo Alves', '036.777.666-55', NULL, 'M 123456', '1980-12-21', '(35)98877-7777', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1800.75),
	(4, 5, 'Fabrício Almeida', '444.777.666-10', NULL, 'M 987654', '1949-11-02', '(35)3295-9700', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1800.75),
	(5, 5, 'Ana Maria Telles', '036.888.777-11', NULL, 'M 99999', '1971-04-20', '(35)91111-2222', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1800.75);

-- Copiando estrutura para tabela supermercado2f.marca
DROP TABLE IF EXISTS `marca`;
CREATE TABLE IF NOT EXISTS `marca` (
  `codMarca` int NOT NULL AUTO_INCREMENT,
  `nomeMarca` varchar(150) NOT NULL,
  PRIMARY KEY (`codMarca`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela supermercado2f.marca: ~0 rows (aproximadamente)
INSERT INTO `marca` (`codMarca`, `nomeMarca`) VALUES
	(1, 'Pantene'),
	(2, 'Skala'),
	(3, 'Dove'),
	(4, 'Elséve'),
	(5, 'Haskell'),
	(6, 'Fabricação Própria'),
	(7, 'Rural'),
	(8, 'Friboi'),
	(9, 'Bio Extratus'),
	(10, 'Seda'),
	(11, 'tatiana'),
	(12, 'três corações'),
	(13, 'Liza'),
	(14, 'Itambé');

-- Copiando estrutura para procedure supermercado2f.proc_InsereCliente
DROP PROCEDURE IF EXISTS `proc_InsereCliente`;
DELIMITER //
CREATE PROCEDURE `proc_InsereCliente`(
	IN `nomeNovo` VARCHAR(300),
	IN `cpfNovo` VARCHAR(15),
	IN `enderecoNovo` VARCHAR(150),
	IN `bairroNovo` VARCHAR(150),
	IN `cepNovo` VARCHAR(150),
	IN `cidadeNovo` VARCHAR(150),
	IN `estadoNovo` CHAR(2),
	IN `dataNascimentoNovo` DATE,
	IN `emailNovo` VARCHAR(150),
	IN `telefonesNovo` VARCHAR(300)
)
BEGIN
	INSERT INTO cliente(nomeCliente, cpf, endereco, bairro, cep, cidade, 
	estado, dataNascimento, email, telefones) 
	VALUES(nomeNovo, cpfNovo, enderecoNovo, bairroNovo, cepNovo, cidadeNovo, 
	estadoNovo, dataNascimentoNovo, emailNovo, telefonesNovo) ;
END//
DELIMITER ;

-- Copiando estrutura para procedure supermercado2f.proc_insereMarca
DROP PROCEDURE IF EXISTS `proc_insereMarca`;
DELIMITER //
CREATE PROCEDURE `proc_insereMarca`(
	IN `nomeNovo` VARCHAR(150)
)
BEGIN
	INSERT INTO marca(nomeMarca) VALUES(nomeNovo);
END//
DELIMITER ;

-- Copiando estrutura para tabela supermercado2f.produto
DROP TABLE IF EXISTS `produto`;
CREATE TABLE IF NOT EXISTS `produto` (
  `codProduto` int NOT NULL AUTO_INCREMENT,
  `nomeProduto` varchar(300) NOT NULL,
  `validade` date DEFAULT NULL,
  `caracteristicas` varchar(800) DEFAULT NULL,
  `precoCusto` double NOT NULL,
  `precoVenda` double(7,2) NOT NULL,
  `categoria_codCategoria` int NOT NULL,
  `marca_codMarca` int DEFAULT NULL,
  PRIMARY KEY (`codProduto`),
  KEY `FK_produto_categoria` (`categoria_codCategoria`),
  KEY `FK_produto_marca` (`marca_codMarca`),
  CONSTRAINT `FK_produto_categoria` FOREIGN KEY (`categoria_codCategoria`) REFERENCES `categoria` (`codCategoria`),
  CONSTRAINT `FK_produto_marca` FOREIGN KEY (`marca_codMarca`) REFERENCES `marca` (`codMarca`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Copiando dados para a tabela supermercado2f.produto: ~5 rows (aproximadamente)
INSERT INTO `produto` (`codProduto`, `nomeProduto`, `validade`, `caracteristicas`, `precoCusto`, `precoVenda`, `categoria_codCategoria`, `marca_codMarca`) VALUES
	(1, 'Pão francês - KG', NULL, NULL, 3.5, 5.45, 1, 6),
	(2, 'Broa - unidade', NULL, NULL, 2.4, 4.24, 1, 6),
	(3, 'Abacaxi pérola - unidade', NULL, NULL, 5.7, 6.90, 10, 7),
	(4, 'Alcatra - KG', NULL, NULL, 34.1, 57.10, 2, 8),
	(5, 'Shampoo Cachos Definidos', '2027-12-25', NULL, 12.8, 21.90, 3, 4),
	(6, 'Arroz tipo 1 5kg', '2026-12-15', NULL, 18.5, 24.90, 21, 11),
	(7, 'Feijão Carioca 1kg', '2026-11-01', NULL, 5.8, 8.49, 21, 11),
	(8, 'Óleo de soja 900ml', '2027-06-01', NULL, 4.9, 7.29, 21, 13),
	(9, 'Leite Integral 1L', '2026-09-13', NULL, 3.95, 5.99, 22, 14),
	(10, 'Café torrado moído 500g', '2026-12-09', NULL, 24.9, 36.00, 21, 12);

-- Copiando estrutura para view supermercado2f.vi_5produtosmaisbaratos
DROP VIEW IF EXISTS `vi_5produtosmaisbaratos`;
-- Criando tabela temporária para evitar erros de dependência de VIEW
CREATE TABLE `vi_5produtosmaisbaratos` (
	`nomeProduto` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`precoVenda` DOUBLE(7,2) NOT NULL,
	`nomeMarca` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci'
) ENGINE=MyISAM;

-- Copiando estrutura para view supermercado2f.vi_5produtosvencimento
DROP VIEW IF EXISTS `vi_5produtosvencimento`;
-- Criando tabela temporária para evitar erros de dependência de VIEW
CREATE TABLE `vi_5produtosvencimento` (
	`nomeProduto` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`precoVenda` DOUBLE(7,2) NOT NULL,
	`dataValidade` VARCHAR(1) NULL COLLATE 'utf8mb4_0900_ai_ci',
	`nomeMarca` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`nomeCategoria` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci'
) ENGINE=MyISAM;

-- Copiando estrutura para view supermercado2f.vi_catalogoprodutos
DROP VIEW IF EXISTS `vi_catalogoprodutos`;
-- Criando tabela temporária para evitar erros de dependência de VIEW
CREATE TABLE `vi_catalogoprodutos` (
	`codProduto` INT NOT NULL,
	`nomeProduto` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`precoVenda` DOUBLE(7,2) NOT NULL,
	`nomeCategoria` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci'
) ENGINE=MyISAM;

-- Copiando estrutura para view supermercado2f.vi_contatosfuncionarios
DROP VIEW IF EXISTS `vi_contatosfuncionarios`;
-- Criando tabela temporária para evitar erros de dependência de VIEW
CREATE TABLE `vi_contatosfuncionarios` (
	`nomeFuncionario` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`telefone` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`nomeCargo` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci'
) ENGINE=MyISAM;

-- Copiando estrutura para view supermercado2f.vi_salariofuncionarios
DROP VIEW IF EXISTS `vi_salariofuncionarios`;
-- Criando tabela temporária para evitar erros de dependência de VIEW
CREATE TABLE `vi_salariofuncionarios` (
	`codFuncionario` INT NOT NULL,
	`nomeFuncionario` VARCHAR(1) NOT NULL COLLATE 'utf8mb4_0900_ai_ci',
	`salarioAtual` FLOAT NULL
) ENGINE=MyISAM;

-- Removendo tabela temporária e criando a estrutura VIEW final
DROP TABLE IF EXISTS `vi_5produtosmaisbaratos`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vi_5produtosmaisbaratos` AS select `p`.`nomeProduto` AS `nomeProduto`,`p`.`precoVenda` AS `precoVenda`,`m`.`nomeMarca` AS `nomeMarca` from (`produto` `p` join `marca` `m` on((`p`.`marca_codMarca` = `m`.`codMarca`))) order by `p`.`precoVenda` limit 5
;

-- Removendo tabela temporária e criando a estrutura VIEW final
DROP TABLE IF EXISTS `vi_5produtosvencimento`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vi_5produtosvencimento` AS select `p`.`nomeProduto` AS `nomeProduto`,`p`.`precoVenda` AS `precoVenda`,date_format(`p`.`validade`,'%d/%m/%Y') AS `dataValidade`,`m`.`nomeMarca` AS `nomeMarca`,`c`.`nomeCategoria` AS `nomeCategoria` from ((`produto` `p` join `marca` `m` on((`p`.`marca_codMarca` = `m`.`codMarca`))) join `categoria` `c` on((`p`.`categoria_codCategoria` = `c`.`codCategoria`))) where (`p`.`validade` is not null) order by `p`.`validade` limit 5
;

-- Removendo tabela temporária e criando a estrutura VIEW final
DROP TABLE IF EXISTS `vi_catalogoprodutos`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vi_catalogoprodutos` AS select `produto`.`codProduto` AS `codProduto`,`produto`.`nomeProduto` AS `nomeProduto`,`produto`.`precoVenda` AS `precoVenda`,`categoria`.`nomeCategoria` AS `nomeCategoria` from (`produto` join `categoria` on((`produto`.`categoria_codCategoria` = `categoria`.`codCategoria`))) order by `produto`.`nomeProduto`
;

-- Removendo tabela temporária e criando a estrutura VIEW final
DROP TABLE IF EXISTS `vi_contatosfuncionarios`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vi_contatosfuncionarios` AS select `funcionario`.`nomeFuncionario` AS `nomeFuncionario`,`funcionario`.`telefone` AS `telefone`,`cargo`.`nomeCargo` AS `nomeCargo` from (`funcionario` join `cargo` on((`funcionario`.`cargo_codCargo` = `cargo`.`codCargo`)))
;

-- Removendo tabela temporária e criando a estrutura VIEW final
DROP TABLE IF EXISTS `vi_salariofuncionarios`;
CREATE ALGORITHM=UNDEFINED SQL SECURITY DEFINER VIEW `vi_salariofuncionarios` AS select `f`.`codFuncionario` AS `codFuncionario`,`f`.`nomeFuncionario` AS `nomeFuncionario`,`f`.`salarioAtual` AS `salarioAtual` from `funcionario` `f`
;

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
