<cfcomponent name="person_typeRefListener" displayname="person_typeRefListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getPersonTypeRef" access="public" output="false" returntype="void">	
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("person_type_refService");			
			arguments.event.setArg("pT", obj.getperson_type_Ref(arguments.event.getArg("person_type_code")));	
		</cfscript>

	</cffunction>
	<cffunction name="getPersonTypeRefs" access="public" output="false" returntype="void">	
		<cfset var obj = application.beanFactory.getBean("person_type_refService") />
		
		<cfset arguments.event.setArg("pTr", obj.getperson_type_Refs()) />	
	</cffunction>
	<cffunction name="getPersonTypeRefsForDropdown" access="public" output="false" returntype="void">		
		<cfquery name="theQuery" datasource="#application.dsn#">
			SELECT Person_Type_CODE AS theCodes
				FROM PERSON_TYPE_REF
			 WHERE Active_FLG = 'A'
		</cfquery>					
		
		<cfset arguments.event.setArg("pTr", getRecordsByCodes(ValueList(theQuery.theCodes))) />	
	</cffunction>
	<cffunction name="setPersonTypeRef" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var theDataObject = createObject("component","META.model.person_type_ref.person_type_ref").init();
				var obj = application.beanFactory.getBean("person_type_refService");
				var success = false;
		
				theDataObject.setPerson_Type_CODE(arguments.event.getArg("person_type_code"));
				theDataObject.setPerson_Type_Name(arguments.event.getArg("person_type_name"));	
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
								
				success = obj.saveperson_type_ref(theDataObject);
				
				if (success) {
					announceEvent("setPersonTypeRefSuccess");
				} else {
					arguments.event.setArg("message", "The person type ref wasn't added to the database");
					announceEvent("setPersonTypeRefFail", arguments.event.getArgs());
				}
			</cfscript>	
	</cffunction>
	<cffunction name="deletePersonTypeRef" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("person_type_refService");				
				var success = false;				
				
				success = obj.deleteperson_type_ref(arguments.event.getArg("person_type_code"));
					
				if (success) {
					announceEvent("setPersonTypeRefSuccess");
				} else {
					arguments.event.setArg("message", "The person type ref wasn't deleted.");
					announceEvent("setPersonTypeRefFail", arguments.event.getArgs());
				}				
			</cfscript>
	</cffunction>
	<cffunction name="getRecordsByCodes" access="private" output="false" returntype="array">
		<cfargument name="theCodes" type="string" required="true">
			<cfset var obj = application.beanFactory.getBean("person_type_refService") />					
			<cfset var arrObjects = arrayNew(1) />
			<cfset var i = 0 />
			
			<cfloop index="i" list="#arguments.theCodes#">	
				<cfset arrayAppend(arrObjects, obj.getperson_type_ref("#i#")) />
			</cfloop> 	
	
		<cfreturn arrObjects /> 
	</cffunction>
</cfcomponent>