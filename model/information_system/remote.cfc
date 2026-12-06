<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getInformationSystems" access="remote" returntype="query">		
		<cfscript>
			theColumns = "information_system_id,system_name";
			obj = application.beanFactory.getBean("information_systemService");
			
			return arrayToQuery(theColumns, obj.getinformation_systems());
		</cfscript>	
	</cffunction>
	
	<cffunction name="setInfoSysName" access="remote" returntype="void">
		<cfargument name="theIsID" required="true">
		<cfargument name="theVal" required="true">
	
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Information_System
			SET System_Name = '#arguments.theVal#'
			WHERE Information_System_ID = #arguments.theIsId#
		</cfquery>
	</cffunction> 
	<cffunction name="setInfoSysDesc" access="remote" returntype="void">
		<cfargument name="theIsID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Information_System
			SET System_Descr = '#arguments.theVal#'
			WHERE Information_System_ID = #arguments.theIsId#
		</cfquery>
	</cffunction> 
	<cffunction name="setInfoSysSource" access="remote" returntype="void">
		<cfargument name="theIsID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Information_System
			SET Source_Code = '#arguments.theVal#'
			WHERE Information_System_ID = #arguments.theIsId#
		</cfquery>
	</cffunction> 
	<cffunction name="setInfoSysSystemNumber" access="remote" returntype="void">
		<cfargument name="theIsID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Information_System
			SET System_Number = '#arguments.theVal#'
			WHERE Information_System_ID = #arguments.theIsId#
		</cfquery>
	</cffunction> 
	<cffunction name="setNRCsystemFlag" access="remote" returntype="void">
		<cfargument name="theIsID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Information_System
			SET NRC_System_FLG = '#arguments.theVal#'
			WHERE Information_System_ID = #arguments.theIsId#
		</cfquery>
	</cffunction> 
</cfcomponent>