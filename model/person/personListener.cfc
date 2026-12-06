<cfcomponent name="personListener" displayname="personListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getPerson" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("personService");			
			thePerson = obj.getperson(arguments.event.getArg("person_id"));
			
			// associated types/roles
			thePersonPersonTypeGateway = application.beanFactory.getBean("person_person_typeGateway");
			thePersonPersonTypeObj = createObject("component","META.model.person_person_type.person_person_type").init();
			thePersonPersonTypeObj = thePersonPersonTypeGateway.getByAttributesQuery(PERSON_ID=thePerson.getCurrent_Organization_ID());
							
			// person type ref detail
			thePersonTypeRefService = application.beanFactory.getBean("person_type_refService");
			thePersonTypeRefObj = createObject("component","META.model.person_type_ref.person_type_ref").init();
			thePersonTypeRefObj = thePersonTypeRefService.getPerson_Type_Ref(thePersonPersonTypeObj.Person_Type_CODE);
			thePerson.personTypeRef = thePersonTypeRefObj;
			
			// current organization detail
			theOrganizationService = application.beanFactory.getBean("organizationService");
			theOrganizationObj = createObject("component","META.model.organization.organization").init();						
			theOrganizationObj = theOrganizationService.getorganization(thePerson.getCurrent_Organization_ID());			
			thePerson.Organization = theOrganizationObj;
								
			arguments.event.setArg("person", thePerson);	
		</cfscript>
	</cffunction>
	<cffunction name="getPersons" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">			
			<cfset var obj = application.beanFactory.getBean("personService") />		
			<cfset var theArray = obj.getpersons() />
			<cfset var arrObjects = arrayNew(1) />
			
			<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
				<cfset arguments.event.setArg("person_id", #theArray[i].getperson_id()#)  />	
				<cfset getPerson(arguments.event) />		
				<cfset arrayAppend(arrObjects, arguments.event.getArg("person")) />	
			</cfloop>
		
		<cfset arguments.event.setArg("persons", arrObjects) />
	</cffunction>	
	<cffunction name="getDataStewards" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfset var obj = application.beanFactory.getBean("personService") />		
			<cfset var arrObjects = arrayNew(1) />
			
			<cfquery name="getCode" datasource="#application.dsn#">
				SELECT Person_Type_CODE AS theCode
				FROM PERSON_TYPE_REF
				WHERE Person_Type_Name LIKE '%steward%'
			</cfquery>
			<cfquery name="allDataStewards" datasource="#application.dsn#">
				SELECT Person_ID AS theIDs
				FROM PERSON_PERSON_TYPE
				WHERE Person_Type_CODE IN (#QuotedValueList(getCode.theCode)#)
			</cfquery>
			
			<cfloop index="i" list="#ValueList(allDataStewards.theIDs)#">
				<cfset arguments.event.setArg("PERSON_ID", #i#)  />	
				<cfset getPerson(arguments.event) />		
				<cfset arrayAppend(arrObjects, arguments.event.getArg("person")) />
			</cfloop>
			
		<cfset arguments.event.setArg("persons", arrObjects) />
	</cffunction>
	<cffunction name="getDataStewardIDByDataElementID" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfquery name="getCode" datasource="#application.dsn#">
				SELECT Person_Type_CODE AS theCode
				FROM PERSON_TYPE_REF
				WHERE Person_Type_Name LIKE '%steward%'
			</cfquery>
			<cfquery name="allDataStewards" datasource="#application.dsn#">
				SELECT PERSON_ID AS theIDs
				FROM PERSON_PERSON_TYPE
				WHERE Person_Type_CODE = '#getCode.theCode#'
			</cfquery>
			
			<cfif allDataStewards.recordcount neq 0>
				<cfset l_IDs = ValueList(allDataStewards.theIDs) />
			<cfelse>
				<cfset l_IDs = 0 />
			</cfif>
			
			<cfquery name="theDataSteward" datasource="#application.dsn#">
				SELECT PERSON_ID AS theID
				FROM PERSON_DATA_ELEMENT
				WHERE DATA_ELEMENT_ID = #arguments.event.getArg('data_element_id')#
				AND PERSON_ID IN (#l_IDs#)
			</cfquery>
			
			<cfif theDataSteward.recordcount gt 0>
				<cfset arguments.event.setArg("theDataStewardID", ValueList(theDataSteward.theID)) />
			<cfelse>
				<cfset arguments.event.setArg("theDataStewardID", 0) />
			</cfif>
	</cffunction>
	<cffunction name="setPerson" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">			
			<cfscript>
				var theDataObject = createObject("component","META.model.person.person").init();
				var per_org_his_Object = createObject("component","META.model.person_organization_history.person_organization_history").init();	
							
				var per_obj = application.beanFactory.getBean("personService");								
				var per_org_his_obj = application.beanFactory.getBean("person_organization_historyService");
				
				var arr_Valid = ArrayNew(1);
				var theID = 0;
				
				// set the primary/'base' data
				theDataObject.setPerson_ID(arguments.event.getArg("person_id")); 
				theDataObject.setPerson_First_Name(arguments.event.getArg("person_first_name"));
				theDataObject.setPerson_Last_Name(arguments.event.getArg("person_last_name"));
				theDataObject.setCurrent_Organization_ID(arguments.event.getArg("organization_id"));
		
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
				
				arr_Valid = theDataObject.validate();
				
				if(ArrayLen(arr_Valid) gt 0) { 					// validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 					// execute
					try {
						per_obj.saveperson(theDataObject);	// save the primary/'base' object
						// get the id of the person	(mostly useful when creating a new one)
						theID = getPersonIDByFullName(arguments.event.getArg("person_first_name"), arguments.event.getArg("person_middle_initial"), arguments.event.getArg("person_last_name"));
						
						// person_organization_history (have to do this here)						
						per_org_his_Object.setPerson_ID(theID);
						per_org_his_Object.setOrganization_ID(arguments.event.getArg("organization_id"));
						per_org_his_Object.setEnter_DT(theDataObject.getEnter_DT());
						per_org_his_Object.setEnter_By(theDataObject.getEnter_By());
						per_org_his_Object.setUpdate_DT(theDataObject.getUpdate_DT());
						per_org_his_Object.setUpdate_By(theDataObject.getUpdate_By());
						
						per_org_his_obj.saveperson_organization_history(per_org_his_Object);						
						
						arguments.event.setArg("PERSON_ID", theID);
						announceEvent("editPerson", arguments.event.getArgs());
					} catch(any e) {
						arguments.event.setArg("message", e.message);
						announceEvent("setPersonFail", arguments.event.getArgs());						
					}	// end try/catch
				}		// end if ArrayLen
			</cfscript>	
	</cffunction>
	<cffunction name="deletePerson" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("personService");			
				var i = 0;
				
				// get the 'dependent objects'...
				var per_perType_obj = application.beanFactory.getBean("person_person_typeService");	
				var per_de_obj = application.beanFactory.getBean("person_data_elementService");
				var per_orgHist_obj = application.beanFactory.getBean("person_organization_historyService");				
				var per_orgHist_gateway = application.beanFactory.getBean("person_organization_historyGateway");
				
				// ...and their respective id's
				var perTypes = per_perType_obj.getperson_person_types(person_id=arguments.event.getArg("person_id"));
				var perDEs = per_de_obj.getperson_data_elements(person_id=arguments.event.getArg("person_id"));
				var perOrgHists = per_orgHist_gateway.getByAttributesQuery(person_id=arguments.event.getArg("person_id"));
				
				perOrgHists = ListToArray(ValueList(perOrgHists.organization_id));								

				try {
					// first, we have to delete the 'dependent objects' to avoid constraint violations...
					for(i=1; i LTE ArrayLen(perTypes); i=i+1) 
					{
						per_perType_obj.deleteperson_person_type(person_id=arguments.event.getArg("person_id"), person_type_code=perTypes[i].getPerson_Type_Code());
					}
					for(i=1; i LTE ArrayLen(perDEs); i=i+1) 
					{
						per_de_obj.deleteperson_data_element(person_id=arguments.event.getArg("person_id"), data_element_id=perDEs[i].getData_Element_ID());
					}
					for(i=1; i LTE ArrayLen(perOrgHists); i=i+1) 
					{
						per_orgHist_obj.deleteperson_organization_history(person_id=arguments.event.getArg("person_id"), organization_id=perOrgHists[i]);
					}
					
					// ...then we delete the 'base object'
					obj.deleteperson(arguments.event.getArg("person_id"));
					
					announceEvent("setPersonSuccess");
				} catch(any e) {
					arguments.event.setArg("message", "The person wasn't deleted.");
					announceEvent("setPersonFail", arguments.event.getArgs());							
				}	
			</cfscript>
	</cffunction>
	<cffunction name="getPersonIDByFullName" access="private" output="false" returntype="string">
		<cfargument name="theFirstName" required="true">
		<cfargument name="theMiddleInitial" required="true">
		<cfargument name="theLastName" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="theQuery" datasource="#application.dsn#">
	 			SELECT PERSON_ID AS theID
	 			  FROM PERSON
	 			 WHERE PERSON_FIRST_Name = '#arguments.theFirstName#'
	 			 <cfif Len(arguments.theMiddleInitial)>
	 			 	AND PERSON_MIDDLE_INITIAL = '#arguments.theMiddleInitial#'
	 			 </cfif>
	 			 AND PERSON_LAST_NAME = '#arguments.theLastName#'
	 		</cfquery>
	 		<cfif theQuery.recordcount gt 0>
				<cfset retVal = theQuery.theID />	
			</cfif>
			
	 	<cfreturn retVal />
	</cffunction>
	<cffunction name="getRecordsByIDs" access="private" output="false" returntype="array">
		<cfargument name="theIDs" type="string" required="true">
			<cfset var obj = application.beanFactory.getBean("personService") />					
			<cfset var arrObjects = arrayNew(1) />
			<cfset var i = 0 />
			
			<cfloop index="i" list="#arguments.theIDs#">	
				<cfset arrayAppend(arrObjects, obj.getperson("#i#")) />
			</cfloop> 	
	
		<cfreturn arrObjects /> 
	</cffunction>
</cfcomponent>