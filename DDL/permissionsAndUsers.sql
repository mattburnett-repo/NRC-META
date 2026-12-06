USE META
GO

-- DROP TABLE PRIVILEGE
-- DROP TABLE USER_GROUP

CREATE TABLE META_USER
(
	User_ID	int IDENTITY,
	User_Login_Name varchar(50) NOT NULL,
	User_Password varchar(50) NOT NULL
)

ALTER TABLE META_USER
	ADD CONSTRAINT  META_USER_PK PRIMARY KEY   NONCLUSTERED (User_ID  ASC)
go

-- the actual privs
CREATE TABLE PRIVILEGE
(
	Privilege_ID  			int  IDENTITY (1,1),
	Privilege_Entity_Code	varchar(5) NULL,
	Privilege_Action		varchar(50) NULL,
	Privilege_Desc			varchar(200) NULL,
	Enter_DT  				datetime  NOT NULL,
	Enter_By  				int  NOT NULL,
	Update_DT  				datetime  NOT NULL,
	Update_By  				int  NOT NULL 
)
go

ALTER TABLE PRIVILEGE
	ADD CONSTRAINT  PRIVILEGE_PK PRIMARY KEY   NONCLUSTERED (Privilege_ID  ASC)
go

-- USER_GROUP
CREATE TABLE USER_GROUP
(
	USER_GROUP_ID		int IDENTITY (1,1),
	USER_GROUP_CODE		varchar(5) NULL,
	USER_GROUP_DESC		varchar(200) NULL,
	Active_FLG			character(1) NOT NULL,
	Enter_DT  			datetime  NOT NULL,
	Enter_By  			int  NOT NULL,
	Update_DT  			datetime  NOT NULL,
	Update_By  			int  NOT NULL
)

ALTER TABLE USER_GROUP
	ADD CONSTRAINT  USER_GROUP_PK PRIMARY KEY   NONCLUSTERED (USER_GROUP_ID  ASC)
go

-- USER_GROUP_PRIVILEGE
CREATE TABLE USER_GROUP_PRIVILEGE
(
	USER_GROUP_ID		int NOT NULL,
	PRIVILEGE_ID		int NOT NULL,
	Enter_DT  			datetime  NOT NULL,
	Enter_By  			int  NOT NULL,
	Update_DT  			datetime  NOT NULL,
	Update_By  			int  NOT NULL
)
go

-- USER_GROUP_META_USER
CREATE TABLE USER_GROUP_META_USER
(
	USER_GROUP_ID		int NOT NULL,
	META_USER_ID		int NOT NULL,
	Enter_DT  			datetime  NOT NULL,
	Enter_By  			int  NOT NULL,
	Update_DT  			datetime  NOT NULL,
	Update_By  			int  NOT NULL
)
go

ALTER TABLE USER_GROUP_META_USER
	ADD CONSTRAINT  USER_GROUP_META_USER_PK PRIMARY KEY   NONCLUSTERED (USER_GROUP_ID, META_USER_ID  ASC)
go

-- META_USER
INSERT INTO META_USER(USER_LOGIN_NAME, USER_PASSWORD)
VALUES ('admin', 'admin')
go

INSERT INTO META_USER(USER_LOGIN_NAME, USER_PASSWORD)
VALUES ('username', 'password')
go

INSERT INTO META_USER(USER_LOGIN_NAME, USER_PASSWORD)
VALUES ('test', 'test')
go

-- PRIVILEGES
INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'data',
	'view',
	'View data',	
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'de',
	'create',
	'Create data element',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'de',
	'edit',
	'Edit data element',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'de',
	'delete',
	'Delete data element',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'de',
	'approve',
	'Approve data element',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'rs',
	'create',
	'Create registration status',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'rs',
	'edit',
	'Edit registration status',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'rs',
	'delete',
	'Delete registration status',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'is',
	'create',
	'Create Information system',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'is',
	'edit',
	'Edit Information system',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'is',
	'delete',
	'Delete Information system',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'per',
	'create',
	'Create person',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'per',
	'edit',
	'Edit person',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'per',
	'delete',
	'Delete person',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'org',
	'create',
	'Create organization',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'org',
	'edit',
	'Edit organization',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'org',
	'delete',
	'Delete organization',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'ent',
	'create',
	'Create entity',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'ent',
	'edit',
	'Edit entity',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'ent',
	'delete',
	'Delete entity',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'lu',
	'create',
	'Create lookup value',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'lu',
	'edit',
	'Edit lookup value',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'lu',
	'delete',
	'Delete lookup value',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'user',
	'create',
	'Create User',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'user',
	'edit',
	'Edit User',
	getdate(),
	1,
	getdate(),
	1
)
go

INSERT INTO PRIVILEGE
(	
	Privilege_Entity_Code,
	Privilege_Action,
	Privilege_Desc,
	Enter_DT,
	Enter_By,
	Update_DT,
	Update_By 	
)
VALUES
(
	'user',
	'delete',
	'Delete User',
	getdate(),
	1,
	getdate(),
	1
)
go

-- USER_GROUPS
INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('ST', 'Staff', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('DS', 'Data Steward', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('DA', 'Data Architect', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('DM', 'Data Modeler', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('PM', 'Project Manager', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('DEV', 'Developer', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('ITC', 'IT Coordinator', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('CONT', 'Contractors', 'A', getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP (USER_GROUP_CODE, USER_GROUP_DESC, Active_FLG, Enter_DT,	Enter_By, Update_DT, Update_By )
VALUES ('ADM', 'System Administrator', 'A', getdate(), 1, getdate(), 1)
go

exec sp_bindrule VR_Active_Indicator, 'USER_GROUP.Active_FLG'
go

-- assign the 'admin' user to the 'admin' group
INSERT INTO USER_GROUP_META_USER (USER_GROUP_ID, META_USER_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 1, getdate(), 1, getdate(), 1)
go

-- give the admin group all privs
INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 1, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 2, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 3, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 4, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 5, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 6, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 7, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 8, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 9, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 10, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 11, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 12, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 13, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 14, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 15, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 16, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 17, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 18, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 19, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 20, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 21, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 22, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 23, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 24, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 25, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (9, 26, getdate(), 1, getdate(), 1)
go


-- give 'Staff' group the data element privs
INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (1, 2, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (1, 3, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_PRIVILEGE (USER_GROUP_ID, PRIVILEGE_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (1, 3, getdate(), 1, getdate(), 1)
go

-- assign the two default users (username and u) to the 'Staff' group
INSERT INTO USER_GROUP_META_USER (USER_GROUP_ID, META_USER_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (1, 2, getdate(), 1, getdate(), 1)
go

INSERT INTO USER_GROUP_META_USER (USER_GROUP_ID, META_USER_ID, Enter_DT, Enter_By, Update_DT, Update_By )
VALUES (1, 3, getdate(), 1, getdate(), 1)
go