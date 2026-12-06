<cfcomponent name="dataElementAliasListener" displayname="dataElementAliasListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getDataElementAlias" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		<cfscript>
			var obj = application.beanFactory.getBean("aliasService");
			arguments.event.setArg("alias", obj.getalias(arguments.event.getArg("data_element_id"), arguments.event.getArg("alias_id")));
		</cfscript>
	</cffunction>
	<cffunction name="getDataElementAliases" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		<cfscript>
			var obj = application.beanFactory.getBean("aliasService");
			arguments.event.setArg("dataElementAliases", obj.getdata_element_aliass());
		</cfscript>
	</cffunction>
</cfcomponent>