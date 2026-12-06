<cfcomponent name="valueDomainListener" displayname="valueDomainListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getValueDomain" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("value_domainService");	
			arguments.event.setArg("valueDomain", obj.getvalue_domain(arguments.event.getArg("value_domain_id")));		
		</cfscript>
	</cffunction>
	<cffunction name="getValueDomains" access="public" output="false" returntype="void">
		<cfset var obj = application.beanFactory.getBean("value_domainService") />		
		<cfset arguments.event.setArg("valueDomains", obj.getvalue_domains()) />
	</cffunction>
	<cffunction name="setValueDomain" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var theDataObject = createObject("component", "META.model.value_domain.value_domain").init();							
				var obj = application.beanFactory.getBean("value_domainService");
				var arr_Valid = "";
				var success = false;
				
				theDataObject.setValue_Domain_ID(arguments.event.getArg("value_domain_id"));
				theDataObject.setValue_Domain_Name(arguments.event.getArg("value_domain_name"));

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
					try {
						success = obj.savevalue_domain(theDataObject);						
						// get the data element	id (mostly needed when creating a new one)
						theID = getValueDomainIDByName(arguments.event.getArg("value_domain_name"));	
						
						if (arguments.event.getArg("recordAction") eq "enter") {		// set the val dom to edit mode and send the user over to add more data...								
							arguments.event.setArg("value_domain_id", theID);
							announceEvent("editValueDomain", arguments.event.getArgs());
						}																
					} catch(any e) {
						arguments.event.setArg("message", e.message);
						announceEvent("setValueDomainFail", arguments.event.getArgs());
					} // end try				
				}	// end ArrayLen...		
			</cfscript>	
	</cffunction>
	<cffunction name="getValueDomainIDByName" access="private" returntype="string">
		<cfargument name="theName" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="theQuery" datasource="#application.dsn#">
	 			SELECT Value_Domain_ID AS theID
	 			  FROM Value_Domain
	 			 WHERE Value_Domain_Name = '#arguments.theName#'
	 		</cfquery>
	 		<cfif theQuery.recordcount gt 0>
				<cfset retVal = theQuery.theID />	
			</cfif>
		
		<cfreturn retVal />
	</cffunction>
	<cffunction name="deleteValueDomain" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("value_domainService");	
				var i = 0;
				
				// get the 'dependent objects'...
				var perm_val_obj = application.beanFactory.getBean("permissible_valueService");	
				
				// ...and their respective id's
				var permVals = perm_val_obj.getpermissible_values(value_domain_id=arguments.event.getArg("value_domain_id"));
				
				try {
					// first, we have to delete the 'dependent objects' to avoid constraint violations...
					for(i=1; i LTE ArrayLen(permVals); i=i+1) 
					{
						perm_val_obj.deletepermissible_value(value_domain_id=arguments.event.getArg("value_domain_id"), permissible_value_code=permVals[i].getPermissible_Value_Code());
					}
				
					// ...then we delete the 'base object'
					obj.deletevalue_domain(arguments.event.getArg("value_domain_id"));
					
					announceEvent("setValueDomainSuccess");
				} catch(any e) {
					arguments.event.setArg("message", "The value domain wasn't deleted.");
					announceEvent("setValueDomainFail", arguments.event.getArgs());							
				}	
			</cfscript>
	</cffunction>
</cfcomponent>