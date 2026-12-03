-- Mova+ | src/main/resources/schema.sql (SQLite)

CREATE TABLE IF NOT EXISTS usuario (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  perfil          TEXT NOT NULL CHECK (perfil IN ('ALUNO', 'INSTRUTOR', 'ADMINISTRADOR')),
  nome            TEXT NOT NULL,
  email           TEXT NOT NULL UNIQUE,
  senha_hash      TEXT NOT NULL 
);

CREATE TABLE IF NOT EXISTS instrutor (
  usuario_id              INTEGER PRIMARY KEY,
  registro_profissional   TEXT NOT NULL,
  projeto                 TEXT NOT NULL,
  
  FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS aluno (
  usuario_id              INTEGER PRIMARY KEY,
  peso_corporal           REAL NOT NULL CHECK (peso_corporal > 0),
  objetivo                TEXT NOT NULL,
  restricoes              TEXT,
  local_treino            TEXT NOT NULL CHECK (local_treino IN ('CASA', 'PRACA', 'ACADEMIA_POPULAR', 'ACADEMIA')),
  instrutor_id            INTEGER,
  
  FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE,
  FOREIGN KEY (instrutor_id) REFERENCES instrutor(usuario_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS administrador (
  usuario_id              INTEGER PRIMARY KEY,
  nivel_acesso            INTEGER NOT NULL CHECK (nivel_acesso >= 1),
  
  FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS exercicio (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  nome            TEXT NOT NULL UNIQUE,
  grupo_muscular  TEXT NOT NULL CHECK (grupo_muscular IN ('PEITO', 'COSTAS', 'PERNAS', 'OMBROS', 'ABDOMEN', 'BRACOS')),
  tipo            TEXT NOT NULL CHECK (tipo IN ('CARGA', 'PESO_CORPORAL')),
  equipamento     TEXT
);

CREATE TABLE IF NOT EXISTS ficha (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  aluno_id        INTEGER NOT NULL,
  nome            TEXT NOT NULL,

  FOREIGN KEY (aluno_id) REFERENCES aluno(usuario_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS item_ficha (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  ficha_id        INTEGER NOT NULL,
  exercicio_id    INTEGER NOT NULL,
  series_alvo     INTEGER NOT NULL CHECK (series_alvo > 0),
  reps_alvo       INTEGER NOT NULL CHECK (reps_alvo > 0),

  UNIQUE (ficha_id, exercicio_id),
  FOREIGN KEY (ficha_id) REFERENCES ficha(id) ON DELETE CASCADE,
  FOREIGN KEY (exercicio_id) REFERENCES exercicio(id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS sessao_treino (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  aluno_id        INTEGER NOT NULL,
  ficha_id        INTEGER,
  data_hora       TEXT NOT NULL,
  finalizada      INTEGER NOT NULL DEFAULT 0 CHECK (finalizada IN (0, 1)),

  FOREIGN KEY (aluno_id) REFERENCES aluno(usuario_id) ON DELETE CASCADE,
  FOREIGN KEY (ficha_id) REFERENCES ficha(id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS serie (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  sessao_id       INTEGER NOT NULL,
  exercicio_id    INTEGER NOT NULL,
  numero_serie    INTEGER NOT NULL CHECK (numero_serie > 0),
  repeticoes      INTEGER NOT NULL CHECK (repeticoes >= 1),
  carga           REAL NOT NULL DEFAULT 0 CHECK (carga >= 0),

  UNIQUE (sessao_id, exercicio_id, numero_serie),
  FOREIGN KEY (sessao_id) REFERENCES sessao_treino(id) ON DELETE CASCADE,
  FOREIGN KEY (exercicio_id) REFERENCES exercicio(id) ON DELETE RESTRICT
);

CREATE INDEX IF NOT EXISTS idx_aluno_instrutor ON aluno(instrutor_id);
CREATE INDEX IF NOT EXISTS idx_ficha_aluno ON ficha(aluno_id);
CREATE INDEX IF NOT EXISTS idx_sessao_aluno_data ON sessao_treino(aluno_id, data_hora);
CREATE INDEX IF NOT EXISTS idx_serie_exercicio ON serie(exercicio_id);