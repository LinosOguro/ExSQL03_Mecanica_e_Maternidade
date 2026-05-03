create database maternidade
go
use maternidade

drop table if exists mae
create table mae(
	id integer not null identity(1001,1),
	nome varchar(60) not null,
	logradouro_endereco varchar(100) not null,
	numero_endereco integer not null check(numero_endereco > 0),
	cep_endereco char(8) not null,
	constraint chk_cep check(len(cep_endereco) = 8),
	complemento_endereco varchar(200) not null,
	telefone char(10) not null,
	constraint chk_telefone check(len(telefone) = 10),
	data_nasc date not null

	primary key (id)
)

drop table if exists bebe
create table bebe (
	id integer not null identity(1,1),
	nome varchar(60) not null,
	data_nasc date not null default(current_date),
	altura decimal(7,2) not null check(altura > 0),
	peso decimal(4,3) not null check(peso > 0),
	mae_id integer not null

	primary key (id)
	foreign key (mae_id) references mae (id)
)

drop table if exists medico
create table medico (
	crm_numero integer not null,
	crm_uf char(2) not null,
	nome varchar(60) not null,
	telefone_celular char(11) not null unique,
	constraint chk_telefone_celular check(len(telefone_celular) = 11),
	especialidade varchar(30) not null

	primary key (crm_numero, crm_uf)
)

drop table if exists bebe_medico
create table bebe_medico (
	bebe_id integer not null,
	medico_crmNum integer not null,
	medico_crmUf char(2) not null

	primary key (bebe_id, medico_crmNum, medico_crmUf)
	foreign key (bebe_id) references bebe (id),
	foreign key (medico_crmNum, medico_crmUf) references medico (crm_numero, crm_uf),
)

exec sp_help mae
exec sp_help bebe
exec sp_help medico
exec sp_help bebe_medico