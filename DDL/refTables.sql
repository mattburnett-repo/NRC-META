-- run this after running the 'create' scripts. 
USE META
GO

-- table of data element data types; used in value domain/permissible value
CREATE TABLE DATA_ELEMENT_DATA_TYPE_REF
(	
	Data_Element_Data_Type_ID		int IDENTITY (1,1),
	Data_Element_Data_Type_Code		varchar(25) NOT NULL,
	Data_Element_Data_Type_Descr	varchar(25) NOT NULL,
	Enter_DT  						datetime  NOT NULL,
	Enter_By  						int  NOT NULL,
	Update_DT  						datetime  NOT NULL,
	Update_By  						int  NOT NULL 
)
go

ALTER TABLE DATA_ELEMENT_DATA_TYPE_REF
	ADD CONSTRAINT  DATA_ELEMENT_DATA_TYPE_PK PRIMARY KEY   NONCLUSTERED (Data_Element_Data_Type_ID  ASC)
go

-- BUSINESS_ARCHITECTURE_SEGEMENT_REF
INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('ACQ', 'Acquisition', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('ADMIN', 'Administrative Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('FIN', 'Financial Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('HR', 'Human Resources Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('IE', 'Investigation & Enforcement', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('IM', 'Incident Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('INSP', 'Inspection', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('LIC', 'Licensing Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('NM', 'Nuclear Material', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('NR', 'Nuclear Reactor', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('NSS', 'Nuclear Safety and Security', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('REG', 'Regulatory', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('CUS', 'Customer Service', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('IT', 'IT Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('KM', 'Knowledge Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('OVR', 'Oversight', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('RCM', 'Record and Content Management', getdate(), 1, getdate(), 1)

INSERT INTO BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE, Business_Architecture_Segment_Name, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('SEC', 'Security Management', getdate(), 1, getdate(), 1)

GO

-- DATA_ELEMENT_DATA_TYPE_REF	
INSERT INTO DATA_ELEMENT_DATA_TYPE_REF(Data_Element_Data_Type_Code, Data_Element_Data_Type_Descr, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('char', 'char', getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_DATA_TYPE_REF(Data_Element_Data_Type_Code, Data_Element_Data_Type_Descr, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('varchar', 'varchar', getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_DATA_TYPE_REF(Data_Element_Data_Type_Code, Data_Element_Data_Type_Descr, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('varchar2', 'varchar2', getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_DATA_TYPE_REF(Data_Element_Data_Type_Code, Data_Element_Data_Type_Descr, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('int', 'int', getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_DATA_TYPE_REF(Data_Element_Data_Type_Code, Data_Element_Data_Type_Descr, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('text', 'text', getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_DATA_TYPE_REF(Data_Element_Data_Type_Code, Data_Element_Data_Type_Descr, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('char', 'char', getdate(), 1, getdate(), 1)

INSERT INTO DATA_ELEMENT_DATA_TYPE_REF(Data_Element_Data_Type_Code, Data_Element_Data_Type_Descr, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES ('string', 'string', getdate(), 1, getdate(), 1)

GO

-- SOURCE_REF
-- INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
-- VALUES('', '--', 'A', getdate(), 1, getdate(), 1)
-- go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NRCSY', 'NRC Automated System', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NRCMA', 'NRC Manual System', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NRCAU', 'NRC Automated Stand Alone System', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('EXTSY', 'External System', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('RAT', 'Rational', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('SA', 'System Architect', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DRM', 'OMB Data Reference Model', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DOEMM', 'DOE Meta Model', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('OPMMM', 'OPM Meta Model', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NIEMM', 'NIEM Meta Model', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DOIMM', 'DOI Meta Model', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NIST', 'Natl Inst of Standards and Technology', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO SOURCE_REF(SOURCE_CODE, SOURCE_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('11179', 'ISO 11179', 'A', getdate(), 1, getdate(), 1)
go

-- PERSON_TYPE_REF	
INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NRCS', 'NRC Staff', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DS', 'Data Steward', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('HRDS', 'HR Data Steward', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('CFODS', 'CFO Data Steward', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NSIRD', 'NSIR Data Steward', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NRRDS', 'NRR Data Steward', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('ADMDS', 'Admin Data Steward', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('PM', 'NRC Project Managers', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('EATL', 'NRC EA Team Lead', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('EA', 'NRC Enterprise Architect', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DA', 'NRC Data Architect', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DEV', 'NRC Developer', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('AN', 'NRC Analyst', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('ITCO', 'NRC IT Coordinators', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DM', 'NRC Data Modelers', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('CONT', 'Contractor', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('PMO', 'BPIAD Program Management Office', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('OMB', 'Office of Management and Budget', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DOE', 'Department of Energy', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('OPM', 'Office of Personnel Management', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('NIEM', 'National Information Exchange Model', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('DOI', 'Department of Interior', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO PERSON_TYPE_REF(PERSON_TYPE_CODE, PERSON_TYPE_NAME,ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('CIO', 'NRC Chief Information Officer', 'A', getdate(), 1, getdate(), 1)
go 

-- REGISTRATION_STATUS_REF
INSERT INTO REGISTRATION_STATUS_REF(REGISTRATION_STATUS_CODE, REGISTRATION_STATUS_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('INC', 'Incomplete', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO REGISTRATION_STATUS_REF(REGISTRATION_STATUS_CODE, REGISTRATION_STATUS_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('REC', 'Recorded', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO REGISTRATION_STATUS_REF(REGISTRATION_STATUS_CODE, REGISTRATION_STATUS_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('CERT', 'Certified', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO REGISTRATION_STATUS_REF(REGISTRATION_STATUS_CODE, REGISTRATION_STATUS_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('STAND', 'Standardized', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO REGISTRATION_STATUS_REF(REGISTRATION_STATUS_CODE, REGISTRATION_STATUS_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('RET', 'Retired', 'A', getdate(), 1, getdate(), 1)
go 

INSERT INTO REGISTRATION_STATUS_REF(REGISTRATION_STATUS_CODE, REGISTRATION_STATUS_NAME, ACTIVE_FLG, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES('REJ', 'Rejected', 'A', getdate(), 1, getdate(), 1)
go 

-- STANDARDS PACKAGE
-- set identity_insert standards_package on. otherwise none of the inserts will work. this is because the id/pk field is auto incremented,
--	when it needs to be manually set.

SET IDENTITY_INSERT standards_package ON
go

-- INSERT INTO STANDARDS_PACKAGE(STANDARDS_PACKAGE_ID, Document_Version, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
-- VALUES (0, '?', getdate(), 1, getdate(), 1)
-- go

INSERT INTO STANDARDS_PACKAGE(STANDARDS_PACKAGE_ID, Document_Version, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (1001, '?', getdate(), 1, getdate(), 1)
go

INSERT INTO STANDARDS_PACKAGE(STANDARDS_PACKAGE_ID, Document_Version, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (1002, '?', getdate(), 1, getdate(), 1)
go

INSERT INTO STANDARDS_PACKAGE(STANDARDS_PACKAGE_ID, Document_Version, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (1003, '?', getdate(), 1, getdate(), 1)
go

INSERT INTO STANDARDS_PACKAGE(STANDARDS_PACKAGE_ID, Document_Version, ENTER_DT, ENTER_BY, UPDATE_DT, UPDATE_BY)
VALUES (1004, '?', getdate(), 1, getdate(), 1)
go