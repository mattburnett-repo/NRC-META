<cfcomponent name="organizationListener" displayname="organizationListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getOrganization" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("organizationService");			
			arguments.event.setArg("org", obj.getOrganization(arguments.event.getArg("organization_id")));
		</cfscript>			
	</cffunction>
	<cffunction name="getOrganizations" access="public" output="false" returntype="void">	
		<cfset var obj = application.beanFactory.getBean("organizationService") />

		<cfset arguments.event.setArg("orgs", obj.getOrganizations()) />
	</cffunction>
	<cffunction name="setOrganization" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfscript>
				var theDataObject = createObject("component","META.model.organization.organization").init();
				var obj = application.beanFactory.getBean("organizationService");
				var arr_Valid = ArrayNew(1);
				var theID = 0;

				theDataObject.setOrganization_ID(arguments.event.getArg("organization_id")); 
				theDataObject.setOrg_Name(arguments.event.getArg("org_name"));
				theDataObject.setOrg_Descr(arguments.event.getArg("org_descr"));
				theDataObject.setRegistration_Authority_FLG(arguments.event.getArg("registration_authority_flg"));
		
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
				
				if(ArrayLen(arr_Valid) gt 0) { 						// validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 						// execute
					try {
						obj.saveorganization(theDataObject);	// save the primary/'base' object
						// get the org	id (mostly needed when creating a new one)
						theID = getOrganizationIDByName(arguments.event.getArg("org_name"));
						
						arguments.event.setArg("organization_id", theID);
						announceEvent("editOrganization", arguments.event.getArgs());	
					} catch(any e) {
						arguments.event.setArg("message", e.message);
						announceEvent("setOrganizationFail", arguments.event.getArgs());
					}	// end try/catch
				}	// end if
			</cfscript>	
	</cffunction>
	<cffunction name="deleteOrganization" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("organizationService");				
				var success = false;				
				
				success = obj.deleteorganization(arguments.event.getArg("organization_id"));
					
				if (success) {
					announceEvent("setOrganizationSuccess");
				} else {
					arguments.event.setArg("message", "The organization wasn't deleted.");
					announceEvent("setOrganizationFail", arguments.event.getArgs());
				}				
			</cfscript>
	</cffunction>
	<cffunction name="getOrganizationIDByName" access="private" returntype="string">
		<cfargument name="theName" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="theQuery" datasource="#application.dsn#">
	 			SELECT Organization_ID AS theID
	 			  FROM Organization
	 			 WHERE Org_Name = '#arguments.theName#'
	 		</cfquery>
	 		<cfif theQuery.recordcount gt 0>
				<cfset retVal = theQuery.theID />	
			</cfif>
			
	 	<cfreturn retVal />	
	</cffunction>
</cfcomponent>