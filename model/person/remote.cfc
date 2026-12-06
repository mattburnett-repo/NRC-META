<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllDataStewards" access="remote" returntype="query">
		<cfquery name="getCode" datasource="#application.dsn#">
			SELECT Person_Type_CODE AS theCode
			FROM PERSON_TYPE_REF
			WHERE Person_Type_Name LIKE '%steward%'
		</cfquery>
		<cfquery name="dataStewardIDs" datasource="#application.dsn#">
			SELECT Person_ID AS theIDs
			FROM PERSON_PERSON_TYPE
			WHERE Person_Type_CODE IN (#QuotedValueList(getCode.theCode)#)
		</cfquery>
		<cfquery name="allDataStewards" datasource="#application.dsn#">
			SELECT Person_ID Data_Steward_ID, Person_First_Name + '' + Person_Middle_Initial + '' + Person_Last_Name AS Data_Steward_Name
			FROM PERSON
			WHERE Person_ID IN (#ValueList(dataStewardIDs.theIDs)#)
		</cfquery>
		
		<cfreturn allDataStewards />
	</cffunction>
	
	<cffunction name="assignDSToDataElement" access="remote" returntype="query">
		<cfargument name="theDsID" required="true" />
		<cfargument name="theDeID" required="true" />
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("person_data_elementService");
				theDataObject =  createObject("component","META.model.person_data_element.person_data_element").init();
				
				theDataObject.setPerson_ID(Arguments.theDsID);
				theDataObject.setData_Element_ID(Arguments.theDeID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.saveperson_data_element(theDataObject);
			} catch(database e) {
				// odds are that they tried to make a duplicate assignment. do nothing and return the assigned privs
			}
			
			return getAssignedDataStewards(Arguments.theDeID);
		</cfscript>
	</cffunction>
	
	<cffunction name="removeDSFromDataElement" access="remote" returntype="query">
		<cfargument name="theDsID" required="true" />
		<cfargument name="theDeID" required="true" />
		
		<cfscript>
			obj = application.beanFactory.getBean("person_data_elementService");
			obj.deleteperson_data_element(Arguments.theDsID,Arguments.theDeID);
			
			return getAssignedDataStewards(Arguments.theDeID);
		</cfscript>
	</cffunction>
	
	<cffunction name="getAssignedDataStewards" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
			<cfquery name="allDataStewards" datasource="#application.dsn#">
				SELECT Person_ID Data_Steward_ID, Person_First_Name + '' + Person_Middle_Initial + '' + Person_Last_Name AS Data_Steward_Name
				FROM PERSON
				WHERE Person_ID IN (#getDataStewardIDByDataElementID(arguments.theDeID)#)
			</cfquery>
		<cfreturn allDataStewards />
	</cffunction>
	
	<cffunction name="getDataStewardIDByDataElementID" access="private" returntype="string">
		<cfargument name="theDeID" required="true">
			<cfquery name="getCode" datasource="#application.dsn#">
				SELECT Person_Type_CODE AS theCode
				FROM PERSON_TYPE_REF
				WHERE Person_Type_Name LIKE '%steward%'
			</cfquery>
			<cfquery name="allDataStewardIDs" datasource="#application.dsn#">
				SELECT Person_ID AS theIDs
				FROM PERSON_PERSON_TYPE
				WHERE Person_Type_CODE IN (#QuotedValueList(getCode.theCode)#)
			</cfquery>
			<cfquery name="theDataStewardIDs" datasource="#application.dsn#">
				SELECT Person_ID
				FROM Person_Data_Element
				WHERE Person_ID IN (#ValueList(allDataStewardIDs.theIDs)#)
				AND Data_Element_ID = #arguments.theDeID#
			</cfquery>
			
			<cfif theDataStewardIDs.recordcount eq 0>
				<cfreturn 0 />
			<cfelse>
				<cfreturn ValueList(theDataStewardIDs.Person_ID) />
			</cfif>		
	</cffunction>
	
	<cffunction name="setPersonFirstName" access="remote" returntype="void">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
			<cfquery name="getCode" datasource="#application.dsn#">
				UPDATE Person
				SET Person_First_Name = '#arguments.theVal#'
				WHERE Person_ID = #arguments.thePersonID#
			</cfquery>
	</cffunction>
	<cffunction name="setPersonMiddleInitial" access="remote" returntype="void">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
			<cfquery name="getCode" datasource="#application.dsn#">
				UPDATE Person
				SET Person_Middle_Initial = '#arguments.theVal#'
				WHERE Person_ID = #arguments.thePersonID#
			</cfquery>
	</cffunction>
	<cffunction name="setPersonLastName" access="remote" returntype="void">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
			<cfquery name="getCode" datasource="#application.dsn#">
				UPDATE Person
				SET Person_Last_Name = '#arguments.theVal#'
				WHERE Person_ID = #arguments.thePersonID#
			</cfquery>
	</cffunction>
	<cffunction name="setPersonCurrentOrganization" access="remote" returntype="query">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				UPDATE Person
				SET Current_Organization_ID = #arguments.theVal#
				WHERE Person_ID = #arguments.thePersonID#
			</cfquery>
			<cfquery name="q2" datasource="#application.dsn#">
				INSERT INTO Person_Organization_History(Person_ID, Organization_ID, Enter_DT, Enter_By, Update_DT, Update_By)
				VALUES (#Arguments.thePersonID#, #Arguments.theVal#, #Now()#, #session.User.User_ID#, #Now()#, #session.User.User_ID#)
			</cfquery>
			
			<cfset obj = createObject("component", "META.model.person_organization_history.remote").init() />
		<cfreturn obj.getPersonOrganizationHistory(Arguments.thePersonID) />
	</cffunction>
	<cffunction name="setPersonPhoneNumber" access="remote" returntype="void">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
			<cfquery name="getCode" datasource="#application.dsn#">
				UPDATE Person
				SET Phone_Number = '#arguments.theVal#'
				WHERE Person_ID = #arguments.thePersonID#
			</cfquery>
	</cffunction>
	<cffunction name="setPersonLevel" access="remote" returntype="void">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
			<cfquery name="getCode" datasource="#application.dsn#">
				UPDATE Person
				SET Person_Level = '#arguments.theVal#'
				WHERE Person_ID = #arguments.thePersonID#
			</cfquery>
	</cffunction>
</cfcomponent>