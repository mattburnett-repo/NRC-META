-- this creates some data elements and their associations with other tables via assoc tables.
-- *** DO THESE LAST ***
-- run this after the main 'create' and the 'preliminaryTablePopulation' scripts.

-- set identity_insert standards_package on. otherwise none of the inserts will work. this is because the id/pk field is auto incremented,
--	when it needs to be manually set.

-- TODO: the data element inserts need modd'ing after the erd gets sorted out
-- TODO: for now, assign value domain id of '1' (the null val dom) until this business get sorted out.

USE META 
GO

DECLARE @valueDomainID int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'Unassigned'
)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Address', 'The geographical information on a location of interest to the NRC', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('City', 'The name of a designated urban setting of interest to the NRC', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('State', 'One of the fifty subnational entities in the United States of interest to the NRC', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Zip Code', 'The system of postal codes used by the United States Postal Service', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Docket Name', 'The descriptive name of the Docket. In the case of NRC a Docket Name will be assigned for any license use of a plant or nuclear facility.', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Docket Number', 'The number assigned to a Docket.', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Facility', 'The name of a designated Licensee as represented on the OCFO Inventory of Systems', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('License Name', 'The descriptive name for a License', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('License Number', 'A number assigned for a License at the NRC', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Office Code', 'An alphanumeric code designated to each NRC office. For example: NSIR, NRR, OIS and CFO.', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Organization Code', 'A code representing the internal NRC or other related organizations', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Organization Name', 'The given name of an organization', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('First Name', 'The given first name of an individual', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Last Name', 'The given last name of an individual', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Middle Name', 'The given middle name of an individual', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

GO

DECLARE @valueDomainID int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'Reactor Containment Type'
)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('Reactor Type', 'A type of reactor', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

GO

DECLARE @valueDomainID int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'NRC Region'
)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NRC Region', 'Regions for NRC', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

GO

DECLARE @valueDomainID int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'License Status Type'
)

INSERT INTO DATA_ELEMENT(Data_Element_Name, Data_Element_Definition, Standards_Package_Flg, Derived_FLG, Target_FLG, Baseline_FLG, Originating_Source_Code, Current_Registration_Status_CODE, Value_Domain_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('License Status', 'Status of license', 'T', 'F', 'T', 'T', 'NRCSY', 'INC', @valueDomainID, getdate(), 1, getdate(), 1)

GO

-- now do the assoc tables:
-- ADDRESS
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Address'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Address'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Brendan'
	AND PERSON_LAST_NAME = 'Cain'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- CITY
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'City'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Address'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Brendan'
	AND PERSON_LAST_NAME = 'Cain'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- STATE
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'State'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Address'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Brendan'
	AND PERSON_LAST_NAME = 'Cain'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- ZIP CODE
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Zip Code'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Address'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Brendan'
	AND PERSON_LAST_NAME = 'Cain'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- DOCKET NAME
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Docket Name'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Docket'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Bill'
	AND PERSON_LAST_NAME = 'Usilton'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- DOCKET NUMBER
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Docket Number'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Docket'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Bill'
	AND PERSON_LAST_NAME = 'Usilton'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- FACILITY
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Facility'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Docket'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Michelle'
	AND PERSON_LAST_NAME = 'Curtis'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- LICENSE NAME
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'License Name'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'License'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Bill'
	AND PERSON_LAST_NAME = 'Usilton'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID,getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- LICENSE NUMBER
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'License Number'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'License'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Bill'
	AND PERSON_LAST_NAME = 'Usilton'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- OFFICE CODE
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Office Code'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Organization'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Anne'
	AND PERSON_LAST_NAME = 'Stracke'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- ORGANIZATION CODE
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Organization Code'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Organization'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Anne'
	AND PERSON_LAST_NAME = 'Stracke'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- ORGANIZATION NAME
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Organization Name'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Organization'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Anne'
	AND PERSON_LAST_NAME = 'Stracke'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- FIRST NAME
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'First Name'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Person'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Anne'
	AND PERSON_LAST_NAME = 'Stracke'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- LAST NAME
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Last Name'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Person'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Anne'
	AND PERSON_LAST_NAME = 'Stracke'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go

-- MIDDLE NAME
DECLARE @dataElementID 			int
DECLARE @entityID 				int
DECLARE @informationSystemID 	int
DECLARE @personID 				int

SELECT @dataElementID =
(
	SELECT DATA_ELEMENT_ID
	FROM DATA_ELEMENT
	WHERE DATA_ELEMENT_NAME = 'Middle Name'
)

SELECT @entityID =
(
	SELECT ENTITY_ID
	FROM ENTITY
	WHERE ENTITY_NAME = 'Person'
)

SELECT @informationSystemID =
(
	SELECT INFORMATION_SYSTEM_ID
	FROM ENTITY
	WHERE ENTITY_ID = @entityID
)

SELECT @personID =
(
	SELECT PERSON_ID
	FROM PERSON
	WHERE PERSON_FIRST_NAME = 'Anne'
	AND PERSON_LAST_NAME = 'Stracke'
)

INSERT INTO DATA_ELEMENT_ENTITY(DATA_ELEMENT_ID, ENTITY_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @entityID, getdate(), 1, getdate(), 1)

INSERT INTO INFORMATION_SYSTEM_DATA_ELEMENT(DATA_ELEMENT_ID, INFORMATION_SYSTEM_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @informationSystemID, getdate(), 1, getdate(), 1)

INSERT INTO PERSON_DATA_ELEMENT(DATA_ELEMENT_ID, PERSON_ID, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, @personID, getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_REGISTRATION_STATUS_HISTORY(DATA_ELEMENT_ID, REGISTRATION_STATUS_CODE, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (@dataElementID, 'INC', getdate(), 1, getdate(), 1)
go