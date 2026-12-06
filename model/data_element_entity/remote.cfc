<cfcomponent name="remote" extends="META.model.baseRemote">		
	<cffunction name="assignEntityToDataElement" access="remote" returntype="query">
		<cfargument name="theEntID" required="true">
		<cfargument name="theDeID" required="true">
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("data_element_entityService");
				theDataObject =  createObject("component","META.model.data_element_entity.data_element_entity").init();
				
				theDataObject.setData_Element_ID(Arguments.theDeID);
				theDataObject.setEntity_ID(Arguments.theEntID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.savedata_element_entity(theDataObject);
			} catch(database e) {
				// odds are that they tried to make a duplicate assignment. do nothing and return the assigned privs
			}
			
			return getEntitiesByDataElementID(arguments.theDeID);
		</cfscript>
	</cffunction>
	<cffunction name="assignDataElementToEntity" access="remote" returntype="query">
		<cfargument name="theEntID" required="true">
		<cfargument name="theDeID" required="true">
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("data_element_entityService");
				theDataObject = createObject("component","META.model.data_element_entity.data_element_entity").init();
				
				theDataObject.setData_Element_ID(Arguments.theDeID);
				theDataObject.setEntity_ID(Arguments.theEntID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.savedata_element_entity(theDataObject);
			} catch(database e) {
				// odds are that they tried to make a duplicate assignment. do nothing and return the assigned privs
			}
			
			return getDataElementByEntityID(arguments.theEntID);
		</cfscript>
	</cffunction>
	
	<cffunction name="getDataElementAssignedEntities" access="remote" returntype="query">
		<cfargument name="theDeID" required="true">
		
		<cfreturn getEntitiesByDataElementID(arguments.theDeID) />
	</cffunction>
	<cffunction name="getEntityAssignedDataElements" access="remote" returntype="query">
		<cfargument name="theEntID" required="true">
		
		<cfreturn getDataElementByEntityID(arguments.theEntID) />
	</cffunction>
	
	<cffunction name="removeEntityFromDataElement" access="remote" returntype="query">
		<cfargument name="theEntID" required="true">
		<cfargument name="theDeID" required="true">
		
		<cfscript>
			obj = application.beanFactory.getBean("data_element_entityService");
			obj.deletedata_element_entity(Arguments.theEntID,Arguments.theDeID);
			
			return getEntitiesByDataElementID(arguments.theDeID);
		</cfscript>
	</cffunction>
	<cffunction name="removeDataElementFromEntity" access="remote" returntype="query">
		<cfargument name="theEntID" required="true">
		<cfargument name="theDeID" required="true">		
		
		<cfscript>
			obj = application.beanFactory.getBean("data_element_entityService");
			obj.deletedata_element_entity(Arguments.theEntID,Arguments.theDeID);
			
			return getDataElementByEntityID(arguments.theEntID);
		</cfscript>
	</cffunction>
	
	<cffunction name="getEntitiesByDataElementID" access="private" returntype="query">
		<cfargument name="theDeID" required="true">		
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Entity_ID, Entity_Name
				FROM Entity
				WHERE Entity_ID IN (#getEntityIdByDataElementID(arguments.theDeID)#)
			</cfquery>
		<cfreturn q1 />
	</cffunction>
	<cffunction name="getDataElementByEntityID" access="private" returntype="query">
		<cfargument name="theEntID" required="true">		
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Data_Element_ID, Data_Element_Name
				FROM Data_Element
				WHERE Data_Element_ID IN (#getDataElementIdByEntityID(arguments.theEntID)#)
			</cfquery>
		<cfreturn q1 />
	</cffunction>
	
	<cffunction name="getEntityIdByDataElementID" access="private" returntype="string">
		<cfargument name="theDeID" required="true">
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Entity_ID
				FROM Data_Element_Entity
				WHERE Data_Element_ID = #arguments.theDeID#
			</cfquery>
			
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />
			<cfelse>
				<cfreturn QuotedValueList(q1.Entity_ID) />
			</cfif>
	</cffunction>
	<cffunction name="getDataElementIdByEntityID" access="private" returntype="string">
		<cfargument name="theEntID" required="true">				
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT Data_Element_ID
				FROM Data_Element_Entity
				WHERE Entity_ID = #arguments.theEntID#
			</cfquery>
			
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />
			<cfelse>
				<cfreturn QuotedValueList(q1.Data_Element_ID) />
			</cfif>
	</cffunction>
</cfcomponent>