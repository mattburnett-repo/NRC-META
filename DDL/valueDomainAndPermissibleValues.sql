USE META
GO

-- VALUE_DOMAIN
INSERT INTO VALUE_DOMAIN(Value_Domain_Name, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('Unassigned', getdate(), 1, getdate(), 1)

INSERT INTO VALUE_DOMAIN(Value_Domain_Name, Source_CODE, Value_Domain_Datatype, Value_Domain_Data_Length, Value_Domain_Unit_of_Measure_Name, Value_Domain_Format, Value_Domain_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('State', 'OPMMM', 'char', 2, '', 'XX', '50 States of the United States', getdate(), 1, getdate(), 1)

INSERT INTO VALUE_DOMAIN(Value_Domain_Name, Source_CODE, Value_Domain_Datatype, Value_Domain_Data_Length, Value_Domain_Unit_of_Measure_Name, Value_Domain_Format, Value_Domain_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('Gender', 'OPMMM', 'char', 2, '', 'XX', 'The gender of a person', getdate(), 1, getdate(), 1)

INSERT INTO VALUE_DOMAIN(Value_Domain_Name, Source_CODE, Value_Domain_Datatype, Value_Domain_Data_Length, Value_Domain_Unit_of_Measure_Name, Value_Domain_Format, Value_Domain_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('Reactor Containment Type', 'OPMMM', 'string', 5, '', 'XX', 'Type of container', getdate(), 1, getdate(), 1)

INSERT INTO VALUE_DOMAIN(Value_Domain_Name, Source_CODE, Value_Domain_Datatype, Value_Domain_Data_Length, Value_Domain_Unit_of_Measure_Name, Value_Domain_Format, Value_Domain_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NRC Region', 'OPMMM', 'string', 3, '', 'XX', 'NRC Region', getdate(), 1, getdate(), 1)

INSERT INTO VALUE_DOMAIN(Value_Domain_Name, Source_CODE, Value_Domain_Datatype, Value_Domain_Data_Length, Value_Domain_Unit_of_Measure_Name, Value_Domain_Format, Value_Domain_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('License Status Type', 'OPMMM', 'string', 1, '', 'XX', 'Status of license', getdate(), 1, getdate(), 1)

GO

-- PERMISSIBLE_VALUE
-- STATE (FROM: http://zip4.usps.com/zip4/zcl_0_landing_state.htm)

DECLARE @valueDomainID	int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'State'
)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AL', @valueDomainID, 'Alabama', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AK', @valueDomainID, 'Alaska', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AS', @valueDomainID, 'American Samoa', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AZ', @valueDomainID, 'Arizona', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AR', @valueDomainID, 'Arkansas', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('CA', @valueDomainID, 'California', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('CO', @valueDomainID, 'Colorado', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('CT', @valueDomainID, 'Connecticut', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('DE', @valueDomainID, 'Delaware', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('DC', @valueDomainID, 'District of Columbia', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('FM', @valueDomainID, 'Federated States of Micronesia', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('FL', @valueDomainID, 'Florida', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('GA', @valueDomainID, 'Georgia', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('GU', @valueDomainID, 'Guam', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('HI', @valueDomainID, 'Hawaii', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('ID', @valueDomainID, 'Idaho', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('IL', @valueDomainID, 'Illinois', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('IN', @valueDomainID, 'Indiana', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('IA', @valueDomainID, 'Iowa', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('KS', @valueDomainID, 'Kansas', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('KY', @valueDomainID, 'Kentucky', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('LA', @valueDomainID, 'Louisiana', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('ME', @valueDomainID, 'Maine', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MH', @valueDomainID, 'Marshall Islands', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MD', @valueDomainID, 'Maryland', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MA', @valueDomainID, 'Massachusetts', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MI', @valueDomainID, 'Michigan', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MN', @valueDomainID, 'Minnesota', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MS', @valueDomainID, 'Mississippi', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MO', @valueDomainID, 'Missouri', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MT', @valueDomainID, 'Montana', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NE', @valueDomainID, 'Nebraska', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NV', @valueDomainID, 'Nevada', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NH', @valueDomainID, 'New Hampshire 	', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NJ', @valueDomainID, 'New Jersey ', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NM', @valueDomainID, 'New Mexico', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NY', @valueDomainID, 'New York ', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('NC', @valueDomainID, 'North Carolina', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('ND', @valueDomainID, 'North Dakota ', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('MP', @valueDomainID, 'Northern Mariana Islands', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('OH', @valueDomainID, 'Ohio', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('OK', @valueDomainID, 'Oklahoma', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('OR', @valueDomainID, 'Oregon', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('PW', @valueDomainID, 'Palau', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('PA', @valueDomainID, 'Pennsylvania', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('PR', @valueDomainID, 'Puerto Rico', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('RI', @valueDomainID, 'Rhode Island', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('SC', @valueDomainID, 'South Carolina', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('SD', @valueDomainID, 'South Dakota', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('TN', @valueDomainID, 'Tennessee', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('TX', @valueDomainID, 'Texas', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('UT', @valueDomainID, 'Utah', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('VT', @valueDomainID, 'Vermont', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('VI', @valueDomainID, 'Virgin Islands', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('VA', @valueDomainID, 'Virginia', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('WA', @valueDomainID, 'Washington', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('WV', @valueDomainID, 'West Virginia', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('WI', @valueDomainID, 'Wisconsin', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('WY', @valueDomainID, 'Wyoming', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AE', @valueDomainID, 'Armed Forces Africa', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AA', @valueDomainID, 'Armed Forces Americas', getdate(), 1, getdate(), 1)

/* these violate PK constraints but are included for completeness
INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AE', @valueDomainID, 'Armed Forces Canada', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AE', @valueDomainID, 'Armed Forces Europe', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AE', @valueDomainID, 'Armed Forces Middle East', getdate(), 1, getdate(), 1)
*/

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('AP', @valueDomainID, 'Armed Forces Pacific', getdate(), 1, getdate(), 1)

GO

-- GENDER
DECLARE @valueDomainID	int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'Gender'
)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('M', @valueDomainID, 'Male', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('F', @valueDomainID, 'Female', getdate(), 1, getdate(), 1)

GO

-- REACTOR CONTAINMENT TYPE
DECLARE @valueDomainID	int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'Reactor Containment Type'
)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('PWR', @valueDomainID, 'Pressurized-Water Reactor', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('BWR', @valueDomainID, 'Boiling Water Reactor', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('SCF', @valueDomainID, 'Sodium Cooled, Fast', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('SCGM', @valueDomainID, 'Sodium Cooled, Graphite Moderated', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('HTG', @valueDomainID, 'High Temperature, Gas-Cooled', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('LMFB', @valueDomainID, 'Liquid Metal Fast Breeder', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('PTHW', @valueDomainID, 'Pressure Tube Heavy Water', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('OCM', @valueDomainID, 'Organic Cooler & Moderated', getdate(), 1, getdate(), 1)

GO

-- NRC REGION
DECLARE @valueDomainID	int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'NRC Region'
)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('I', @valueDomainID, 'King of Prussia, PA', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('II', @valueDomainID, 'Atlanta, GA', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('III', @valueDomainID, 'Lisle, IL', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('IV', @valueDomainID, 'Arlington, TX', getdate(), 1, getdate(), 1)

GO

-- LICENSE STATUS
DECLARE @valueDomainID	int
SELECT @valueDomainID =
(
	SELECT Value_Domain_ID
	FROM VALUE_DOMAIN
	WHERE Value_Domain_Name = 'License Status Type'
)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('0', @valueDomainID, 'Active', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('1', @valueDomainID, 'Expired Not Closed Out', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('2', @valueDomainID, 'In Renewal Process', getdate(), 1, getdate(), 1)

INSERT INTO PERMISSIBLE_VALUE(Permissible_Value_CODE, Value_Domain_ID, Value_Meaning_Descr, Enter_DT, Enter_By, Update_DT, Update_By)
VALUES ('3', @valueDomainID, 'In Application Process', getdate(), 1, getdate(), 1)

GO