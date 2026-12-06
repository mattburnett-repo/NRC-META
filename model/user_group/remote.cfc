<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="setGroupActiveFlag" access="remote" returntype="void">
		<cfargument name="groupID" required="yes">	
		<cfargument name="flagVal" required="yes">	
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE user_group
			SET active_flg = '#arguments.flagVal#'
			WHERE user_group_id = #arguments.groupID#		
		</cfquery>
	</cffunction>
	
	<cffunction name="setGroupName" access="remote" returntype="void">
		<cfargument name="groupID" required="yes">	
		<cfargument name="theName" required="yes">	
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE user_group
			SET user_group_desc = '#arguments.theName#'
			WHERE user_group_id = #arguments.groupID#		
		</cfquery>
	</cffunction>
</cfcomponent>