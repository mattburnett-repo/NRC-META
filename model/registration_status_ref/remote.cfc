<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="setRegistrationStatusRefName" access="remote" returntype="void">
		<cfargument name="theCode" type="string" required="true">
		<cfargument name="theVal" type="string" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Registration_Status_Ref
			SET Registration_Status_Name = '#arguments.theVal#'
			WHERE Registration_Status_Code = '#arguments.theCode#'
		</cfquery>		
	</cffunction>	
	<cffunction name="setRegistrationStatusRefActiveFlag" access="remote" returntype="void">
		<cfargument name="theCode" type="string" required="true">
		<cfargument name="theVal" type="string" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Registration_Status_Ref
			SET Active_FLG = '#arguments.theVal#'
			WHERE Registration_Status_Code = '#arguments.theCode#'
		</cfquery>		
	</cffunction>
</cfcomponent>