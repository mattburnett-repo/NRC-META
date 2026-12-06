-- 	Run this in Query Analyzer.
-- 	Something like:
-- 	Log on to the database thing as 'sa' or something equivalent. use the 'master' database as the 
--		context to run the script in.
--	EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\CREATE_META_DATABASE.SQL'
--	GO
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- 	EXECUTE master.dbo.xp_cmdshell 'osql -E -SVAIO_LAPTOP -i C:\WORK\PROJECTS\WEBWORLD\NRC\META\DDL\CREATE_META_DATABASE.SQL'

USE MASTER
GO
DROP DATABASE META
GO
CREATE DATABASE META
GO
PRINT 'DATABASE: DATABASE META CREATED'
GO
USE META 
GO

CREATE RULE VR_Active_Indicator AS @col IN ('A', 'I')
GO
PRINT 'RULE: VR_Active_Indicator Created'
GO

-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
-- EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\META_NO_TRIGGERS.SQL'
EXECUTE master.dbo.xp_cmdshell 'osql -E -SVAIO_LAPTOP -i C:\WORK\PROJECTS\WEBWORLD\NRC\META\DDL\META_NO_TRIGGERS.SQL'
GO
PRINT 'SCRIPT: META_NO_TRIGGERS.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\refTables.SQL'
GO
PRINT 'SCRIPT: refTables.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\nonRefTables.SQL'
GO
PRINT 'SCRIPT: nonRefTables.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\entities.SQL'
GO
PRINT 'SCRIPT: entities.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\busArchSegRefAndEnts.SQL'
GO
PRINT 'SCRIPT: busArchSegRefAndEnts.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\permissionsAndUsers.SQL'
GO
PRINT 'SCRIPT: permissionsAndUsers.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\orgs.SQL'
GO
PRINT 'SCRIPT: orgs.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\person.SQL'
GO
PRINT 'SCRIPT: person.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\orgsAndPersonAssignments.SQL'
GO
PRINT 'SCRIPT: orgsAndPersonAssignments.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\valueDomainAndPermissibleValues.SQL'
GO
PRINT 'SCRIPT: valueDomainAndPermissibleValues.SQL complete'
GO
-- *********************************************************************************
-- 	Replace '-SDELL' with '-StheNameOfTheServer' and adjust the:\path\to\the\script
-- *********************************************************************************
EXECUTE master.dbo.xp_cmdshell 'osql -E -SDELL -i G:\projects\META\DDL\dataElements.SQL'
GO
PRINT 'SCRIPT: dataElements.SQL complete'
GO
PRINT '************************************************************************************'
PRINT '***          CREATE USER IN META DATABASE FOR THE COLDFUSION DATASOURCE          ***' 
PRINT '*** (cf_databaseAccess or whatever is appropriate) IF ONE DOES NOT ALREADY EXIST ***'
PRINT '************************************************************************************'
GO