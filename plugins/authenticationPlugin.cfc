<cfcomponent name="authenticationPlugin" extends="MachII.framework.Plugin">
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- initialization --->
	</cffunction>
	<cffunction name="preProcess" access="public" output="true" returntype="void">
		<cfargument name="eventContext" type="MachII.framework.EventContext" required="yes" />
			<!--- eventually build a security service doodad that includes/expands this? --->	
			<cfscript>
				var evt = arguments.eventContext.getNextEvent();
				
				// if the current event is not one of the "authorization events" AND there's no user session... 
				if (NOT ListFind(application.l_authEvents, evt.getName()) AND NOT StructKeyExists(session, "User")) {
					arguments.eventContext.clearEventQueue();
					announceEvent("login", evt.getArgs());
				}
			</cfscript> 					
	</cffunction>	 
</cfcomponent>