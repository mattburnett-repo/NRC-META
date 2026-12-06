<cfcomponent name="privilegeListener" displayname="meta_userListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getPrivilege" access="public" output="false" returntype="void">	
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("privilegeService");	
			arguments.event.setArg("priv", obj.getperson_type_Ref(arguments.event.getArg("privilege_id")));		
		</cfscript>
	</cffunction>
	<cffunction name="getPrivileges" access="public" output="false" returntype="void">	
		<cfset var obj = application.beanFactory.getBean("privilegeService") />
		
		<cfset arguments.event.setArg("priv", obj.getprivileges()) />	
	</cffunction>
</cfcomponent>