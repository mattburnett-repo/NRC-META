<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllPersons" access="remote" returntype="query">
		<cfquery name="q1" datasource="#application.dsn#">
			SELECT Person_ID, Person_First_Name + ' ' + Person_Last_Name AS Person_Name
			FROM Person
			ORDER BY Person_Last_Name, Person_First_Name
		</cfquery>
		<cfreturn q1 />		
	</cffunction>
	<cffunction name="getOrganizationAssignedPersons" access="remote" returntype="query">
		<cfargument name="theOrgID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Person_ID, Person_First_Name + ' ' + Person_Last_Name AS Person_Name
				FROM Person
				WHERE Person_ID IN (
					SELECT Person_ID
					FROM Person_Organization_History
					WHERE Organization_ID = #Arguments.theOrgID#
				)
				ORDER BY Person_Last_Name, Person_First_Name
			</cfquery>
		<cfreturn q1 />		
	</cffunction>
	
	<cffunction name="assignPersonToOrganization" access="remote" returntype="query">
		<cfargument name="thePerID" required="true" />
		<cfargument name="theOrgID" required="true" />
		
		<cfscript>
			obj = application.beanFactory.getBean("person_organization_historyDAO");
			theDataObject =  createObject("component","META.model.person_organization_history.person_organization_history").init();
			
			theDataObject.setPerson_ID(Arguments.thePerID);
			theDataObject.setOrganization_ID(Arguments.theOrgID);
			theDataObject.setEnter_DT(Now());
			theDataObject.setEnter_By(session.User.User_ID);
			theDataObject.setUpdate_DT(Now());
			theDataObject.setUpdate_By(session.User.User_ID);
			
			obj.create(theDataObject);
			
			return getOrganizationAssignedPersons(Arguments.theOrgID);
		</cfscript>
	</cffunction>
	<cffunction name="removePersonFromOrganization" access="remote" returntype="query">
		<cfargument name="thePerID" required="true" />
		<cfargument name="theOrgID" required="true" />
		
		<cfscript>
			obj = application.beanFactory.getBean("person_organization_historyService");
			obj.deleteperson_organization_history(Arguments.thePerID,Arguments.theOrgID);
			
			return getOrganizationAssignedPersons(Arguments.theOrgID);
		</cfscript>
	</cffunction>
	
	<!--- ajax setter stuff --->
	<cffunction name="setOrganizationName" access="remote" returntype="void">
		<cfargument name="theOrgID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Organization
			SET Org_Name = '#arguments.theVal#'
			WHERE Organization_ID = #arguments.theOrgID#
		</cfquery>
	</cffunction>
	<cffunction name="setOrganizationType" access="remote" returntype="void">
		<cfargument name="theOrgID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Organization
			SET Org_Type = '#arguments.theVal#'
			WHERE Organization_ID = #arguments.theOrgID#
		</cfquery>		
	</cffunction>
	<cffunction name="setOrganizationDescription" access="remote" returntype="void">
		<cfargument name="theOrgID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Organization
			SET Org_Descr = '#arguments.theVal#'
			WHERE Organization_ID = #arguments.theOrgID#
		</cfquery>
	</cffunction>
	<cffunction name="setOrganizationLevel" access="remote" returntype="void">
		<cfargument name="theOrgID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Organization
			SET Org_Level = '#arguments.theVal#'
			WHERE Organization_ID = #arguments.theOrgID#
		</cfquery>
	</cffunction>
	<cffunction name="setOrganizationComments" access="remote" returntype="void">
		<cfargument name="theOrgID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Organization
			SET Org_Comments = '#arguments.theVal#'
			WHERE Organization_ID = #arguments.theOrgID#
		</cfquery>
	</cffunction>
	<cffunction name="setOrganizationRegistrationAuthorityFlag" access="remote" returntype="void">
		<cfargument name="theOrgID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Organization
			SET Registration_Authority_FLG = '#arguments.theVal#'
			WHERE Organization_ID = #arguments.theOrgID#
		</cfquery>
	</cffunction>
</cfcomponent>