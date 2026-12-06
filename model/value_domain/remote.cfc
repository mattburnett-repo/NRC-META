<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="assignDataElement" access="remote" returntype="void">
		<cfargument name="dataElementID" required="true">
		<cfargument name="valueDomainID" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Value_Domain_ID = #arguments.valueDomainID#
			WHERE Data_Element_ID = #arguments.dataElementID#
		</cfquery>
	</cffunction>
	<cffunction name="getAssignedDataElements" access="remote" returntype="query">
		<cfargument name="valueDomainID" required="true">		
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Data_Element_ID, Data_Element_Name
				FROM Data_Element
				WHERE Value_Domain_ID = #arguments.valueDomainID#
			</cfquery>
		<cfreturn q1 />
	</cffunction>
	
	<cffunction name="setValueDomainName" access="remote" returntype="void">
		<cfargument name="theVal" required="true">
		<cfargument name="valueDomainID" required="true">
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Value_Domain
			SET Value_Domain_Name = '#arguments.theVal#'
			WHERE Value_Domain_ID = #arguments.valueDomainID#
		</cfquery>
	</cffunction>		
	<cffunction name="setValueDomainSourceCode" access="remote" returntype="void">
		<cfargument name="theVal" required="true">
		<cfargument name="valueDomainID" required="true">
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Value_Domain
			SET Source_Code = '#arguments.theVal#'
			WHERE Value_Domain_ID = #arguments.valueDomainID#
		</cfquery>
	</cffunction>
	<cffunction name="setValueDomainDescription" access="remote" returntype="void">
		<cfargument name="theVal" required="true">
		<cfargument name="valueDomainID" required="true">
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Value_Domain
			SET Value_Domain_Descr = '#arguments.theVal#'
			WHERE Value_Domain_ID = #arguments.valueDomainID#
		</cfquery>
	</cffunction>
	<cffunction name="setValueDomainDatatype" access="remote" returntype="void">
		<cfargument name="theVal" required="true">
		<cfargument name="valueDomainID" required="true">
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Value_Domain
			SET Value_Domain_Datatype = '#arguments.theVal#'
			WHERE Value_Domain_ID = #arguments.valueDomainID#
		</cfquery>
	</cffunction>
	<cffunction name="setValueDomainDataLength" access="remote" returntype="void">
		<cfargument name="theVal" required="true">
		<cfargument name="valueDomainID" required="true">
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Value_Domain
			SET Value_Domain_Data_Length = '#arguments.theVal#'
			WHERE Value_Domain_ID = #arguments.valueDomainID#
		</cfquery>
	</cffunction>
	<cffunction name="setValueDomainUnitOfMeasureName" access="remote" returntype="void">
		<cfargument name="theVal" required="true">
		<cfargument name="valueDomainID" required="true">
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Value_Domain
			SET Value_Domain_Unit_of_Measure_Name = '#arguments.theVal#'
			WHERE Value_Domain_ID = #arguments.valueDomainID#
		</cfquery>
	</cffunction>
	<cffunction name="setValueDomainFormat" access="remote" returntype="void">
		<cfargument name="theVal" required="true">
		<cfargument name="valueDomainID" required="true">
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Value_Domain
			SET Value_Domain_Format = '#arguments.theVal#'
			WHERE Value_Domain_ID = #arguments.valueDomainID#
		</cfquery>
	</cffunction>
</cfcomponent>