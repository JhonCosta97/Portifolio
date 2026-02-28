show databases;
create database crud;
use crud;
create table clientes( id int primary key auto_increment,
nome char(30) not null, 
cpf char(15) not null, 
cidade char(30) default 'Brasilia', 
uf char(2) default 'DF',
data_cadastro date);

insert into clientes(nome,cpf,cidade,uf,data_cadastro) values('Pedro Ramos',
'111.111.111-22', default, default, now());
#OU
insert into clientes values(null,'Maria DB','222.222.222-33','Goiania','GO',now(),'23-12-10');

show tables;
select * from clientes;

#Comando para descrever o tipo dos campos na tabela
describe clientes;

#Comandos para deletar tabela e database
drop table clientes;
drop database crude;

#query para adicionar novo campo na tabela
alter table clientes add column data_nasc date;

#query para adicionar campo em uma determinada posição (After-depois, before- antes)
alter table clientes add data_nasc date after cpf;

#query para apagar a coluna data_nasc;
alter table clientes drop column data_nasc;
update clientes set data_nasc='20-12-10' where id=1;
update clientes set data_nasc='10-12-10' where id=2;

#Para apagar um registro(Tupla) da tabela (Uma linha da tabela)
delete from clientes where id=2;

#Select funciona para procurar dados dentro da tabela.
select nome, cpf from clientes;

insert into clientes value(null, 'Maria DB','222.333.444-33','98-08-10',default,default,now()),(null,'Gabriel','222.222.222-34','99-09-04',default,default,now());
select * from clientes;

#para lista os registros em ordem crescente
select * from clientes order by nome;

#para listar os registros em ordem decrescente
select * from clientes order by nome desc;

#select usando operador like;
select nome,cpf,cidade from clientes where nome like 'p%';
#listar nomes que tenham a ultima letra
select nome from clientes where nome like '%s';
#listar registros que sejam iguais a (ex = cidade)
select * from clientes where cidade ='Brasilia';
select nome, cpf from clientes where data_nasc <='2020-01-01';
#listar os nomes que tem a segunda letra a no nome.
select * from clientes where nome like '_a%';
#listar os nomes que tem a terceira letra no nome.
select * from clientes where nome like '__b%';
#listar os registros que tenham o termo 'ramos' em qualquer posição do nome
select * from clientes where nome like '%ramos%';
alter table clientes add column salario decimal after uf;
update clientes set salario=4500 where id=1;
update clientes set salario=6500 where id=3;
update clientes set salario=8500 where id=4;
select * from clientes;
select * from clientes where salario between 5000 and 7000;










