<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="getAllDataElements" access="remote" returntype="query">
		<cfscript>
			theColumns = "data_element_id,data_element_name";
			obj = application.beanFactory.getBean("data_elementService");
			
			return arrayToQuery(theColumns, obj.getdata_elements());
		</cfscript>	
	</cffunction>
	<cffunction name="getAllInformationSystems" access="remote" returntype="query">
		<cfscript>
			theColumns = "information_system_id,system_name";
			obj = application.beanFactory.getBean("information_systemService");
			
			return arrayToQuery(theColumns, obj.getinformation_systems());
		</cfscript>	
	</cffunction>

	<cffunction name="getDataElementByInfoSysID" access="remote" returntype="query">
		<cfargument name="theID"required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Data_Element_ID AS theIDs
				FROM	Information_System_Data_Element
				WHERE Information_System_ID = #arguments.theID#
			</cfquery>					
			
			<cfif q1.recordcount eq 0>	
				<cfreturn getDataElements(0) />
			<cfelse>
				<cfreturn getDataElements(#ValueList(q1.theIDs)#) />
			</cfif>		
	</cffunction>	
	<cffunction name="getInfoSysByDataElementID" access="remote" returntype="query">
		<cfargument name="theID"required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Information_System_ID AS theIDs
				FROM	Information_System_Data_Element
				WHERE Data_Element_ID = #arguments.theID#
			</cfquery>		
			
			<cfif q1.recordcount eq 0>	
				<cfreturn getInfoSys(0) />
			<cfelse>
				<cfreturn getInfoSys(#ValueList(q1.theIDs)#) />
			</cfif>					
	</cffunction>
	<cffunction name="getDataElements" access="remote" returntype="query">
		<cfargument name="theIDs"required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Data_Element_ID, Data_Element_Name
				FROM Data_Element
				WHERE	Data_Element_ID IN (#Arguments.theIDs#)
			</cfquery>
		<cfreturn q1 />
	</cffunction>	
	<cffunction name="getInfoSys" access="remote" returntype="query">
		<cfargument name="theIDs"required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Information_System_ID, System_Name
				FROM	Information_System 
				WHERE	Information_System_ID IN (#Arguments.theIDs#)
			</cfquery>
		<cfreturn q1 />
	</cffunction>	
	
	<cffunction name="assignDataElementToInfoSys" access="remote" returntype="query">
		<cfargument name="theDeID"required="true">
		<cfargument name="theIsID"required="true">
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("information_system_data_elementService");
				theDataObject = createObject("component","META.model.information_system_data_element.information_system_data_element").init();
				
				theDataObject.setData_Element_ID(Arguments.theDeID);
				theDataObject.setInformation_System_ID(Arguments.theIsID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.saveinformation_system_data_element(theDataObject);
			} catch (database e) {
				//  chances are they're trying to insert a dupe record, so let's just let it pass 
			}
			
			return getDataElementByInfoSysID(Arguments.theIsID);
		</cfscript>
	</cffunction>
	<cffunction name="assignInfoSysToDataElement" access="remote" returntype="query">
		<cfargument name="theDeID"required="true">
		<cfargument name="theIsID"required="true">
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("information_system_data_elementService");
				theDataObject = createObject("component","META.model.information_system_data_element.information_system_data_element").init();
				
				theDataObject.setData_Element_ID(Arguments.theDeID);
				theDataObject.setInformation_System_ID(Arguments.theIsID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.saveinformation_system_data_element(theDataObject);
			} catch (database e) {
				//  chances are they're trying to insert a dupe record, so let's just let it pass 
			}
			
			return getInfoSysByDataElementID(Arguments.theDeID);
		</cfscript>
	</cffunction>
	
	<cffunction name="removeDataElementInfoSys" access="remote" returntype="query">
		<cfargument name="theDeID"required="true">
		<cfargument name="theIsID"required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("information_system_data_elementService");
			obj.deleteinformation_system_data_element(Arguments.theIsID, Arguments.theDeID);
			
			return getDataElementByInfoSysID(Arguments.theIsID);
		</cfscript>
	</cffunction> 
	
	<cffunction name="removeInfoSysFromDataElement" access="remote" returntype="query">
		<cfargument name="theDeID"required="true">
		<cfargument name="theIsID"required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("information_system_data_elementService");
			obj.deleteinformation_system_data_element(Arguments.theIsID, Arguments.theDeID);
			
			return getInfoSysByDataElementID(Arguments.theDeID);
		</cfscript>
	</cffunction> 	
</cfcomponent>