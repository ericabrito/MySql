CREATE TABLE cursos ( 
	id_cursos INT PRIMARY KEY,
    nome VARCHAR (100) NOT NULL
    );
    
    CREATE TABLE professores (
		id_professor INT PRIMARY KEY,
        nome VARCHAR(50) NOT NULL,
        email VARCHAR(70) NOT NULL UNIQUE
        );
        
        CREATE TABLE turmas(
				id_turma INT PRIMARY KEY,
				nome VARCHAR(50),
				id_cursos INT NOT NULL,
				id_professor INT NOT NULL,
				FOREIGN KEY (id_cursos) REFERENCES cursos(id_cursos),
				FOREIGN KEY (id_professor) REFERENCES professores (id_professor)
            );
            
            CREATE TABLE alunos (
				id_aluno INT PRIMARY KEY,
				nome VARCHAR(50) NOT NULL,
				email VARCHAR(70) NOT NULL UNIQUE
            );
            
            CREATE TABLE matriculas (
				id_matricula INT PRIMARY KEY,
				id_aluno INT NOT NULL,
				id_turma INT NOT NULL,
				data_matricula DATE,
				FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno),
				FOREIGN KEY (id_turma) REFERENCES turmas(id_turma)
            );