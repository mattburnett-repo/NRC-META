<cfcomponent name="registration_status_refListener" displayname="registration_status_refListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getRegistrationStatusRef" access="public" output="false" returntype="void">		
		<cfargument name="event" type="MachII.framework.Event" required="true">		
		
		<cfscript>
			var obj = application.beanFactory.getBean("registration_status_refService");		
			arguments.event.setArg("rSr", obj.getregistration_status_ref(arguments.event.getArg("registration_status_code")));			
		</cfscript>			
	</cffunction>
	<cffunction name="getRegistrationStatusRefs" access="public" output="false" returntype="void">		
		<cfset var obj = application.beanFactory.getBean("registration_status_refService") />
		
		<cfset arguments.event.setArg("rSr", obj.getregistration_status_refs()) />	
	</cffunction>
	<cffunction name="getRegistrationStatusRefsForDropdown" access="public" output="false" returntype="void">		
		<cfquery name="theQuery" datasource="#application.dsn#">
			SELECT Registration_Status_CODE AS theCodes
				FROM Registration_Status_Ref
			 WHERE Active_FLG = 'A'
		</cfquery>					
		
		<cfset arguments.event.setArg("rSr", getRecordsByCodes(ValueList(theQuery.theCodes))) />	
	</cffunction>
	<cffunction name="setRegistrationStatusRef" access="public" output="false" returntype="void">	
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var theDataObject = createObject("component","META.model.registration_status_ref.registration_status_ref").init();
				var obj = application.beanFactory.getBean("registration_status_refService");
				var success = false;
		
				theDataObject.setRegistration_Status_CODE(arguments.event.getArg("registration_status_code"));
				theDataObject.setRegistration_Status_Name(arguments.event.getArg("registration_status_name"));	
				theDataObject.setActive_FLG(arguments.event.getArg("active_flg"));
				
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
								
				success = obj.saveregistration_status_ref(theDataObject);
				
				if (success) {
					announceEvent("setRegistrationStatusRefSuccess");
				} else {
					arguments.event.setArg("message", "The registration status ref wasn't added to the database");
					announceEvent("setRegistrationStatusRefFail", arguments.event.getArgs());
				}
			</cfscript>	
	</cffunction>
	<cffunction name="deleteRegistrationStatusRef" access="public" output="false" returntype="void">		
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("registration_status_refService");				
				var success = false;				
				
				success = obj.deleteregistration_status_ref(arguments.event.getArg("registration_status_code"));
					
				if (success) {
					announceEvent("setRegistrationStatusRefSuccess");
				} else {
					arguments.event.setArg("message", "The registration status ref wasn't deleted.");
					announceEvent("setRegistrationStatusRefFail", arguments.event.getArgs());
				}				
			</cfscript>
	</cffunction>
	<cffunction name="getRecordsByCodes" access="private" output="false" returntype="array">
		<cfargument name="theCodes" type="string" required="true">
			<cfset var obj = application.beanFactory.getBean("registration_status_refService") />					
			<cfset var arrObjects = arrayNew(1) />
			<cfset var i = 0 />
			
			<cfloop index="i" list="#arguments.theCodes#">	
				<cfset arrayAppend(arrObjects, obj.getregistration_status_ref("#i#")) />
			</cfloop> 	
	
		<cfreturn arrObjects /> 
	</cffunction>
</cfcomponent>