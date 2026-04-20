--Cuestión 2:
BEGIN;

-- Insertar un grupo
INSERT INTO public."Grupo" ("Codigo_grupo", "Nombre", "Genero_musical", "Pais", "Sitio_web")
VALUES (1, 'Los Prueba', 'Rock', 'España', 'www.losprueba.com');

-- Insertar un músico que pertenece a ese grupo
INSERT INTO public."Musicos" ("codigo_musico", "DNI", "Nombre", "Direccion", "Codigo_Postal", "Ciudad", "Provincia", "telefono", "Instrumentos", "Codigo_grupo_Grupo")
VALUES (1, '12345678A', 'Juan García', 'Calle Mayor 1', 28001, 'Madrid', 'Madrid', 600123456, 'Guitarra', 1);

COMMIT;