
-- Creating the DataBase TelciChurnBi

IF DB_ID('TelcoChurnBI') IS NULL
BEGIN
    CREATE DATABASE TelcoChurnBI;
END;
GO

USE TelcoChurnBI;
GO