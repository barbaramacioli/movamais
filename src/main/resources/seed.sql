-- Mova+ | src/main/resources/seed.sql
-- Dados iniciais para desenvolvimento e demonstração.
-- Rode só em banco vazio, depois do schema.sql. Ordem: pais antes dos filhos.
-- Senhas de teste (SHA-256 em hexadecimal):
--   admin123 / instrutor123 / aluno123
-- Se o UsuarioBO usar outro algoritmo de hash, gere os hashes de novo.

INSERT INTO usuario (id, perfil, nome, email, senha_hash) VALUES
  (1, 'ADMINISTRADOR', 'Admin Mova+',   'admin@movamais.org',  '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9'),
  (2, 'INSTRUTOR',     'Carlos Lima',   'carlos@movamais.org', '104b1ed9f3bbfd89ec2da7473085a639d73924ea3294fa71037d0b9ef98a5c58'),
  (3, 'INSTRUTOR',     'Ana Ferreira',  'ana@movamais.org',    '104b1ed9f3bbfd89ec2da7473085a639d73924ea3294fa71037d0b9ef98a5c58'),
  (4, 'ALUNO',         'Maria Souza',   'maria@email.com',     'fd5675ae2e933b4070e682938203dcbb978966909cf03f3d9c4f271ad1b3107b'),
  (5, 'ALUNO',         'João Silva',    'joao@email.com',      'fd5675ae2e933b4070e682938203dcbb978966909cf03f3d9c4f271ad1b3107b'),
  (6, 'ALUNO',         'Joana Santos',  'joana@email.com',     'fd5675ae2e933b4070e682938203dcbb978966909cf03f3d9c4f271ad1b3107b');

INSERT INTO administrador (usuario_id, nivel_acesso) VALUES
  (1, 1);

INSERT INTO instrutor (usuario_id, registro_profissional, projeto) VALUES
  (2, 'CREF 000123-G/AL', 'Praça Ativa'),
  (3, 'CREF 000456-G/AL', 'Academia Popular da Praia');

INSERT INTO aluno (usuario_id, peso_corporal, objetivo, restricoes, local_treino, instrutor_id) VALUES
  (4, 68.5, 'Condicionamento físico', 'Hipertensão controlada', 'PRACA',            2),
  (5, 82.0, 'Emagrecimento',          NULL,                     'CASA',             2),
  (6, 59.0, 'Ganho de força',         'Dor no joelho esquerdo', 'ACADEMIA_POPULAR', 3);

INSERT INTO exercicio (id, nome, grupo_muscular, tipo, equipamento) VALUES
  (1, 'Flexão de braço',     'PEITO',   'PESO_CORPORAL', NULL),
  (2, 'Agachamento livre',   'PERNAS',  'PESO_CORPORAL', NULL),
  (3, 'Abdominal',           'ABDOMEN', 'PESO_CORPORAL', NULL),
  (4, 'Afundo',              'PERNAS',  'PESO_CORPORAL', NULL),
  (5, 'Supino reto',         'PEITO',   'CARGA',         'Barra e anilhas'),
  (6, 'Remada curvada',      'COSTAS',  'CARGA',         'Halteres'),
  (7, 'Desenvolvimento',     'OMBROS',  'CARGA',         'Halteres'),
  (8, 'Rosca direta',        'BRACOS',  'CARGA',         'Halteres');

INSERT INTO ficha (id, aluno_id, nome) VALUES
  (1, 4, 'Treino A - Corpo todo'),
  (2, 5, 'Treino A - Em casa'),
  (3, 6, 'Treino A - Força');

INSERT INTO item_ficha (id, ficha_id, exercicio_id, series_alvo, reps_alvo) VALUES
  (1, 1, 2, 3, 15),
  (2, 1, 1, 3, 10),
  (3, 1, 3, 3, 20),
  (4, 2, 2, 3, 15),
  (5, 2, 4, 3, 12),
  (6, 2, 1, 3, 8),
  (7, 3, 5, 3, 10),
  (8, 3, 6, 3, 10),
  (9, 3, 7, 3, 12);

INSERT INTO sessao_treino (id, aluno_id, ficha_id, data_hora, finalizada) VALUES
  (1, 4, 1, '2026-11-02T18:30:00', 1),
  (2, 4, 1, '2026-11-09T18:30:00', 1),
  (3, 5, 2, '2026-11-05T07:00:00', 1),
  (4, 6, 3, '2026-11-04T19:00:00', 1),
  (5, 6, 3, '2026-11-11T19:00:00', 0);

INSERT INTO serie (id, sessao_id, exercicio_id, numero_serie, repeticoes, carga) VALUES
  -- sessão 1 (Maria): agachamento e flexão
  (1,  1, 2, 1, 15, 0),
  (2,  1, 2, 2, 15, 0),
  (3,  1, 2, 3, 12, 0),
  (4,  1, 1, 1, 10, 0),
  (5,  1, 1, 2,  8, 0),
  -- sessão 2 (Maria): evoluiu
  (6,  2, 2, 1, 15, 0),
  (7,  2, 2, 2, 15, 0),
  (8,  2, 2, 3, 15, 0),
  (9,  2, 1, 1, 10, 0),
  (10, 2, 1, 2, 10, 0),
  -- sessão 3 (João)
  (11, 3, 2, 1, 15, 0),
  (12, 3, 4, 1, 12, 0),
  (13, 3, 4, 2, 10, 0),
  -- sessão 4 (Joana): exercícios com carga
  (14, 4, 5, 1, 10, 20.0),
  (15, 4, 5, 2, 10, 20.0),
  (16, 4, 5, 3,  8, 22.5),
  (17, 4, 6, 1, 10, 12.0),
  (18, 4, 6, 2, 10, 12.0),
  -- sessão 5 (Joana): ainda não finalizada
  (19, 5, 5, 1, 10, 22.5),
  (20, 5, 5, 2,  9, 22.5);