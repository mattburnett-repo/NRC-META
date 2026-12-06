<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllPermissibleValues" access="remote" returntype="query">
		<cfscript>
			theColumns = "permissible_value_code";
			obj = application.beanFactory.getBean("permissible_valueService");
			
			return arrayToQuery(theColumns, obj.getpermissible_values());
		</cfscript>	
	</cffunction>

	<cffunction name="removePermissibleValue" access="remote" returntype="query">
		<cfargument name="theVal" required="true">
		<cfargument name="theID" required="true">		
		
		<cfscript>
			obj = application.beanFactory.getBean("permissible_valueService");
			obj.deletepermissible_value(Arguments.theVal,Arguments.theID);
			
			return getAssignedPermissibleValues(Arguments.theID);
		</cfscript>
	</cffunction>
	<cffunction name="getAssignedPermissibleValues" access="remote" returntype="query">
		<cfargument name="theID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Permissible_Value_Code, Value_Meaning_Descr
				FROM Permissible_Value
				WHERE Value_Domain_ID = #arguments.theID#
			</cfquery>
		<cfreturn q1 />				
	</cffunction>
	
	<cffunction name="setValueMeaningDescription" access="remote" returntype="query">
		<cfargument name="theCode" required="true">
		<cfargument name="theValueDomainID" required="true">		
		<cfargument name="theVal" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				UPDATE Permissible_Value
				SET Value_Meaning_Descr = '#arguments.theVal#',
						Update_BY = #session.User.user_id#,
						Update_DT = #Now()#
				WHERE Permissible_Value_CODE = '#arguments.theCode#'
				AND Value_Domain_ID = #arguments.theValueDomainID#
			</cfquery>	
		<cfreturn getAssignedValueDomains(#arguments.theCode#) />
	</cffunction>
	
	<cffunction name="setPermissibleValueBeginDT" access="remote" returntype="void">
		<cfargument name="theCode" required="true">
		<cfargument name="theValueDomainID" required="true">		
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Permissible_Value
			SET Permissible_Value_Begin_DT = '#arguments.theVal#',
					Update_BY = #session.User.user_id#,
					Update_DT = #Now()#
			WHERE Permissible_Value_CODE = '#arguments.theCode#'
			AND Value_Domain_ID = #arguments.theValueDomainID#
		</cfquery>
	</cffunction>	
	<cffunction name="setPermissibleValueEndDT" access="remote" returntype="void">
		<cfargument name="theCode" required="true">
		<cfargument name="theValueDomainID" required="true">		
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Permissible_Value
			SET Permissible_Value_End_DT = '#arguments.theVal#',
					Update_BY = #session.User.user_id#,
					Update_DT = #Now()#
			WHERE Permissible_Value_CODE = '#arguments.theCode#'
			AND Value_Domain_ID = #arguments.theValueDomainID#
		</cfquery>	
	</cffunction>
</cfcomponent>