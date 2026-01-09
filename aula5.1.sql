LOAD DATA INFILE 'C:\\analista_dados_arquivos\\cartoes.csv'
INTO TABLE cartoes
CHARACTER SET latin1
FIELDS TERMINATED BY ';'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES 
(id_cartao,tipo,data_emissao);

SELECT * FROM cartoes