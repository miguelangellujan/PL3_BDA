--Cuestión 2:
BEGIN;

-- Insertar un grupo
INSERT INTO public."Grupo" ("Codigo_grupo", "Nombre", "Genero_musical", "Pais", "Sitio_web")
VALUES (1, 'Los Prueba', 'Rock', 'España', 'www.losprueba.com');

-- Insertar un músico que pertenece a ese grupo
INSERT INTO public."Musicos" ("codigo_musico", "DNI", "Nombre", "Direccion", "Codigo_Postal", "Ciudad", "Provincia", "telefono", "Instrumentos", "Codigo_grupo_Grupo")
VALUES (1, '12345678A', 'Juan García', 'Calle Mayor 1', 28001, 'Madrid', 'Madrid', 600123456, 'Guitarra', 1);

COMMIT;

--Cuestión 7:

CREATE USER musico1 WITH PASSWORD '1234';
CREATE USER musico2 WITH PASSWORD '1234';
CREATE USER musico3 WITH PASSWORD '1234';
--Damos permisos de conexión a los usuarios
GRANT CONNECT ON DATABASE musicos TO musico1;
GRANT CONNECT ON DATABASE musicos TO musico2;
GRANT CONNECT ON DATABASE musicos TO musico3;
--Permisos de acceso al esquema public
GRANT USAGE ON SCHEMA public TO musico1;
GRANT USAGE ON SCHEMA public TO musico2;
GRANT USAGE ON SCHEMA public TO musico3;

--Damos acceso de lectura/escritura de todas las tablas

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO musico1;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO musico2;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO musico3;

--Verificamos que los permisos son correctos:

SELECT grantee, table_schema, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE grantee IN ('musico1', 'musico2', 'musico3')
  AND table_schema = 'public'
ORDER BY grantee, table_name;

--Cuestión 8:

--En musico 1:
BEGIN;

-- Insertar el grupo "Piedras Negras"
INSERT INTO public."Grupo" ("Codigo_grupo", "Nombre", "Genero_musical", "Pais", "Sitio_web")
VALUES (1300, 'Piedras Negras', 'Rock', 'España', 'www.piedrasnegras.com');

-- Insertar un músico de ese grupo
INSERT INTO public."Musicos" ("codigo_musico", "DNI", "Nombre", "Direccion", "Codigo_Postal", "Ciudad", "Provincia", "telefono", "Instrumentos", "Codigo_grupo_Grupo")
VALUES (100, '123456789X', 'Juan Prueba', 'Calle Mayor 1', 39001, 'Santander', 'Cantabria', 600000000, 'Guitarra', 1300);

--En postgres:

SELECT pid, usename, state, query, wait_event, backend_start, query_start
FROM pg_catalog.pg_stat_activity
WHERE usename = 'musico1';
-- Ver los bloqueos generados por la transacción
SELECT pid, locktype, mode, granted, transactionid
FROM pg_catalog.pg_locks
WHERE pid = (SELECT pid FROM pg_catalog.pg_stat_activity WHERE usename = 'musico1');

--Cuestión 9:

--En musico2

SELECT * FROM public."Grupo" WHERE "Codigo_grupo" = 1300;
SELECT * FROM public."Musicos" WHERE "DNI" = '123456789X';

--En postgres:

SELECT pid, usename, state, query, wait_event, query_start
FROM pg_catalog.pg_stat_activity
WHERE usename IN ('musico1', 'musico2')
ORDER BY usename;

SELECT pid, locktype, mode, granted, transactionid
FROM pg_catalog.pg_locks
WHERE pid IN (
    SELECT pid FROM pg_catalog.pg_stat_activity
    WHERE usename IN ('musico1', 'musico2')
);

--Cuestion 11:

--Añades commit a musico1 y ejecutas sobre los dos musicos esta consulta:
SELECT * FROM public."Grupo" WHERE "Codigo_grupo" = 1300;
SELECT * FROM public."Musicos" WHERE "DNI" = '123456789X';