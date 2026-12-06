USE META
GO

CREATE TABLE BUSINESS_ARCHITECTURE_SEGMENT_REF
(
	Business_Architecture_Segment_CODE  varchar(5)  NOT NULL ,
	Business_Architecture_Segment_Name  varchar(60)  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE BUSINESS_ARCHITECTURE_SEGMENT_REF
	ADD CONSTRAINT  XPKBUSINESS_ARCHITECTURE_SEGMENT_REF PRIMARY KEY   NONCLUSTERED (Business_Architecture_Segment_CODE  ASC)
go

CREATE TABLE DATA_ELEMENT
(
	Data_Element_ID  int  IDENTITY (1,1) ,
	Data_Element_Definition  varchar(400)  NULL ,
	Data_Element_Name  varchar(60)  NOT NULL ,
	Standards_Package_FLG  character(1)  NULL ,
	Derived_FLG  character(1)  NULL ,
	Target_FLG  character(1)  NULL ,
	Baseline_FLG  character(1)  NULL ,
	Originating_Source_CODE  varchar(5)  NOT NULL ,
	Authoritative_Data_Source_CODE  varchar(5)  NULL ,
	Standards_Package_ID  int  NULL ,
	Current_Registration_Status_CODE  varchar(5)  NOT NULL ,
	System_of_Record_Information_System_ID  int  NULL ,
	Value_Domain_ID  int  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE DATA_ELEMENT
	ADD CONSTRAINT  Data_Element_PK PRIMARY KEY   NONCLUSTERED (Data_Element_ID  ASC)
go

CREATE TABLE DATA_ELEMENT_ALIAS
(
	Data_Element_Alias_ID  int  IDENTITY (1,1) ,
	Data_Element_ID  int  NOT NULL ,
	Data_Element_Alias_Name  varchar(50)  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE DATA_ELEMENT_ALIAS
	ADD CONSTRAINT  XPKDATA_ELEMENT_ALIAS PRIMARY KEY   NONCLUSTERED (Data_Element_Alias_ID  ASC,Data_Element_ID  ASC)
go

CREATE TABLE DATA_ELEMENT_ENTITY
(
	Entity_ID  int  NOT NULL ,
	Data_Element_ID  int  NOT NULL ,
	Standards_Package_ID  int  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE DATA_ELEMENT_ENTITY
	ADD CONSTRAINT  Data_Element_Table_PK PRIMARY KEY   NONCLUSTERED (Entity_ID  ASC,Data_Element_ID  ASC)
go

CREATE TABLE DATA_ELEMENT_REGISTRATION_STATUS_HISTORY
(
	Data_Element_ID  int  NOT NULL ,
	Registration_Status_CODE  varchar(5)  NOT NULL ,
	Status_Comment_TEXT  varchar(100)  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE DATA_ELEMENT_REGISTRATION_STATUS_HISTORY
	ADD CONSTRAINT  Data_Element_Registartion_Status_PK PRIMARY KEY   NONCLUSTERED (Data_Element_ID  ASC,Registration_Status_CODE  ASC)
go

CREATE TABLE ENTITY
(
	Entity_ID  int  IDENTITY (1,1) ,
	Entity_Name  varchar(20)  NOT NULL ,
	Entity_Descr  varchar(200)  NOT NULL ,
	Information_System_ID  int  NULL ,
	Originating_Source_CODE  varchar(5)  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE ENTITY
	ADD CONSTRAINT  Entity_PK PRIMARY KEY   NONCLUSTERED (Entity_ID  ASC)
go

CREATE TABLE ENTITY_BUSINESS_ARCHITECTURE_SEGMENT
(
	Entity_ID  int  NOT NULL ,
	Business_Architecture_Segment_CODE  varchar(5)  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE ENTITY_BUSINESS_ARCHITECTURE_SEGMENT
	ADD CONSTRAINT  XPKENTITY_BUSINESS_ARCHITECTURE_SEGMENT PRIMARY KEY   NONCLUSTERED (Entity_ID  ASC,Business_Architecture_Segment_CODE  ASC)
go

CREATE TABLE INFORMATION_SYSTEM
(
	Information_System_ID  int  IDENTITY (1,1) ,
	System_Name  varchar(60)  NOT NULL ,
	System_Number  varchar(10)  NOT NULL ,
	System_Descr  varchar(200)  NOT NULL ,
	Source_CODE  varchar(5)  NOT NULL ,
	NRC_System_FLG  character(1)  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE INFORMATION_SYSTEM
	ADD CONSTRAINT  System_PK PRIMARY KEY   NONCLUSTERED (Information_System_ID  ASC)
go

CREATE TABLE INFORMATION_SYSTEM_DATA_ELEMENT
(
	Data_Element_ID  int  NOT NULL ,
	Information_System_ID  int  NOT NULL ,
	Interface_System_FLG  character(1)  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE INFORMATION_SYSTEM_DATA_ELEMENT
	ADD CONSTRAINT  System_Data_Element_PK PRIMARY KEY   NONCLUSTERED (Data_Element_ID  ASC,Information_System_ID  ASC)
go

CREATE TABLE ORGANIZATION
(
	Organization_ID  int  IDENTITY (1,1) ,
	Org_Name  varchar(60)  NOT NULL ,
	Org_Descr  varchar(200)  NOT NULL ,
	Org_Comments  varchar(1000)  NULL ,
	Registration_Authority_FLG  character(1)  NOT NULL ,
	Org_Level  varchar(10)  NULL ,
	Org_Type  varchar(20)  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE ORGANIZATION
	ADD CONSTRAINT  Organization_PK PRIMARY KEY   NONCLUSTERED (Organization_ID  ASC)
go

CREATE TABLE PERMISSIBLE_VALUE
(
	Permissible_Value_CODE  varchar(10)  NOT NULL ,
	Value_Domain_ID  int  NOT NULL ,
	Value_Meaning_Descr  varchar(50)  NOT NULL ,
	Permissible_Value_Begin_DT  datetime  NULL ,
	Permissible_Value_End_DT  datetime  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_BY  int  NOT NULL 
)
go

ALTER TABLE PERMISSIBLE_VALUE
	ADD CONSTRAINT  XPKPERMISSIBLE_VALUE PRIMARY KEY   NONCLUSTERED (Permissible_Value_CODE  ASC,Value_Domain_ID  ASC)
go

CREATE TABLE PERSON
(
	Person_ID  int  IDENTITY (1,1) ,
	Person_First_Name  varchar(30)  NOT NULL ,
	Person_Middle_Initial  character(1)  NULL ,
	Person_Last_Name  varchar(30)  NOT NULL ,
	Phone_Number  varchar(15)  NULL ,
	Person_Level  varchar(10)  NULL ,
	Current_Organization_ID  int  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE PERSON
	ADD CONSTRAINT  Person_PK PRIMARY KEY   NONCLUSTERED (Person_ID  ASC)
go

CREATE TABLE PERSON_DATA_ELEMENT
(
	Person_ID  int  NOT NULL ,
	Data_Element_ID  int  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE PERSON_DATA_ELEMENT
	ADD CONSTRAINT  Person_Data_Element_PK PRIMARY KEY   NONCLUSTERED (Person_ID  ASC,Data_Element_ID  ASC)
go

CREATE TABLE PERSON_ORGANIZATION_HISTORY
(
	Organization_ID  int  NOT NULL ,
	Person_ID  int  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE PERSON_ORGANIZATION_HISTORY
	ADD CONSTRAINT  Person_Organization_PK PRIMARY KEY   NONCLUSTERED (Organization_ID  ASC,Person_ID  ASC)
go

CREATE TABLE PERSON_PERSON_TYPE
(
	Person_ID  int  NOT NULL ,
	Person_Type_CODE  varchar(5)  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  integer  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  integer  NOT NULL 
)
go

ALTER TABLE PERSON_PERSON_TYPE
	ADD CONSTRAINT  XPKPERSON_PERSON_TYPE PRIMARY KEY   NONCLUSTERED (Person_ID  ASC,Person_Type_CODE  ASC)
go

CREATE TABLE PERSON_TYPE_REF
(
	Person_Type_CODE  varchar(5)  NOT NULL ,
	Person_Type_Name  varchar(60)  NOT NULL ,
	Active_FLG  character(1)  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE PERSON_TYPE_REF
	ADD CONSTRAINT  Person_Type_PK PRIMARY KEY   NONCLUSTERED (Person_Type_CODE  ASC)
go

CREATE TABLE REGISTRATION_STATUS_REF
(
	Registration_Status_CODE  varchar(5)  NOT NULL ,
	Registration_Status_Name  varchar(60)  NULL ,
	Active_FLG  varchar(1)  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE REGISTRATION_STATUS_REF
	ADD CONSTRAINT  XPKRegistration_Status_Reference PRIMARY KEY   NONCLUSTERED (Registration_Status_CODE  ASC)
go

CREATE TABLE SOURCE_REF
(
	Source_CODE  varchar(5)  NOT NULL ,
	Source_Name  varchar(60)  NULL ,
	Active_FLG  character(1)  NOT NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE SOURCE_REF
	ADD CONSTRAINT  XPKSource_Reference PRIMARY KEY   NONCLUSTERED (Source_CODE  ASC)
go

CREATE TABLE STANDARDS_PACKAGE
(
	Standards_Package_ID  int  IDENTITY (1,1) ,
	Standards_Package_Name  varchar(60)  NULL ,
	Standards_Package_Descr  varchar(200)  NULL ,
	Document_Version  varchar(50)  NOT NULL ,
	Comment_TEXT  varchar(500)  NULL ,
	Notes_TEXT  varchar(500)  NULL ,
	EARB_Review_FLG  character(1)  NULL ,
	Data_Steward_Review_FLG  character(1)  NULL ,
	Project_Manager_Review_FLG  character(1)  NULL ,
	Data_Architect_Review_FLG  character(1)  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE STANDARDS_PACKAGE
	ADD CONSTRAINT  Entity_1_PK PRIMARY KEY   NONCLUSTERED (Standards_Package_ID  ASC)
go

CREATE TABLE VALUE_DOMAIN
(
	Value_Domain_ID  int  IDENTITY (1,1) ,
	Value_Domain_Name  varchar(50)  NOT NULL ,
	Source_CODE  varchar(5)  NULL ,
	Value_Domain_Datatype  varchar(20)  NULL ,
	Value_Domain_Data_Length  varchar(5)  NULL ,
	Value_Domain_Unit_Of_Measure_Name  varchar(20)  NULL ,
	Value_Domain_Format  varchar(50)  NULL ,
	Value_Domain_Descr  varchar(200)  NULL ,
	Enter_DT  datetime  NOT NULL ,
	Enter_By  int  NOT NULL ,
	Update_DT  datetime  NOT NULL ,
	Update_By  int  NOT NULL 
)
go

ALTER TABLE VALUE_DOMAIN
	ADD CONSTRAINT  Value_Domain_PK PRIMARY KEY   NONCLUSTERED (Value_Domain_ID  ASC)
go

ALTER TABLE DATA_ELEMENT
	ADD CONSTRAINT  Data_Element_Standards_Package_FK FOREIGN KEY (Standards_Package_ID) REFERENCES STANDARDS_PACKAGE(Standards_Package_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT
	ADD CONSTRAINT  Originating_Data_Source_FK FOREIGN KEY (Originating_Source_CODE) REFERENCES SOURCE_REF(Source_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT
	ADD CONSTRAINT  Registration_Status_Ref_Data_Element_FK FOREIGN KEY (Current_Registration_Status_CODE) REFERENCES REGISTRATION_STATUS_REF(Registration_Status_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT
	ADD CONSTRAINT  Authoritative_Data_Source_FK FOREIGN KEY (Authoritative_Data_Source_CODE) REFERENCES SOURCE_REF(Source_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT
	ADD CONSTRAINT  Information_System_Data_Element_FK FOREIGN KEY (System_of_Record_Information_System_ID) REFERENCES INFORMATION_SYSTEM(Information_System_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT
	ADD CONSTRAINT  Value_Domain_Data_Element_FK FOREIGN KEY (Value_Domain_ID) REFERENCES VALUE_DOMAIN(Value_Domain_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT_ALIAS
	ADD CONSTRAINT  Data_El_Alias_Data_El_FK FOREIGN KEY (Data_Element_ID) REFERENCES DATA_ELEMENT(Data_Element_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT_ENTITY
	ADD CONSTRAINT  Data_Element_Entity_Entity_FK FOREIGN KEY (Entity_ID) REFERENCES ENTITY(Entity_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT_ENTITY
	ADD CONSTRAINT  Data_Element_Entity_Data_Element_FK FOREIGN KEY (Data_Element_ID) REFERENCES DATA_ELEMENT(Data_Element_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT_ENTITY
	ADD CONSTRAINT  Data_Element_Entity_Standard_Package_FK FOREIGN KEY (Standards_Package_ID) REFERENCES STANDARDS_PACKAGE(Standards_Package_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT_REGISTRATION_STATUS_HISTORY
	ADD CONSTRAINT  Data_El_Reg_Stat_Data_El_FK FOREIGN KEY (Data_Element_ID) REFERENCES DATA_ELEMENT(Data_Element_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE DATA_ELEMENT_REGISTRATION_STATUS_HISTORY
	ADD CONSTRAINT  Data_El_Reg_Status_Reg_Status_Ref_FK FOREIGN KEY (Registration_Status_CODE) REFERENCES REGISTRATION_STATUS_REF(Registration_Status_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE ENTITY
	ADD CONSTRAINT  Information_System_Entity_FK FOREIGN KEY (Information_System_ID) REFERENCES INFORMATION_SYSTEM(Information_System_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE ENTITY
	ADD CONSTRAINT  Originating_Source_Entity_FK FOREIGN KEY (Originating_Source_CODE) REFERENCES SOURCE_REF(Source_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE ENTITY_BUSINESS_ARCHITECTURE_SEGMENT
	ADD CONSTRAINT  Entity_Business_Arch_Segment_Entity_FK FOREIGN KEY (Entity_ID) REFERENCES ENTITY(Entity_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE ENTITY_BUSINESS_ARCHITECTURE_SEGMENT
	ADD CONSTRAINT  Bus_Arch_Seg_Entity_Bus_Arch_Seg_Ref_FK FOREIGN KEY (Business_Architecture_Segment_CODE) REFERENCES BUSINESS_ARCHITECTURE_SEGMENT_REF(Business_Architecture_Segment_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE INFORMATION_SYSTEM
	ADD CONSTRAINT  NRC_System_Source_Reference_FK FOREIGN KEY (Source_CODE) REFERENCES SOURCE_REF(Source_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE INFORMATION_SYSTEM_DATA_ELEMENT
	ADD CONSTRAINT  System_Data_El_Data_El_FK FOREIGN KEY (Data_Element_ID) REFERENCES DATA_ELEMENT(Data_Element_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE INFORMATION_SYSTEM_DATA_ELEMENT
	ADD CONSTRAINT  System_Data_Element_System_FK FOREIGN KEY (Information_System_ID) REFERENCES INFORMATION_SYSTEM(Information_System_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERMISSIBLE_VALUE
	ADD CONSTRAINT  Value_Domain_Permissible_Value_FK FOREIGN KEY (Value_Domain_ID) REFERENCES VALUE_DOMAIN(Value_Domain_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERSON
	ADD CONSTRAINT  Person_Organization_FK FOREIGN KEY (Current_Organization_ID) REFERENCES ORGANIZATION(Organization_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERSON_DATA_ELEMENT
	ADD CONSTRAINT  Person_Data_Element_Person_FK FOREIGN KEY (Person_ID) REFERENCES PERSON(Person_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERSON_DATA_ELEMENT
	ADD CONSTRAINT  Person_Data_El_Data_El_FK FOREIGN KEY (Data_Element_ID) REFERENCES DATA_ELEMENT(Data_Element_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERSON_ORGANIZATION_HISTORY
	ADD CONSTRAINT  Person_Organization_Organization_FK FOREIGN KEY (Organization_ID) REFERENCES ORGANIZATION(Organization_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERSON_ORGANIZATION_HISTORY
	ADD CONSTRAINT  Person_Organization_History_Person_FK FOREIGN KEY (Person_ID) REFERENCES PERSON(Person_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERSON_PERSON_TYPE
	ADD CONSTRAINT  Person_Person_Data_Element_FK FOREIGN KEY (Person_ID) REFERENCES PERSON(Person_ID)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE PERSON_PERSON_TYPE
	ADD CONSTRAINT  Person_Person_Type_Person_Type_Ref_FK FOREIGN KEY (Person_Type_CODE) REFERENCES PERSON_TYPE_REF(Person_Type_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

ALTER TABLE VALUE_DOMAIN
	ADD CONSTRAINT  Value_Domain_Source_Ref_FK FOREIGN KEY (Source_CODE) REFERENCES SOURCE_REF(Source_CODE)
		ON DELETE NO ACTION
		ON UPDATE NO ACTION
go

exec sp_bindrule VR_Active_Indicator, 'PERSON_TYPE_REF.Active_FLG'
go

exec sp_bindrule VR_Active_Indicator, 'REGISTRATION_STATUS_REF.Active_FLG'
go

exec sp_bindrule VR_Active_Indicator, 'SOURCE_REF.Active_FLG'
go