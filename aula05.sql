CREATE DATABASE transporte;

USE transporte;[

CREATE TABLE cartoes (
	id_cartao BIGINT PRIMARY KEY,
	tipo VARCHAR(20),
	data_emissao DATE
    );
        
CREATE TABLE linhas (
   id_linha INT,
   codigo VARCHAR(10),
   descricao VARCHAR(100),
   PRIMARY KEY (id_linha)
   );
   
CREATE TABLE veiculos (
   id_veiculo INT,
   prefixo VARCHAR(10),
   id_linha INT,
   PRIMARY KEY (id_veiculo),
   FOREIGN KEY (id_linha) REFERENCES linhas (id_linha)
   );
   
CREATE TABLE viagens (
   id_viagem BIGINT,
   id_cartao BIGINT,
   id_veiculo INT,
   data_hora DATETIME,
   local_embarque VARCHAR(100),
   PRIMARY KEY (id_viagem),
   FOREIGN KEY (id_cartao) REFERENCES cartoes (id_cartao),
   FOREIGN KEY (id_veiculo) REFERENCES veiculos (id_veiculo)
   );

CREATE TABLE gps_veiculo (
   id_gps BIGINT,
   id_veiculo INT,
   data_hora DATETIME,
   latitude DECIMAL(10,6),
   longitude DECIMAL(10,6),
   velocidade DECIMAL(5,2),
   PRIMARY KEY (id_gps),
   FOREIGN KEY (id_veiculo) REFERENCES veiculos (id_veiculo)
   );
