<cfcomponent name="person_data_elementListener" displayname="person_data_elementListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getpersonDataElement" access="public" output="false" returntype="void">
		<cfscript>
			var obj = application.beanFactory.getBean("person_data_elementService");	
			arguments.event.setArg("pDe", obj.getperson_data_element(arguments.event.getArg("person_id"), arguments.event.getArg("data_element_id")));			
		</cfscript>		
	</cffunction>
	<cffunction name="getpersonDataElements" access="public" output="false" returntype="void">
		<cfset var obj = application.beanFactory.getBean("person_data_elementService") />		
		<cfset arguments.event.setArg("pDe", obj.getperson_data_elements()) />
	</cffunction>
	<cffunction name="setDataElementDataSteward" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">			
			<cfscript>
				var theDataObject = createObject("component","META.model.person_data_element.person_data_element").init();
				var obj = application.beanFactory.getBean("person_data_elementService");
				var arr_Valid = ArrayNew(1);
				var success = false;

				theDataObject.setPerson_ID(arguments.event.getArg("data_steward_id")); 
				theDataObject.setData_Element_ID(arguments.event.getArg("data_element_id"));
				
				// if we're entering a new record, use current date/user id for audit fields,
				// 	otherwise, just update with the old values to avoid overwriting the
				//	original values.
				if (arguments.event.getArg("recordAction") eq "enter") {
					theDataObject.setEnter_DT(Now());
					theDataObject.setEnter_By(session.User.user_id);
				} else {
					theDataObject.setEnter_DT(arguments.event.getArg("Enter_DT"));
					theDataObject.setEnter_By(arguments.event.getArg("Enter_By"));					
				}
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.user_id);									
				
				arr_Valid = theDataObject.validate();
				
				if(ArrayLen(arr_Valid) gt 0) { // validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 // execute
					success = obj.saveperson_data_element(theDataObject);
					
					if (success) {
						announceEvent("setDataElementDataStewardSuccess");
					} else {
						arguments.event.setArg("message", "The data element data steward wasn't added to the database");
						announceEvent("setDataElementDataStewardFail", arguments.event.getArgs());
					}				
				}
			</cfscript>	
	</cffunction>
	<cffunction name="deleteDataElementDataSteward" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("person_data_elementService");				
				var success = false;				
				
				success = obj.deleteperson_data_element(arguments.event.getArg("person_id"),arguments.event.getArg("data_element_id"));
					
				if (success) {
					announceEvent("setDataElementDataStewardSuccess");
				} else {
					arguments.event.setArg("message", "The data element data steward wasn't deleted.");
					announceEvent("setDataElementDataStewardFail", arguments.event.getArgs());
				}				
			</cfscript>
	</cffunction>
</cfcomponent>