USE META 
GO

-- ENTITY (need to get nrc_system ids...).
DECLARE @informationSystemID int
SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM INFORMATION_SYSTEM
	WHERE SYSTEM_NAME = 'HRMS'
)

INSERT INTO ENTITY(ENTITY_NAME, ENTITY_DESCR, INFORMATION_SYSTEM_ID, ORIGINATING_SOURCE_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Address', 'Includes geographical information on a location of interest to the NRC', @informationSystemID, 'NRCSY', getdate(), 1, getdate(), 1)
go

DECLARE @informationSystemID int
SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM INFORMATION_SYSTEM
	WHERE SYSTEM_NAME = 'RPS'
)

INSERT INTO ENTITY(ENTITY_NAME, ENTITY_DESCR, INFORMATION_SYSTEM_ID, ORIGINATING_SOURCE_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Docket', 'The official schedule of proceedings between the courts, the NRC, industry and other organizations. At NRC Docket is synonymous with facility', @informationSystemID, 'NRCSY', getdate(), 1, getdate(), 1)
go

DECLARE @informationSystemID int
SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM INFORMATION_SYSTEM
	WHERE SYSTEM_NAME = 'RPS'
)

INSERT INTO ENTITY(ENTITY_NAME, ENTITY_DESCR, INFORMATION_SYSTEM_ID, ORIGINATING_SOURCE_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('License', 'The permission to use nuclear materials and operate reactors', @informationSystemID, 'NRCSY', getdate(), 1, getdate(), 1)
go

DECLARE @informationSystemID int
SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM INFORMATION_SYSTEM
	WHERE SYSTEM_NAME = 'OPM Meta Model'
)

INSERT INTO ENTITY(ENTITY_NAME, ENTITY_DESCR, INFORMATION_SYSTEM_ID, ORIGINATING_SOURCE_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Organization', 'A public or private organizational entity that supports a given mission, function, business objective or other criteria', @informationSystemID, 'OPMMM', getdate(), 1, getdate(), 1)
go

DECLARE @informationSystemID int
SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM INFORMATION_SYSTEM
	WHERE SYSTEM_NAME = 'OPM Meta Model'
)

INSERT INTO ENTITY(ENTITY_NAME, ENTITY_DESCR, INFORMATION_SYSTEM_ID, ORIGINATING_SOURCE_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Person', 'A unique individual - for example, an Employee, a Beneficiary, a Dependent, an Application, or a Contractor', @informationSystemID, 'OPMMM', getdate(), 1, getdate(), 1)
go