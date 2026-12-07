
create table Alunos (
    num_Aluno int not null PRIMARY KEY,
    nome_Aluno varchar(50) not null,
    email varchar(50)
);

SELECT * From Alunos 

insert into Alunos (num_Aluno, nome_Aluno,email) VALUES (1, 'João','jjjo@gmail');

create table Inscricao (
    num_Insc int not null PRIMARY KEY,
    data_Insc date,
        
);

create table Cursos (
    id_curso int not null PRIMARY KEY,
    nome_curso varchar(50) not null,
    
);

INSERT into Cursos (id_curso,nome_curso ) values (1,'TI'), (2, 'Redes');

create table Disciplina (
    id_disc int not null PRIMARY KEY,
    semestre int  not null,
    nome_Disciplina varchar(50),
    ano VARCHAR(50),
    id_curso int,
    FOREIGN KEY (id_curso)
    REFERENCES Cursos (id_curso),  

);

INSERT into Disciplina (id_disc,semestre,nome_Disciplina,ano) Values (1,2,'Introdução de Exel',1)


create table Professores (
    id_Prof int not null PRIMARY KEY,
    nome_Prof varchar(50) not null,
    email varchar(50), 
    id_disc int,
    FOREIGN KEY (id_disc)
    REFERENCES Disciplina (id_disc),

);

insert into Professores (id_Prof,nome_Prof,email) Values (1,'Pedro dias','Pedro2@gmail.com');

create table Curriculos (
    id_Curriculo int not null PRIMARY KEY,
    descricao Varchar(100),
    id_disc int,
    FOREIGN KEY (id_disc)
    REFERENCES Disciplina (id_disc),
    id_curso int,
    FOREIGN KEY (id_curso)
    REFERENCES Cursos (id_curso),  
    
);

create table Avalicoes (
    id_Aviacoes int not null PRIMARY KEY,
    resultado DECIMAL(2,2) not null,
    data_Avalicoes date,
    id_disc int,
    FOREIGN KEY (id_disc)
    REFERENCES Disciplina (id_disc),
);

create table Momentos (
    id_momento int not null PRIMARY KEY,
    descricao VARCHAR(50),
     id_Aviacoes int,
    FOREIGN KEY (id_Aviacoes)
    REFERENCES Avalicoes (id_Aviacoes),
    
);


ALTER table Inscricao 
    ADD CONSTRAINT num_Aluno
    FOREIGN KEY(num_Aluno)
    REFERENCES Alunos(num_Aluno) 
    
ALTER table Inscricao 
    ADD CONSTRAINT id_curso
    FOREIGN KEY(id_curso)
    REFERENCES Cursos(id_curso)
   

Drop Table Alunos;
Drop Table Inscricao;
Drop Table Cursos;
Drop Table Professores;
Drop Table Curriculos;
Drop Table Avalicoes;
Drop Table Disciplina;
Drop Table Momentos;

