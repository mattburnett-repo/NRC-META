<cfcomponent name="information_systemListener" displayname="information_systemListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getInformationSystem" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfset var obj = application.beanFactory.getBean("information_systemService") />
			
			<cfset arguments.event.setArg("iS", obj.getInformation_System(arguments.event.getArg("information_system_id"))) />
	</cffunction>
	<cffunction name="getInformationSystems" access="public" output="false" returntype="void">	
		<cfset var obj = application.beanFactory.getBean("information_systemService") />
		
		<cfset arguments.event.setArg("iSs", obj.getInformation_Systems()) />
	</cffunction>
	<cffunction name="setInformationSystem" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
			<cfscript>
				var theDataObject = createObject("component","META.model.information_system.information_system").init();
				var obj = application.beanFactory.getBean("information_systemService");
				var arr_Valid = ArrayNew(1);

				theDataObject.setInformation_System_ID(arguments.event.getArg("information_system_id")); 
				theDataObject.setSystem_Name(arguments.event.getArg("system_name"));
				theDataObject.setSystem_Number(arguments.event.getArg("system_number"));
				theDataObject.setSystem_Descr(arguments.event.getArg("system_descr"));
				theDataObject.setSource_Code(arguments.event.getArg("source_code"));
		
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
				
				if(ArrayLen(arr_Valid) gt 0) { // validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 // execute
					try {
						obj.saveinformation_system(theDataObject);	// save the primary/'base' object
						// get the id of the information system	(mostly useful when creating a new one)
						theID = getInformationSystemIDByName(arguments.event.getArg("system_name"));
						
						arguments.event.setArg("information_system_id", theID);
						announceEvent("editInformationSystem", arguments.event.getArgs());
					} catch(any e) {
						arguments.event.setArg("message", e.message);
						announceEvent("setInformationSystemFail", arguments.event.getArgs());						
					}	// end try/catch
				} // end if
			</cfscript>	
	</cffunction>
	<cffunction name="deleteInformationSystem" access="public" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("information_systemService");			
				var i = 0;
				
				// get the 'dependent objects'...
				var is_de_obj = application.beanFactory.getBean("information_system_data_elementService");	
				
				// ...and their respective id's
				var infoSyss = is_de_obj.getinformation_system_data_elements(information_system_id=arguments.event.getArg("information_system_id"));
				
				try {
					// first, we have to delete the 'dependent objects' to avoid constraint violations...
					for(i=1; i LTE ArrayLen(infoSyss); i=i+1) 
					{
						is_de_obj.deleteinformation_system_data_element(information_system_id=arguments.event.getArg("information_system_id"), data_element_id=infoSyss[i].getData_Element_ID());
					}
					
					// ...then we delete the 'base object'
					obj.deleteinformation_system(arguments.event.getArg("information_system_id"));
					
					announceEvent("setInformationSystemSuccess");
				} catch(any e) {
					arguments.event.setArg("message", "The information system wasn't deleted.");
					announceEvent("setInformationSystemFail", arguments.event.getArgs());							
				}	
			</cfscript>		
	</cffunction>
	<cffunction name="getInformationSystemIDByName" access="private" returntype="string">
		<cfargument name="theName" required="true">
			<cfset retVal = "0" />
			
	 		<cfquery name="theQuery" datasource="#application.dsn#">
	 			SELECT INFORMATION_SYSTEM_ID AS theID
	 			  FROM INFORMATION_SYSTEM
	 			 WHERE SYSTEM_NAME = '#arguments.theName#'
	 		</cfquery>
	 		<cfif theQuery.recordcount gt 0>
				<cfset retVal = theQuery.theID />	
			</cfif>
			
	 	<cfreturn retVal />	
	</cffunction>
</cfcomponent>