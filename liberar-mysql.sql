-- ============================================================
-- Vipe Transportes - Liberar MySQL para conexoes externas
-- Execute este script como root no MySQL do servidor Windows
-- ============================================================

-- 1. Criar/atualizar usuario para aceitar conexoes de qualquer IP
CREATE USER IF NOT EXISTS 'douglas'@'%' IDENTIFIED BY '6352441@Ab';
ALTER USER 'douglas'@'%' IDENTIFIED BY '6352441@Ab';

-- 2. Dar permissoes completas no banco vipe_transportes
GRANT ALL PRIVILEGES ON vipe_transportes.* TO 'douglas'@'%';

-- 3. Aplicar permissoes
FLUSH PRIVILEGES;

-- 4. Verificar
SELECT user, host FROM mysql.user WHERE user = 'douglas';

-- ============================================================
-- IMPORTANTE: Tambem edite o arquivo my.ini do MySQL
-- Localize a linha: bind-address = 127.0.0.1
-- Altere para:      bind-address = 0.0.0.0
-- Depois reinicie o servico MySQL no Gerenciador de Servicos
-- ============================================================
