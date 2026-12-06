<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getDataElementRegistrationStatusHistory" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Registration_Status_Code AS theCode, CONVERT(char(10), Enter_DT, 101) AS Enter_DT
				FROM Data_Element_Registration_Status_History
				WHERE Data_Element_ID = #arguments.theDeID#
				ORDER BY Enter_DT DESC
			</cfquery>
		<cfreturn q1/>
	</cffunction>
</cfcomponent>