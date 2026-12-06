<cfcomponent name="permissibleValueListener" displayname="permissibleValueListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getPermissibleValue" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("permissible_valueService");		
			var valDom_obj = application.beanFactory.getBean("value_domainService");
			var thePermVal =  "";
			
			theValDom = valDom_obj.getvalue_domain(arguments.event.getArg("value_domain_id"));
			
			thePermVal = obj.getpermissible_value(permissible_value_code=arguments.event.getArg("Permissible_Value_Code"), value_domain_id=arguments.event.getArg("value_domain_id"));
			thePermVal.Value_Domain = theValDom;
			
			arguments.event.setArg("permissibleValue", thePermVal);
		</cfscript>
	</cffunction>
	<cffunction name="getPermissibleValues" access="public" output="false" returntype="void">		
		<cfset var obj = application.beanFactory.getBean("permissible_valueService") />	
		<cfset var valDom_obj = application.beanFactory.getBean("value_domainService") />
		
		<!--- we have to loop through all of the val dom id's when retrieving the perm vals, so the value_domain_id
						gets bumped up. we need the original val dom id to pull the correct val dom to edit/whatever. --->
		<cfset var theOriginalValueDomainID = arguments.event.getArg("value_domain_id") /> 
			
		<cfset var theArray = obj.getpermissible_values() />
		<cfset var arrObjects = arrayNew(1) />
		
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfset arguments.event.setArg("permissible_value_code", #theArray[i].getPermissible_Value_CODE()#)  />	
			<cfset arguments.event.setArg("value_domain_id", #theArray[i].getValue_Domain_ID()#)  />	
			<cfset getPermissibleValue(arguments.event) />		
			<cfset arrayAppend(arrObjects, arguments.event.getArg("permissibleValue")) />	<!--- don't use the service method this time; use the one in this component. --->
		</cfloop>
		
		<cfset arguments.event.setArg("value_domain_id", theOriginalValueDomainID)  />
		<cfset arguments.event.setArg("permissibleValues", arrObjects) />		
	</cffunction>
	<cffunction name="getAssignedPermissibleValues" access="public" output="false" returntype="void">
		<cfset var obj = application.beanFactory.getBean("permissible_valueService") />		
		<cfset arguments.event.setArg("assignedPermissibleValues", obj.getpermissible_values(value_domain_id=arguments.event.getArg("value_domain_id")) ) />
	</cffunction>
	<cffunction name="setPermissibleValue" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var theDataObject = createObject("component", "META.model.permissible_value.permissible_value").init();							
				var obj = application.beanFactory.getBean("permissible_valueService");
				var arr_Valid = 0;
				var success = false;
				
				theDataObject.setPermissible_Value_Code(arguments.event.getArg("permissible_value_code"));
				theDataObject.setValue_Meaning_Descr(arguments.event.getArg("value_meaning_descr"));
				theDataObject.setValue_Domain_ID(arguments.event.getArg("value_domain_id"));
				theDataObject.setPermissible_Value_Begin_DT(arguments.event.getArg("permissible_value_begin_dt"));
				theDataObject.setPermissible_Value_End_DT(arguments.event.getArg("permissible_value_end_dt"));

				// if we're entering a new record, use current date/user id for audit fields,
				// 	otherwise, just update with the old values to avoid overwriting the
				//	original values.
				if (arguments.event.getArg("recordAction") eq "enter" OR arguments.event.getArg("recordAction") eq "assignPermVal") {
					theDataObject.setEnter_DT(Now());
					theDataObject.setEnter_By(session.User.USER_ID);
				} else {
					theDataObject.setEnter_DT(arguments.event.getArg("Enter_DT"));
					theDataObject.setEnter_By(arguments.event.getArg("Enter_By"));					
				}
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.USER_ID);					
	
				arr_Valid = theDataObject.validate();
		
				if(ArrayLen(arr_Valid) gt 0) { // validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 // execute
					try {
						success = obj.savepermissible_value(theDataObject);	
						
						if (arguments.event.getArg("recordAction") eq "enter") {		// set the permissible value to edit mode and send the user over to add more data...								
							arguments.event.setArg("permissible_value_code", theDataObject.getPermissible_Value_Code());
							arguments.event.setArg("value_domain_id", theDataObject.getValue_Domain_ID());
							announceEvent("editPermissibleValue", arguments.event.getArgs());
						}												
					} catch(any e) {
						arguments.event.setArg("message", e.message);
						announceEvent("setPermissibleValueFail", arguments.event.getArgs());
					} // end try				
				}	// end ArrayLen...		
			</cfscript>	
	</cffunction>
	<cffunction name="deletePermissibleValue" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("permissible_valueService");				
				var success = false;				
				
				success = obj.deletepermissible_value(permissible_value_code=arguments.event.getArg("permissible_value_code"), value_domain_id=arguments.event.getArg("value_domain_id"));
					
				if (success) {
					// announceEvent("showPermissibleValues");
					// arguments.event.setArg("value_domain_id", arguments.event.getArg("value_domain_id"));
				} else {
					arguments.event.setArg("message", "The permissible value wasn't deleted.");
					announceEvent("setPermissibleValueFail", arguments.event.getArgs());
				}				
			</cfscript>
	</cffunction>	
</cfcomponent>