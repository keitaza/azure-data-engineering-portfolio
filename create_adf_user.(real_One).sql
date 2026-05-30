SELECT 
    r.name AS role_name, 
    m.name AS member_name
FROM sys.database_role_members rm
JOIN sys.database_principals r ON rm.role_principal_id = r.principal_id
JOIN sys.database_principals m ON rm.member_principal_id = m.principal_id
WHERE m.name = 'zakariathenalystADF';

-- Ensure db_datareader/db_datawriter membership idempotently
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_role_members rm
    JOIN sys.database_principals r ON rm.role_principal_id = r.principal_id
    JOIN sys.database_principals m ON rm.member_principal_id = m.principal_id
    WHERE r.name = 'db_datareader' AND m.name = 'zakariathenalystADF'
)
BEGIN
    ALTER ROLE db_datareader ADD MEMBER [zakariathenalystADF];
END

IF NOT EXISTS (
    SELECT 1
    FROM sys.database_role_members rm
    JOIN sys.database_principals r ON rm.role_principal_id = r.principal_id
    JOIN sys.database_principals m ON rm.member_principal_id = m.principal_id
    WHERE r.name = 'db_datawriter' AND m.name = 'zakariathenalystADF'
)
BEGIN
    ALTER ROLE db_datawriter ADD MEMBER [zakariathenalystADF];
END

-- Create db_executor role if it does not exist
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = 'db_executor' AND type = 'R')
BEGIN
    CREATE ROLE db_executor;
END

-- Add user to db_executor if not already a member
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_role_members rm
    JOIN sys.database_principals r ON rm.role_principal_id = r.principal_id
    JOIN sys.database_principals m ON rm.member_principal_id = m.principal_id
    WHERE r.name = 'db_executor' AND m.name = 'zakariathenalystADF'
)
BEGIN
    ALTER ROLE db_executor ADD MEMBER [zakariathenalystADF];
END

-- Grant execute permission to the role (idempotent)
GRANT EXECUTE TO db_executor;

SELECT name FROM sys.database_principals
WHERE type = 'R';