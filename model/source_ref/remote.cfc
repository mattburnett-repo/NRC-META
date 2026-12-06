<cfcomponent name="remote" extends="META.model.baseRemote">		
	<cffunction name="setSourceRefName" access="remote" returntype="void">
		<cfargument name="theCode" type="string" required="true">
		<cfargument name="theVal" type="string" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Source_Ref
			SET Source_Name = '#arguments.theVal#'
			WHERE Source_Code = '#arguments.theCode#'
		</cfquery>		
	</cffunction>	
	<cffunction name="setSourceRefActiveFlag" access="remote" returntype="void">
		<cfargument name="theCode" type="string" required="true">
		<cfargument name="theVal" type="string" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Source_Ref
			SET Active_FLG = '#arguments.theVal#'
			WHERE Source_Code = '#arguments.theCode#'
		</cfquery>		
	</cffunction>
</cfcomponent>