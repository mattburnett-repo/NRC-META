<cfcomponent name="dataElementEntityListener" displayname="dataElementEntityListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getDataElementEntity" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">		
			<cfset var deID = arguments.event.getArg("deID") />	
			<cfset var ID = arguments.event.getArg("ID") />		
			<cfset var ID_1 = arguments.event.getArg("ID_1") />
			<cfset var obj = application.beanFactory.getBean("data_Element_EntityService") />
			<cfset var dEe = obj.getdata_element_entity(Data_Element_ID=deID,ID=ID,ID_1=ID_1) /> 
		
			<cfdump var="#dEe#" />		
		<cfabort>		
	</cffunction>
	<cffunction name="getDataElementEntities" access="public" output="false" returntype="void">		
		<cfset var obj = application.beanFactory.getBean("data_Element_EntityService") />
		<cfset var dataElementEntities = obj.getdata_element_entitys() /> 
		
		<cfdump var="#dataElementEntities#" />
		
		<cfabort>		
	</cffunction>
</cfcomponent>