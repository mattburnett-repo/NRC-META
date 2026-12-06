<cfcomponent name="privilegesFilter" extends="MachII.filters.PermissionsFilter">
	<cffunction name="configure" returntype="void" access="public" output="false">
		<!--- perform any initialization --->
	</cffunction>
	
	<cffunction name="getUserPermissions" access="public" returntype="any"
		hint="Checks if user permissions is defined.">
		<!--- Overwrite to specifiy where to find the user's permissions. --->
		<!--- Defaults to session.permissions. --->
		<!--- but since we don't use that var, let's use: --->		
		<cfif IsDefined('session.User.privileges')>			
			<cfreturn session.User.privileges />
		<cfelse>
			<cfreturn '' />
		</cfif>
	</cffunction>
</cfcomponent>