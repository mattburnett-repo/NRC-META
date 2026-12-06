<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllPersonTypes" access="remote" returntype="query">
		<cfscript>
			theColumns = "person_type_code,person_type_name";
			obj = application.beanFactory.getBean("person_type_refService");
			
			return arrayToQuery(theColumns, obj.getperson_type_refs());
		</cfscript>	
	</cffunction>
	<cffunction name="getAssignedPersonTypes" access="remote" returntype="query">
		<cfargument name="thePersonID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Person_Type_Code, Person_Type_Name
				FROM Person_Type_Ref
				WHERE Person_Type_Code IN (#getAssignedTypeCodesByPersonID(arguments.thePersonID)#)
			</cfquery>
			
		<cfreturn q1 />
	</cffunction>
	<cffunction name="getAssignedTypeCodesByPersonID" access="remote" returntype="string">
		<cfargument name="thePersonID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Person_Type_Code
				FROM Person_Person_Type
				WHERE Person_ID = #Arguments.thePersonID#
			</cfquery>
			
			<cfif q1.recordcount eq 0>
				<cfreturn "'0'" />
			<cfelse>
				<cfreturn QuotedValueList(q1.Person_Type_Code) /> 
			</cfif>
	</cffunction>
	<cffunction name="assignTypeToPerson" access="remote" returntype="query">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("person_person_typeDAO");
			theDataObject =  createObject("component","META.model.person_person_type.person_person_type").init();
			
			theDataObject.setPerson_ID(Arguments.thePersonID);
			theDataObject.setPerson_Type_Code(Arguments.theVal);
			theDataObject.setEnter_DT(Now());
			theDataObject.setEnter_By(session.User.User_ID);
			theDataObject.setUpdate_DT(Now());
			theDataObject.setUpdate_By(session.User.User_ID);
			
			obj.create(theDataObject);
			
			return getAssignedPersonTypes(Arguments.thePersonID);
		</cfscript>
	</cffunction>
	<cffunction name="removeTypeFromPerson" access="remote" returntype="query">
		<cfargument name="thePersonID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("person_person_typeService");
			obj.deleteperson_person_type(Arguments.thePersonID,Arguments.theVal);
			
			return getAssignedPersonTypes(Arguments.thePersonID);
		</cfscript>
	</cffunction>
</cfcomponent>