<cfcomponent name="dataElementDataTypeRefListener" displayname="dataElementDataTypeRefListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getDataElementDataType" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		<cfscript>
			var obj = application.beanFactory.getBean("data_element_data_type_refService");
			arguments.event.setArg("deDT", obj.getdata_element_data_type_ref(arguments.event.getArg("alias_id")));
		</cfscript>
	</cffunction>
	<cffunction name="getDataElementDataTypes" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		<cfscript>
			var obj = application.beanFactory.getBean("data_element_data_type_refService");
			arguments.event.setArg("deDTs", obj.getdata_element_data_type_refs());
		</cfscript>
	</cffunction>
</cfcomponent>