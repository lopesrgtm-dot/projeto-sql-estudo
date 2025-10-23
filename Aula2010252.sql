#comentário Simples
/* Comentários
mais longos*/

#criar bancos de dados 
/*para criar um banco de dados no mysql
ultilizamos o comnado create database
acompanhado do nome do banco que ira
criar Ex. create database NomeBD;*/ 

create database bdSenac; #executar CTRL+Enter 

#Apontar o BD que ira ultilizar.
/*Toda vez que iremos manipular um BD, devemos 
apontar o BD que iremos utilizar, para isso
ultilizamos o comando USE acompanhado do nome 
do BD. EX.: Use  nomeBD; */ 

use bdSenac;

#criar tabela para banco de dados
/*As tabelas que devem ser criadas no BD, são
todas as entidades modeladas em seu Modelo
lógico. Ex.: (Pessoas, Médicos, Carros, etc)
Para criar as tabelas no MySQL utilizamos
o comando create table nomeTabela (atributos,
tipoDados TamanhoDados, RestriçãoDados, ChaveDados)
conforme levantado em seu Dicionário de dados
EX: 
create table NomeTabela
(
atributo1 int auto_increment primary key,
atributo2 Varchar(255) not null,
...
atributon varchar(255)
);*/

create table pessoas
(
idPessoas int auto_increment primary key, 
nome varchar(150) not null,
dtNasc date
);

#MEDICOS (IdMedico, Nome, CRM)

create table medicos
(
idMedico int auto_increment primary key,
nome varchar(150) not null,
crm varchar(8)
);

#inserir dados na tabela

insert into pessoas(nome,dtNasc) value
("paula viana", "1988-09-02");

#Inserir dados na tabela
insert into pessoas (nome,dtNasc) values ("Wagner Ramos Toth","1981-05-23");

#como listar registros da tabela
select *from pessoas;

#inserir vários registros de uma vez na tabela
insert into medicos (nome,crm) values
("Paula", "123456SP"),
("Isabela", "234567SP"),
("Raiane", "345678SP");

#Listar registros da tabela Medicos
select * from medicos;

#criando tabela asssociativa
create table consultas
(
idConsulta int auto_increment primary key,
dtConsulta date,
hrConsulta time,
idPessoa int,
idMedico int,
#é a ponte que liga as chaves de pessoas a medicos para a associativa entre eles que é consulta. esse ex é a associativa entre elas
constraint fk_idPessoa_Consulta foreign key (idPessoa)
#origem de onde vem (tabela  pessoas chave idpessoas)
references pessoas(idPessoas),
constraint fk_idMedico_Consulta foreign key (idMedico)
references medicos(idMedico)
);
#vizualizar tabela select * from xxx
select * from pessoas;
select * from medicos;

#Inserir dados na tabela consultas
insert into consultas (dtConsulta,hrConsulta,idPessoa,idMedico)
values ("2025-10-22","08:30", 1, 5);

#listar as consultas
select * from consultas;

#listan consultas retornado nome da pessoa e do medico
select dtconsulta,hrconsulta,consultas.idPessoa,pessoas.nome,
consultas.idMedico,medicos.nome from consultas
inner join pessoas on consultas.idPessoa = pessoas.idPessoas
inner join medicos on medicos.idMedico = consultas.idMedico;

show tables;
describe pessoas;
describe consultas;
select * from medicos;

#atividade
#1. Fazer a inserção de mais 3 egistros na tabela Pessoas
insert into pessoas (nome, dtNasc) values ("Marcelo Marques","1989-08-30");
insert into pessoas (nome, dtNasc) values ("Andressa Souza","2000-05-25");

describe pessoas;
select * from pessoas;

insert into pessoas (nome, dtNasc) values ("Manuela Marques","2005-05-10");

select * from pessoas where nome = 'Wagner Ramos Toth';
delete from pessoas
where idPessoas = 2 AND nome = 'Wagner Ramos Toth';

#fazer a inserção de mais 1 registro na tabela Medicos

select * from medicos;
insert into medicos (nome,crm) values
("Mia Klfa","123455SP");

#3. Fazer a inserção de mais 3 registros na tabela Consultas
insert into consultas (dtConsulta,hrConsulta,idPessoa,idMedico)
value ("2025-10-22", "10:00", 3, 16),
("2025-10-22", "11:00", 4, 15),
("2025-10-22", "12:00", 5, 10);


select * from consultas;
select * from medicos;
select * from pessoas;
show tables;
select medicos.idMedico, medicos.nome, medicos.crm, pessoas.idPessoas, consultas.idConsulta
from consultas
inner join medicos on medicos.idMedico = consultas.idMedico
inner join pessoas on pessoas.idPessoas - consultas.idPessoa;
select pessoas.idPessoas
from pessoas
inner join consultas on pessoas.idPessoas = consultas.idPessoa;

insert into consultas (dtConsulta,hrConsulta,idPessoa,idMedico)
value ("2025-10-25", "10:00", 6, 5),
("2025-10-23", "18:00", 3, 9),
("2025-10-24", "15:00", 1,13);

-- Consultas personalizadas

#Mostrar todos os dados e campos de uma tabela
# * (significa tudo)
# Query: Select(selecione) *(tudo) from(para) nomeTabela;(o nome da tabela que esta usando): (mostra todos os registro de uma tabela)

#Mostrar todos os dados de tabela e mostrar somente alguns campos 
#Query: Select campo1, campo2,..., campoN from nomeTabela

select dtConsulta, hrConsulta from consultas;

/*Mostrar todos os dados e os campos especificos de uma tabela para um valor especifico.*/
/*Query: Select campo1,campo2,...,campoN from nomeTabela where campo=valor;
*/

select dtConsulta, hrConsulta from consultas
where dtconsulta="2025-10-22";

select dtConsulta, hrConsulta from consultas
where dtConsulta="2025-10-23";

select dtConsulta, hrConsulta from consultas
where hrConsulta="08:30";


/*mostrar todos os dados para um intervalo especificp ordenados por data de consulta.alter

Query:
Select campo1,campo2,...,campoN from nomeTabela where campo intervalo order by campoReferencia;
*/

select dtConsulta, hrConsulta from consultas
where dtConsulta between "2025-10-22" and "2025-10-24"
order by hrConsulta;

select dtConsulta, hrConsulta from consultas
where dtConsulta between "2025-10-22" and "2025-10-24"
order by hrConsulta desc;

select dtConsulta, hrConsulta from consultas
where dtConsulta between "2025-10-22" and "2025-10-24"
order by dtConsulta;







