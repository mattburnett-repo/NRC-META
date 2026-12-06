<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="setPassword" access="remote" returntype="void">
		<cfargument name="userID" required="yes">	
		<cfargument name="password" required="yes">	
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE meta_user
			SET user_password = '#arguments.password#'
			WHERE user_id = #arguments.userID#		
		</cfquery>
	</cffunction>
	
	<cffunction name="getUserSessionPrivileges" access="remote" returntype="void">
		<cfargument name="userID" required="yes">		
		<!--- ??? --->
	</cffunction>
	
	<cffunction name="setUserSessionPrivileges" access="remote" returntype="void">
		<cfargument name="userID" required="yes">	
		<!--- ??? --->		
	</cffunction>
</cfcomponent>