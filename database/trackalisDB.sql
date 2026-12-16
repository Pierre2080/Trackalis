-- create database TrackalisDB; 
use TrackalisDB;
set default_storage_engine = "InnoDB";

drop table if exists critica;
drop table if exists biblioteca;
drop table if exists conteudo_genero;
drop table if exists genero;
drop table if exists conteudo;
drop table if exists perfil;
drop table if exists conta;

create table conta(
id int auto_increment primary key,
nome_usuario varchar(40) unique not null,
email varchar(50) unique not null,
email_verificado_em datetime,
senha_hash varchar(255) not null,
estatus varchar(15) default 'ativo',
criada_em datetime default current_timestamp
);

create table perfil(
id int auto_increment primary key,
id_conta int not null unique,
nome_comp varchar(80) not null,
nome_publico varchar(40) not null,
data_nasc date not null,
telefone varchar(16) not null,
avatar_url text not null,
localidade varchar(60) not null,
foreign key(id_conta) references conta (id) on delete cascade
);

create table conteudo(
id int auto_increment primary key,
titulo varchar(150) not null,
tipo varchar(10) not null,
id_externo varchar(50) not null,
descricao text,
elenco text,
ano smallint,
capa_url text,
unique(tipo, id_externo)
);

create table genero(
id int auto_increment primary key,
nome varchar(40) unique not null
);

CREATE TABLE conteudo_genero (
id_conteudo int not null,
id_genero int not null,
primary key (id_conteudo, id_genero),
foreign key (id_conteudo) references conteudo (id) on delete cascade,
foreign key (id_genero) references genero (id) on delete cascade
);

create table biblioteca(
id_conta int not null,
id_conteudo int not null,
estatus varchar(15) not null default 'quero ver',
nota tinyint null check (nota between 1 and 10),
atualizado_em datetime not null default current_timestamp on update current_timestamp,
primary key (id_conta, id_conteudo),
foreign key (id_conta) references conta (id) on delete cascade,
foreign key (id_conteudo) references conteudo (id) on delete cascade
);

create table critica(
id int auto_increment primary key,
id_conta int not null,
id_conteudo int not null,
texto text not null,
criado_em datetime not null default current_timestamp,
unique (id_conta, id_conteudo),
foreign key (id_conta) references conta (id) on delete cascade,
foreign key (id_conteudo) references conteudo (id) on delete cascade
);