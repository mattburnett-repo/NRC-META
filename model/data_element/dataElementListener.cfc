<cfcomponent name="dataElementListener" displayname="dataElementListener" output="false" extends="MachII.framework.listener">
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getDataElement" access="public" output="false" returntype="void">	
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfscript>
				var obj = application.beanFactory.getBean("data_elementService");
				var theDataElement = obj.getdata_element(arguments.event.getArg("data_element_id"));
				
				// set the composition/attribute/'associative' stuff
				// use the gateways because going through the service objects ultimately winds up at the gateway anyhow.
				var theInformationSystemDataElementGateway = application.beanFactory.getBean("information_system_data_elementGateway");
				var theDataElementEntityGateway = application.beanFactory.getBean("data_element_entityGateway");																
				var thePersonOrganizationHistoryGateway = application.beanFactory.getBean("person_organization_historyGateway");
				
				var theEntityService = application.beanFactory.getBean("entityService");
				var theInformationSystemService = application.beanFactory.getBean("information_systemService");
				var thePersonService = application.beanFactory.getBean("personService");
				var thePersonOrganizationHistoryService = application.beanFactory.getBean("person_organization_historyService");
				var theStandardsPackageService = application.beanFactory.getBean("standards_packageService");
				var theOrgService = application.beanFactory.getBean("organizationService");
				
				var theInformationSystemDataElementObj = createObject("component","META.model.information_system_data_element.information_system_data_element").init();
				var theDataElementEntityObj = createObject("component","META.model.data_element_entity.data_element_entity").init();				
				var theEntityObj = createObject("component","META.model.entity.entity").init();
				var theInformationSystemObj = createObject("component","META.model.information_system.information_system").init();
				var thePersonOrganizationHistoryObj = createObject("component","META.model.person_organization_history.person_organization_history").init();
				var theOrgObj = createObject("component","META.model.organization.organization").init();
				var theStandardPackageObj = createObject("component","META.model.standards_package.standards_package").init();
				
				// hotwire the personListener to get to the data we need further downstairs.
				var theDataStewardObj = createObject("component", "META.model.person.personListener");
				
				// information system 
				theInformationSystemDataElementObj = theInformationSystemDataElementGateway.getByAttributesQuery(data_element_id=arguments.event.getArg("data_element_id"));											
				if (isNumeric(theInformationSystemDataElementObj.information_system_id) neq true) {
					isID = 0;
				} else {
					isID = theInformationSystemDataElementObj.information_system_id;
				}
				theInformationSystemObj = theInformationSystemService.getInformation_system("#isID#");
				theDataElement.Information_System = theInformationSystemObj;
				theDataElement.Information_System.Interface_System_FLG = theInformationSystemDataElementObj.Interface_System_FLG;
				
				// entity
				theDataElementEntityObj = theDataElementEntityGateway.getByAttributesQuery(data_element_id=arguments.event.getArg("data_element_id"));
				if (isNumeric(theDataElementEntityObj.entity_id) neq true) {							
					entID = 0;
				} else {
					entID = theDataElementEntityObj.entity_id;
				}
				theEntityObj = theEntityService.getentity(entity_id=entID, information_system_id=isID, data_element_id=arguments.event.getArg("data_element_id"));
				theDataElement.Entity = theEntityObj;
				
				// standards package
				if (isNumeric(theDataElement.getStandards_Package_ID()) neq true) {
					theSPid = 0;
				} else {
					theSPid = theDataElement.getStandards_Package_ID(); 
				} 
				theStandardsPackageObj = theStandardsPackageService.getstandards_package(theSPid);
				theDataElement.Standards_Package = theStandardsPackageObj;
				
				// data steward
				theDataStewardObj.getDataStewardIDByDataElementID(arguments.event);
				theDataStewardObj = thePersonService.getperson(person_id=arguments.event.getArg("theDataStewardID"));
				theDataElement.Data_Steward = theDataStewardObj;
								
				// organization 
				thePersonOrganizationHistoryObj = thePersonOrganizationHistoryGateway.getByAttributesQuery(person_id=arguments.event.getArg("theDataStewardID"));
				if (isNumeric(thePersonOrganizationHistoryObj.organization_id) neq true) {
					orgID = 0;
				} else {
					orgID = thePersonOrganizationHistoryObj.organization_id;
				}
				theOrgObject = theOrgService.getorganization(orgID);
				theDataElement.Organization = theOrgObject;
				
				arguments.event.setArg("dE", theDataElement);					
			</cfscript>
	</cffunction>
	<cffunction name="getDataElements" access="public" output="false" returntype="void">
		<cfset var obj = application.beanFactory.getBean("data_elementService") />		
		<cfset var theArray = obj.getdata_elements() />
		<cfset var arrObjects = arrayNew(1) />
		
		<!--- do this because of all of the additional objects needed for each data element --->
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfset arguments.event.setArg("data_element_id", #theArray[i].getData_Element_ID()#)  />	
			<cfset getDataElement(arguments.event) />		
			<cfset arrayAppend(arrObjects, arguments.event.getArg("dE")) />	<!--- don't use the service method this time; use the one in this component. --->
		</cfloop>
		
		<cfset arguments.event.setArg("dEs", arrObjects) />
	</cffunction>
	<cffunction name="setDataElement" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">					
 			<cfscript>
				var theDataObject = createObject("component","META.model.data_element.data_element").init();	
				var de_rs_history_Object = createObject("component","META.model.data_element_registration_status_history.data_element_registration_status_history").init();	
				
				var de_obj = application.beanFactory.getBean("data_elementService");	
				var de_rs_history_obj = application.beanFactory.getBean("data_element_registration_status_historyService");
															
				var arr_Valid = ArrayNew(1);				
				var theID = 0; 								// we'll use this when adding a new data element
								
				// set the primary/'base' data
				theDataObject.setData_Element_ID(arguments.event.getArg("data_element_id")); 
				theDataObject.setData_Element_Name(arguments.event.getArg("data_element_name"));
				theDataObject.setOriginating_Source_CODE(arguments.event.getArg("originating_source_code"));	
				theDataObject.setCurrent_Registration_Status_CODE(arguments.event.getArg("current_registration_status_code"));
				theDataObject.setValue_Domain_ID(arguments.event.getArg("value_domain_id"));
				
				// if we're entering a new record, use current date/user id for audit fields,
				// 	otherwise, just update with the old values to avoid overwriting the
				//	original values.
				if (arguments.event.getArg("recordAction") eq "enter") {
					theDataObject.setEnter_DT(Now());
					theDataObject.setEnter_By(session.User.USER_ID);
				} else {
					theDataObject.setEnter_DT(arguments.event.getArg("Enter_DT"));
					theDataObject.setEnter_By(arguments.event.getArg("Enter_By"));					
				}
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.USER_ID);									
				
				arr_Valid = theDataObject.validate();					// validate
				
				if(ArrayLen(arr_Valid) gt 0) { 								
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 								// execute														
					try {
					  de_obj.savedata_element(theDataObject);		// save the primary/'base' object
						// get the data element	id (mostly needed when creating a new one)
						theID = getDataElementIDByDataElementName(arguments.event.getArg("data_element_name"));																			
						
						if (arguments.event.getArg("recordAction") eq "enter") {		// set the dE to edit mode and send the user over to add more data...	
							// ...but first we need to set the first record in the reg status history table for the new data element record
							de_rs_history_Object.setData_Element_ID(theID);
							de_rs_history_Object.setRegistration_Status_CODE(arguments.event.getArg("current_registration_status_code"));
							de_rs_history_Object.setStatus_Comment_TEXT("");
							de_rs_history_Object.setEnter_DT(theDataObject.getEnter_DT());
							de_rs_history_Object.setEnter_By(theDataObject.getEnter_By());
							de_rs_history_Object.setUpdate_DT(theDataObject.getUpdate_DT());
							de_rs_history_Object.setUpdate_By(theDataObject.getUpdate_By());								
							
							de_rs_history_obj.savedata_element_registration_status_history(de_rs_history_Object);
							
							arguments.event.setArg("data_element_id", theID);
							announceEvent("editDataElement", arguments.event.getArgs());															
						}
					} catch(any e) {
						arguments.event.setArg("message", e.message);
						announceEvent("setDataElementFail", arguments.event.getArgs());
					}	// end try/catch	
				}		// end if ArrayLen
			</cfscript>
	</cffunction>
	<cffunction name="deleteDataElement" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfscript>
				var obj = application.beanFactory.getBean("data_elementService");	
				
				// get the 'dependent objects'...
				var de_alias_obj = application.beanFactory.getBean("data_element_aliasService");
				var de_ent_obj = application.beanFactory.getBean("data_element_entityService");	
				var is_de_obj = application.beanFactory.getBean("information_system_data_elementService");
				var per_de_obj = application.beanFactory.getBean("person_data_elementService");	
				var de_rs_history_obj = application.beanFactory.getBean("data_element_registration_status_historyService");								
				
				// ...and their respective id's
				var theAliases = de_alias_obj.getdata_element_aliass(data_element_id=arguments.event.getArg("data_element_id"));
				var theEntities = de_ent_obj.getdata_element_entitys(data_element_id=arguments.event.getArg("data_element_id"));
				var theInfoSyses = is_de_obj.getinformation_system_data_elements(data_element_id=arguments.event.getArg("data_element_id"));
				var thePersonDEs = per_de_obj.getperson_data_elements(data_element_id=arguments.event.getArg("data_element_id"));
				var theRegStatuses = de_rs_history_obj.getdata_element_registration_status_historys(data_element_id=arguments.event.getArg("data_element_id"));
				
				var i = 0;
				
				try {
					// first, we have to delete the 'dependent objects' to avoid constraint violations...
					for(i=1; i LTE ArrayLen(theAliases); i=i+1) 
					{
						de_alias_obj.deletedata_element_alias(data_element_id=arguments.event.getArg("data_element_id"), data_element_alias_id = theAliases[i].getData_Element_Alias_ID());
					}
					for(i=1; i LTE ArrayLen(theEntities); i=i+1) 
					{
						de_ent_obj.deletedata_element_entity(data_element_id=arguments.event.getArg("data_element_id"), entity_id = theEntities[i].getEntity_ID());
					}
					for(i=1; i LTE ArrayLen(theInfoSyses); i=i+1) 
					{
						is_de_obj.deleteinformation_system_data_element(data_element_id=arguments.event.getArg("data_element_id"), information_system_id = theInfoSyses[i].getInformation_System_ID());
					}
					for(i=1; i LTE ArrayLen(thePersonDEs); i=i+1) 
					{
						per_de_obj.deleteperson_data_element(data_element_id=arguments.event.getArg("data_element_id"), person_id = thePersonDEs[i].getPerson_ID());
					}
					for(i=1; i LTE ArrayLen(theRegStatuses); i=i+1) 
					{
						de_rs_history_obj.deletedata_element_registration_status_history(data_element_id=arguments.event.getArg("Data_Element_ID"), registration_status_code = theRegStatuses[i].getRegistration_Status_CODE());
					}
					
					// ...then we delete the 'base object'
					obj.deletedata_element(arguments.event.getArg("data_element_id"));
					
					announceEvent("setDataElementSuccess");
				} catch(any e) {
					arguments.event.setArg("message", e.message);
					announceEvent("setDataElementFail", arguments.event.getArgs());										
				}
			</cfscript>
	</cffunction>
	<cffunction name="searchDataElements" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfset var obj = application.beanFactory.getBean("data_elementService") />	
			<cfset var arrObjects = arrayNew(1) />			
		
			<cfquery name="searchDataElements" datasource="#application.dsn#">
				SELECT Data_Element_ID AS theIDs
					FROM Data_Element
				 WHERE 0=0
				 	<cfif Len(arguments.event.getArg("Data_Element_Name"))>
				 		AND Data_Element_Name LIKE '%#arguments.event.getArg("data_element_name")#%'
				 	</cfif>
					<cfif Len(arguments.event.getArg("Entity_Name"))>
				 		AND Data_Element_ID IN (#getDataElementIDsByEntityName(arguments.event.getArg("entity_name"))#)
				 	</cfif>
				 	<cfif Len(arguments.event.getArg("Information_System_Name"))>
				 		AND Data_Element_ID IN (#getDataElementIDsBySystemName(arguments.event.getArg("information_system_name"))#)
				 	</cfif>
				 	<cfif arguments.event.getArg("organization_id") neq "">
				 		AND Data_Element_ID IN (#getDataElementIDsByOrgID(arguments.event.getArg("organization_id"))#)
				 	</cfif>
				 	<cfif arguments.event.getArg("registration_status_code") neq "">
				 		AND Data_Element_ID IN (#getDataElementIDsByRegStatusCode(arguments.event.getArg("registration_status_code"))#)				 		
				 	</cfif>
			</cfquery>				
		
			<!--- bundle up the search results --->
			<cfloop index="i" list="#ValueList(searchDataElements.theIDs)#">
				<cfset arguments.event.setArg("data_element_id", #i#)  />	
				<cfset getDataElement(arguments.event) />		
				<cfset arrayAppend(arrObjects, arguments.event.getArg("dE")) />
			</cfloop>
		
			<cfset arguments.event.setArg("dEs", arrObjects) />
	</cffunction>
	
	<!--- *** THESE ARE PRIVATE METHODS FOR THE FUNCTIONALITY ABOVE *** --->
	<cffunction name="getDataElementIDByDataElementName" access="private" output="false" returntype="string">
		<cfargument name="theName" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="theQuery" datasource="#application.dsn#">
	 			SELECT Data_Element_ID AS theID
	 			  FROM Data_Element
	 			 WHERE Data_Element_Name = '#arguments.theName#'
	 		</cfquery>
	 		<cfif theQuery.recordcount gt 0>
				<cfset retVal = theQuery.theID />	
			</cfif>
			
	 	<cfreturn retVal />
	</cffunction>
	<cffunction name="getDataElementIDsByEntityName" access="private" output="false" returntype="string">
		<cfargument name="theName" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="getEntityIDs" datasource="#application.dsn#">
	 			SELECT Entity_ID
	 			  FROM Entity
	 			 WHERE Entity_Name LIKE '%#arguments.theName#%'
	 		</cfquery>
	 		<cfif getEntityIDs.recordcount gt 0>
				<cfquery name="getDataElementIDsByEntityID" datasource="#application.dsn#">
					SELECT Data_Element_ID
					  FROM Data_Element_Entity
					 WHERE Entity_ID IN (#ValueList(getEntityIDs.Entity_ID)#)
				</cfquery>				
				<cfif getDataElementIDsByEntityID.recordcount gt 0>
					<cfset retVal = #ValueList(getDataElementIDsByEntityID.data_element_id)# />
				</cfif>
			</cfif>  
	 	<cfreturn retVal />
	</cffunction>
	<cffunction name="getDataElementIDsBySystemName" access="private" output="false" returntype="string">
		<cfargument name="theName" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="getSystemIDs" datasource="#application.dsn#">
	 			SELECT Information_System_ID
	 			  FROM Information_System
	 			 WHERE System_Name LIKE '%#arguments.theName#%'
	 		</cfquery>
	 		<cfif getSystemIDs.recordcount gt 0>
				<cfquery name="getDataElementIDsBySystemID" datasource="#application.dsn#">
					SELECT Data_Element_ID
					  FROM Information_System_Data_Element
					 WHERE Information_System_ID IN (#ValueList(getSystemIDs.information_system_id)#)
				</cfquery>	
				
				<cfif getDataElementIDsBySystemID.recordcount gt 0>
					<cfset retVal = ValueList(getDataElementIDsBySystemID.Data_Element_ID) />
				</cfif>
			</cfif>
	 	<cfreturn retVal />
	</cffunction>
	<cffunction name="getDataElementIDsByOrgID" access="private" output="false" returntype="string">
		<cfargument name="theID" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="getPersonIDs" datasource="#application.dsn#">
	 			SELECT Person_ID
	 			  FROM Person_Organization_History
	 			 WHERE Organization_ID = #arguments.theID#
	 		</cfquery>
	 		<cfif getPersonIDs.recordcount gt 0>
				<cfquery name="getDataElementIDsByPersonID" datasource="#application.dsn#">
					SELECT Data_Element_ID
					  FROM Person_Data_Element
					 WHERE Person_ID IN (#ValueList(getPersonIDs.person_id)#)
				</cfquery>	
				
				<cfif getDataElementIDsByPersonID.recordcount gt 0>
					<cfset retVal = ValueList(getDataElementIDsByPersonID.data_element_id) />
				</cfif>
			</cfif>
	 	<cfreturn retVal />
	</cffunction>
	<cffunction name="getDataElementIDsByRegStatusCode" access="private" output="false" returntype="string">
		<cfargument name="theCode" required="true">
			<cfset retVal = 0 />

			<cfquery name="getDataElementIDsByRegStatusCode" datasource="#application.dsn#">
				SELECT Data_Element_ID
				  FROM Data_Element_Registration_Status_History
				 WHERE Registration_Status_Code = '#arguments.theCode#'
			</cfquery>	
			<cfif getDataElementIDsByRegStatusCode.recordcount gt 0>
				<cfset retVal = ValueList(getDataElementIDsByRegStatusCode.data_element_id) />
			</cfif>
			
	 	<cfreturn retVal />
	</cffunction>
	<cffunction name="getRecordsByIDs" access="private" output="false" returntype="array">
		<cfargument name="theIDs" type="string" required="true">
			<cfset var obj = application.beanFactory.getBean("data_elementService") />					
			<cfset var arrObjects = arrayNew(1) />
			<cfset var i = 0 />
			
			<cfloop index="i" list="#arguments.theIDs#">	
				<cfset arrayAppend(arrObjects, obj.getdata_element("#i#")) />
			</cfloop> 	
	
		<cfreturn arrObjects /> 
	</cffunction>
</cfcomponent>