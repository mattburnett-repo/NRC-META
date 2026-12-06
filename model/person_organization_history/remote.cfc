<cfcomponent name="remote" extends="META.model.baseRemote">		
	<cffunction name="getPersonOrganizationHistory" access="remote" returntype="query">
		<cfargument name="thePersonID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT a.Organization_ID, CONVERT(char(10), a.Enter_DT, 101) AS Enter_DT, b.Org_Name
				FROM Person_Organization_History a, Organization b
				WHERE b.Organization_ID = a.Organization_ID
				AND a.Person_ID = #arguments.thePersonID#
				ORDER BY a.Enter_DT DESC
			</cfquery>			
		<cfreturn q1>
	</cffunction>
</cfcomponent>