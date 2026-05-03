create database mecanica
go
use mecanica

drop table if exists cliente
create table cliente (
	id integer not null identity(3401,15),
	nome varchar(100) not null,
	logradouro varchar(200) not null,
	numero integer not null check(numero > 0),
	cep char(8) not null,
	constraint chk_cep check(len(cep) = 8),
	complemento varchar(255) not null

	primary key (id)
)

drop table if exists telefone_cliente
create table telefone_cliente (
	cliente_id integer not null,
	telefone varchar(11) not null,
	constraint chk_telefone_cliente check(len(telefone) = 10 or len(telefone) = 11),

	primary key (telefone, cliente_id),
	foreign key (cliente_id) references cliente (id)
)

drop table if exists veiculo
create table veiculo (
	placa char(7) not null,
	constraint chk_placa check(len(placa) = 7),
	marca varchar(30) not null,
	modelo varchar(30) not null,
	cor varchar(15) not null,
	ano_fabricacao integer not null check(ano_fabricacao > 1997),
	ano_modelo integer not null check(ano_modelo > 1997),
	check(ano_modelo = ano_fabricacao or ano_modelo = ano_fabricacao + 1),
	data_aquisicao date not null,
	cliente_id integer not null

	primary key (placa)
	foreign key (cliente_id) references cliente (id)
)

drop table if exists categoria
create table categoria (
	id integer not null identity(1,1),
	categoria varchar(10) not null,
	valor_hora decimal(4,2) not null check(valor_hora > 0),
	constraint chk_categoria_valor_hora check (
		(categoria = upper('estagiario') and valor_hora > 15.00) or
		(categoria = upper('nivel 1') and valor_hora > 25.00) or
		(categoria = upper('nivel 2') and valor_hora > 35.00) or
		(categoria = upper('nivel 3') and valor_hora > 50.00)
	),
	primary key (id)
)

drop table if exists funcionario
create table funcionario (
	id integer not null identity(101,1),
	nome varchar(100) not null,
	logradouro varchar(200) not null,
	numero integer not null check(numero > 0),
	telefone char(11) not null constraint chk_telefone_funcionario check(len(telefone) = 10 or len(telefone) = 11),
	categoria_habilitacao varchar(2),
	check(upper(categoria_habilitacao) = 'A' or upper(categoria_habilitacao) = 'B' or upper(categoria_habilitacao) = 'C' 
	or upper(categoria_habilitacao) = 'D' or upper(categoria_habilitacao) = 'E'),
	categoria_id integer not null

	primary key (id)
	foreign key (categoria_id) references categoria (id)
)

drop table if exists peca
create table peca (
	id integer not null identity(101,1),
	nome varchar(30) not null unique,
	preco decimal(4,2) not null check(preco > 0),
	estoque integer not null check(estoque > 10)

	primary key (id)
)

drop table if exists reparos
create table reparos (
	veiculo_placa char(7) not null,
	funcionario_id integer not null,
	peca_id integer not null,
	data_reparo date not null default(current_date),
	custo_total decimal(4,2) not null check(custo_total > 0),
	tempo integer not null check(tempo > 0)

	primary key (data_reparo)
	foreign key (veiculo_placa) references veiculo (placa),
	foreign key (funcionario_id) references funcionario (id),
	foreign key (peca_id) references peca (id)
)

exec sp_help cliente
exec sp_help telefone_cliente
exec sp_help veiculo
exec sp_help peca
exec sp_help funcionario
exec sp_help categoria
exec sp_help reparos