create table if not exists projetos (
	id serial,
	duracao smallint not null,
	descricao text not null,
	constraint pk_projetos 
		primary key (id)
);

create table if not exists enderecos (
	id serial,
	rua varchar(100) not null,
	bairro varchar(100) not null,
	numero smallint not null,
	constraint pk_enderecos
		primary key (id)
);

create table if not exists enderecos_projetos (
	endereco_id int,
	projeto_id int,
	constraint pk_enderecos_projetos
		primary key (endereco_id, projeto_id),
	constraint fk_enderecos_projetos_enderecos
		foreign key (endereco_id) 
			references enderecos(id),
	constraint fk_enderecos_projetos_projetos
		foreign key (projeto_id)
			references projetos(id)
);

create table if not exists equipamentos (
	id serial,
	descricao text not null,
	projeto_id int null,
	constraint pk_equipamentos
		primary key (id),
	constraint fk_equipamentos_projetos
		foreign key (projeto_id)
			references projetos(id)
);

create table if not exists enderecos_engenheiros (
	engenheiro_id varchar(11),
	endereco_id int,
	constraint pk_enderecos_engenheiros
		primary key (engenheiro_id,endereco_id)
);

create table if not exists engenheiros(
	crea varchar(10),
	nome varchar(100) not null,
	salario decimal(10,2) not null,
	constraint pk_engenheiros 
		primary key (crea)
);



create table if not exists telefones (
	id serial,
	ddd char(3) not null,
	numero char(11) not null,
	engenheiro_id varchar(10),
	constraint pk_telefones
		primary key (id),
	constraint fk_telefones_engenheiros
		foreign key (engenheiro_id)
			references engenheiros(crea)
);

create table if not exists atuacoes (
	engenheiro_id varchar(10),
	projeto_id int,
	funcao varchar (50) not null,
	qtd_horas smallint,
	constraint pk_atuacoes 
		primary key (engenheiro_id, projeto_id),
	constraint fk_atuacoes_engenheiros
		foreign key (engenheiro_id)
			references engenheiros(crea),
	constraint fk_atuacoes_projetos
		foreign key (projeto_id)
			references projetos(id)
			
);

--adicionando constraints a tables ja existentes
alter table if exists enderecos_engenheiros
	add constraint fk_enderecos_engenheiros_engenheiros
		foreign key (engenheiro_id)
			references engenheiros(crea),
	add constraint fk_enderecos_engenheiros_enderecos
		foreign key (endereco_id)
			references enderecos(id)
;

alter table if exists engenheiros
	add column cpf char(11) not null,
	add constraint un_engenheiros_cpf 
		unique (cpf);

--adicionando not null
alter table if exists atuacoes 
	alter column qtd_horas set not null
;

-- auto relacionamento
alter table if exists projetos 
	add column projeto_filho int null,
	add constraint fk_projetos_projeto_filho
		foreign key (projeto_filho)
			references projetos (id)
;






















