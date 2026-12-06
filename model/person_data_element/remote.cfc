<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllPersons" access="remote" returntype="query">
		<cfquery name="q1" datasource="#application.dsn#">
			SELECT Person_ID, Person_First_Name + ' ' + Person_Last_Name AS Person_Name
			FROM Person
			WHERE Person_ID NOT IN (#getDataStewardIDs()#)
			ORDER BY Person_Last_Name, Person_First_Name
		</cfquery>
		<cfreturn q1 />
	</cffunction>
	<cffunction name="getAllDataElements" access="remote" returntype="query">		
		<cfscript>
			theColumns = "data_element_id,data_element_name";
			obj = application.beanFactory.getBean("data_elementService");
			
			return arrayToQuery(theColumns, obj.getdata_elements());
		</cfscript>	
	</cffunction>
	
	<cffunction name="getDataElementAssignedPersons" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Person_ID, Person_First_Name + ' ' + Person_Last_Name AS Person_Name
				FROM Person
				WHERE Person_ID IN (#getPersonIDsByDataElementID(arguments.theDeID)#)
				ORDER BY Person_Last_Name, Person_First_Name
			</cfquery>
		<cfreturn q1 />
	</cffunction>
	<cffunction name="getPersonAssignedDataElements" access="remote" returntype="query">
		<cfargument name="thePerID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Data_Element_ID, Data_Element_Name
				FROM Data_Element
				WHERE Data_Element_ID IN (#getDataElementIDsByPersonID(arguments.thePerID)#)
				ORDER BY Data_Element_Name
			</cfquery>
		<cfreturn q1 />
	</cffunction>
	
	<cffunction name="assignDataElementToPerson" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
		<cfargument name="thePerID" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("person_data_elementDAO");
			theDataObject =  createObject("component","META.model.person_data_element.person_data_element").init();
			
			theDataObject.setData_Element_ID(Arguments.theDeID);
			theDataObject.setPerson_ID(Arguments.thePerID);
			theDataObject.setEnter_DT(Now());
			theDataObject.setEnter_By(session.User.User_ID);
			theDataObject.setUpdate_DT(Now());
			theDataObject.setUpdate_By(session.User.User_ID);
			
			obj.create(theDataObject);
			
			return getPersonAssignedDataElements(Arguments.thePerID);
		</cfscript>
	</cffunction>
	<cffunction name="assignPersonToDataElement" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
		<cfargument name="thePerID" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("person_data_elementDAO");
			theDataObject =  createObject("component","META.model.person_data_element.person_data_element").init();
			
			theDataObject.setData_Element_ID(Arguments.theDeID);
			theDataObject.setPerson_ID(Arguments.thePerID);
			theDataObject.setEnter_DT(Now());
			theDataObject.setEnter_By(session.User.User_ID);
			theDataObject.setUpdate_DT(Now());
			theDataObject.setUpdate_By(session.User.User_ID);
			
			obj.create(theDataObject);
			
			return getDataElementAssignedPersons(Arguments.theDeID);
		</cfscript>
	</cffunction>
	
	<cffunction name="removeDataElementFromPerson" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
		<cfargument name="thePerID" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("person_data_elementService");
			obj.deleteperson_data_element(Arguments.thePerID, Arguments.theDeID);
			
			return getPersonAssignedDataElements(Arguments.thePerID);
		</cfscript>
	</cffunction>
	<cffunction name="removePersonFromDataElement" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
		<cfargument name="thePerID" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("person_data_elementService");
			obj.deleteperson_data_element(Arguments.thePerID, Arguments.theDeID);
			
			return getDataElementAssignedPersons(Arguments.theDeID);
		</cfscript>
	</cffunction>
	
	<cffunction name="getDataStewardIDs" access="private" returntype="string">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Person_ID 
				FROM person_person_type
				WHERE person_type_code IN (
					SELECT person_type_code
					FROM person_type_ref
					WHERE person_type_name LIKE '%steward%'
				)
			</cfquery>
		
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />
			<cfelse>
				<cfreturn ValueList(q1.Person_ID) />
			</cfif>
	</cffunction>
	<cffunction name="getPersonIDsByDataElementID" access="private" returntype="string">
		<cfargument name="theDeID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Person_ID
				FROM Person_Data_Element
				WHERE Data_Element_ID = #Arguments.theDeID#
				AND Person_ID NOT IN (#getDataStewardIDs()#)
			</cfquery>
		
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />
			<cfelse>
				<cfreturn ValueList(q1.Person_ID) />
			</cfif>
	</cffunction>
	<cffunction name="getDataElementIDsByPersonID" access="private" returntype="string">
		<cfargument name="thePerID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Data_Element_ID
				FROM Person_Data_Element
				WHERE Person_ID = #Arguments.thePerID#
			</cfquery>
		
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />
			<cfelse>
				<cfreturn ValueList(q1.Data_Element_ID) />
			</cfif>
	</cffunction>
</cfcomponent>