<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllDataElements" access="remote" returntype="query">	
		<cfscript>
			theColumns = "data_element_id,data_element_name";
			obj = application.beanFactory.getBean("data_elementService");
			
			return arrayToQuery(theColumns, obj.getdata_elements());
		</cfscript>	
	</cffunction>		
	<cffunction name="getDataElementAliases" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">	
			
		<cfscript>
			theColumns = "data_element_id,data_element_alias_id,data_element_alias_name";
			obj = application.beanFactory.getBean("data_element_aliasService");
			
			return arrayToQuery(theColumns, obj.getdata_element_aliass(data_element_id=Arguments.theDeID));
		</cfscript>		
	</cffunction>
	
	<cffunction name="setDataElementName" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">					
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Data_Element_Name = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>			
	</cffunction>
	<cffunction name="setDataElementDefinition" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Data_Element_Definition = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>

	<cffunction name="setDataElementOriginatingSource" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Originating_Source_CODE = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	<cffunction name="setDataElementAuthoritativeSource" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Authoritative_Data_Source_CODE = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	<cffunction name="setDataElementValueDomainID" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">	
			
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Value_Domain_ID = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	
	<cffunction name="getAssignedAliases" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">	
		
		<cfscript>
			theColumns = "data_element_alias_id,data_element_alias_name";
			obj = application.beanFactory.getBean("data_element_aliasService");
			
			return arrayToQuery(theColumns, obj.getdata_element_aliass(data_element_id=Arguments.theDeID));
		</cfscript>	
	</cffunction>
	<cffunction name="setDataElementAlias" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">		
			
		<cfscript>
			obj = application.beanFactory.getBean("data_element_aliasDAO");
			theDataObject =  createObject("component","META.model.data_element_alias.data_element_alias").init();
			
			theDataObject.setData_Element_ID(Arguments.theDeID);
			theDataObject.setData_Element_Alias_Name(Arguments.theVal);
			theDataObject.setEnter_DT(Now());
			theDataObject.setEnter_By(session.User.User_ID);
			theDataObject.setUpdate_DT(Now());
			theDataObject.setUpdate_By(session.User.User_ID);
			
			obj.create(theDataObject);
			
			return getAssignedAliases(arguments.theDeID);
		</cfscript>
	</cffunction>
	<cffunction name="removeDataElementAlias" access="remote" returntype="query">
		<cfargument name="theID" required="true">
		<cfargument name="theDeID" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("data_element_aliasService");
			obj.deletedata_element_alias(Arguments.theID,Arguments.theDeID);
			
			return getAssignedAliases(arguments.theDeID);
		</cfscript>
	</cffunction>
	
	<cffunction name="setDataElementSystemOfRecord" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET System_Of_Record_Information_System_ID = #arguments.theVal#
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	<cffunction name="setDataElementCurrentRegistrationStatusCode" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">	
			<cfscript>
				obj = application.beanFactory.getBean("data_element_registration_status_historyDAO");
				theDataObject =  createObject("component","META.model.data_element_registration_status_history.data_element_registration_status_history").init();
				
				theDataObject.setData_Element_ID(Arguments.theDeID);
				theDataObject.setRegistration_Status_Code(Arguments.theVal);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.create(theDataObject);
			</cfscript>
			
			<cfquery name="q1" datasource="#application.dsn#">
				UPDATE Data_Element
				SET Current_Registration_Status_Code = '#arguments.theVal#'
				WHERE Data_Element_ID = #arguments.theDeID#
			</cfquery>
			
			<cfscript>
				obj = createObject("component", "META.model.data_element_registration_status_history.remote").init();
				return obj.getDataElementRegistrationStatusHistory(arguments.theDeID);
			</cfscript>
	</cffunction>
	<cffunction name="setDataElementStandardsPackageID" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Standards_Package_ID = #arguments.theVal#
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	<cffunction name="setDataElementStandardsPackageFlag" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Standards_Package_FLG= '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	<cffunction name="setDataElementIsDerivedFlag" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Derived_FLG = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	<cffunction name="setDataElementIsTargetFlag" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Target_FLG = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
	<cffunction name="setDataElementIsBaselineFlag" access="remote" returntype="void">
		<cfargument name="theDeID" required="true">
		<cfargument name="theVal" required="true">
		
		<cfquery name="q1" datasource="#application.dsn#">
			UPDATE Data_Element
			SET Baseline_FLG = '#arguments.theVal#'
			WHERE Data_Element_ID = #arguments.theDeID#
		</cfquery>
	</cffunction>
</cfcomponent>