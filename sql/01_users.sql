-- Лабораторна робота № 5. Крок 2: облікові записи, ролі, права 
-- 1. Ролі (набори прав) -------------------------------------------------
CREATE ROLE IF NOT EXISTS 'app_rw', 'reporting_ro';
GRANT SELECT, INSERT, UPDATE, DELETE ON TechShop.* TO 'app_rw';
GRANT SELECT ON TechShop.* TO 'reporting_ro';
-- 2. Користувачі --------------------------------------------------------
CREATE USER IF NOT EXISTS 'app_user'@'%' IDENTIFIED BY 'App#Pass2026'
  FAILED_LOGIN_ATTEMPTS 3 PASSWORD_LOCK_TIME 1;
GRANT 'app_rw' TO 'app_user'@'%';
SET DEFAULT ROLE 'app_rw' TO 'app_user'@'%';
-- аналітик: лише читання, пароль потрібно змінювати кожні 90 днів
CREATE USER IF NOT EXISTS 'report_user'@'%' IDENTIFIED BY 'Report#Pass2026'
  PASSWORD EXPIRE INTERVAL 90 DAY;
GRANT 'reporting_ro' TO 'report_user'@'%';
SET DEFAULT ROLE 'reporting_ro' TO 'report_user'@'%';
-- службовий запис для резервного копіювання (мінімум для mysqldump)
CREATE USER IF NOT EXISTS 'backup_user'@'%' IDENTIFIED BY 'Backup#Pass2026';
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT ON TechShop.* TO 'backup_user'@'%';
GRANT SHOW_ROUTINE, RELOAD, PROCESS, REPLICATION CLIENT ON *.* TO 'backup_user'@'%';
-- службовий запис для реплікації
CREATE USER IF NOT EXISTS 'repl'@'%' IDENTIFIED BY 'Repl#Pass2026';
GRANT REPLICATION SLAVE ON *.* TO 'repl'@'%';
FLUSH PRIVILEGES;