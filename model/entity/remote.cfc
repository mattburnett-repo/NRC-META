<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllEntities" access="remote" returntype="query">		
		<cfscript>
			theColumns = "entity_id,entity_name";
			obj = application.beanFactory.getBean("entityService");
			
			return arrayToQuery(theColumns, obj.getentitys());
		</cfscript>
	</cffunction>	
	<cffunction name="setEntityName" access="remote" returntype="void">
		<cfargument name="theName" required="true">
		<cfargument name="entID" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Entity
			SET Entity_Name = '#arguments.theName#'
			WHERE Entity_ID = #arguments.entID#
		</cfquery>
	</cffunction>	
	<cffunction name="setEntityDesc" access="remote" returntype="void">
		<cfargument name="theDesc" required="true">
		<cfargument name="entID" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Entity
			SET Entity_Descr = '#arguments.theDesc#'
			WHERE Entity_ID = #arguments.entID#
		</cfquery>	
	</cffunction>	
	<cffunction name="setEntityOrigSource" access="remote" returntype="void">
		<cfargument name="theSourceCode" required="true">
		<cfargument name="entID" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Entity
			SET Originating_Source_Code = '#arguments.theSourceCode#'
			WHERE Entity_ID = #arguments.entID#
		</cfquery>
	</cffunction>	
	<cffunction name="setEntityInfoSys" access="remote" returntype="void">
		<cfargument name="theInfoSysID" required="true">
		<cfargument name="entID" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Entity
			SET Information_System_ID = '#arguments.theInfoSysID#'
			WHERE Entity_ID = #arguments.entID#
		</cfquery>	
	</cffunction>
</cfcomponent>