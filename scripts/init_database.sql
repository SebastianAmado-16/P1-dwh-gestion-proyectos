/*
==========================================================================
Script para crear la base de datos y los esquemas
==========================================================================

Objetivo:
  Este script crea la base de datos llamada 'DWHGestionProyectos' despues de comprobar si existe en el sistema.
  Si la base de datos ya existe entonces se borra y se crea nuevamente. Ademas, el script crea tres esquemas (bronze, silver y
  gold) que serviran mas adelante para el proceso ETL.

Advertencia:

  La ejecucion de este script borra por completo la base de datos 'DWHGestionProyectos' en caso que ya exista y contenga datos.
  Toda la informacion de la base de datos se borrara de manera permanente. Se recomienda realizar una copia de seguridad
  previa a la ejecucion de este script.
*/

USE master;
GO

--Borrar y recrear la base de datos en caso que ya exista
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DWHGestionProyectos')
BEGIN
	ALTER DATABASE DWHGestionProyectos SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DWHGestionProyectos;
END;
GO

-- Crear base de datos 'DWHGestionProyectos'
CREATE DATABASE DWHGestionProyectos;
GO
USE DWHGestionProyectos;
GO

-- Crear esquemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
