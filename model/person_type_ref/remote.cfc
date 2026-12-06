<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="setPersonTypeRefName" access="remote" returntype="void">
		<cfargument name="theCode" type="string" required="true">
		<cfargument name="theVal" type="string" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Person_Type_Ref
			SET Person_Type_Name = '#arguments.theVal#'
			WHERE Person_Type_Code = '#arguments.theCode#'
		</cfquery>		
	</cffunction>	
	<cffunction name="setPersonTypeRefActiveFlag" access="remote" returntype="void">
		<cfargument name="theCode" type="string" required="true">
		<cfargument name="theVal" type="string" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Person_Type_Ref
			SET Active_FLG = '#arguments.theVal#'
			WHERE Person_Type_Code = '#arguments.theCode#'
		</cfquery>		
	</cffunction>
</cfcomponent>