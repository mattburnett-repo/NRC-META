<cfcomponent name="baseRemote" hint="this is the base class for the remote components in the model.">
	<cfsetting showDebugOutput="no" enableCfOutputOnly="yes" /> <!--- keeps junk out of response --->
	<cfinclude template="/META/config/globalVars.cfm" />				<!--- remote methods can't see app-scope vars --->
	
	<cffunction name="init" returntype="any">
		<cfreturn This />
	</cffunction>
	
	<!--- this is to convert service-generated array recordsets to query objects that the 
					remote methods can return to ajax methods --->
	<!--- ********************************************************************************* --->
	<!--- Arguments.theColumnList CAN'T have spaces inbetween the comma-delimited values!!! --->
	<!--- ********************************************************************************* --->
	<cffunction name="arrayToQuery" returntype="query">		
		<cfargument name="theColumnList" required="true" />
		<cfargument name="theArray" required="true" />
		
			<cfset theQuery = QueryNew(Arguments.theColumnList) />
			
			<cfloop index="i" from="1" to="#ArrayLen(Arguments.theArray)#">
				<cfset QueryAddRow(theQuery) />
				<cfloop index="theKey" list="#Arguments.theColumnList#">
					<cfset theMethodName = "theArray[i].get" & theKey & "()" />
					<cfset QuerySetCell(theQuery, theKey, #Evaluate(theMethodName)#) />
				</cfloop>
			</cfloop>
			
		<cfreturn theQuery />
	</cffunction>
</cfcomponent>