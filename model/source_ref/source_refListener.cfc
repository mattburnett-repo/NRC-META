<cfcomponent name="source_refListener" displayname="source_refListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getSourceRef" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">			
		
		<cfscript>
			var obj = application.beanFactory.getBean("source_refService");	
			arguments.event.setArg("sR",obj.getsource_ref(arguments.event.getArg("source_code")));	
		</cfscript>	

	</cffunction>
	<cffunction name="getSourceRefs" access="public" output="false" returntype="void">	
		<cfset var obj = application.beanFactory.getBean("source_refService") />
		
		<cfset arguments.event.setArg("sR", obj.getsource_refs()) />
	</cffunction>
	<cffunction name="getSourceRefsForDropdown" access="public" output="false" returntype="void">		
		<cfquery name="theQuery" datasource="#application.dsn#">
			SELECT Source_CODE AS theCodes
				FROM Source_REF
			 WHERE Active_FLG = 'A'
		</cfquery>					
		
		<cfset arguments.event.setArg("sR", getRecordsByCodes(ValueList(theQuery.theCodes))) />	
	</cffunction>	
	<cffunction name="setSourceRef" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var theDataObject = createObject("component","META.model.source_ref.source_ref").init();
				var obj = application.beanFactory.getBean("source_refService");
				var arr_Valid = "";
				var success = false;

				theDataObject.setSource_CODE(arguments.event.getArg("source_code"));
				theDataObject.setSource_Name(arguments.event.getArg("source_name"));	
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
								
				arr_Valid = theDataObject.validate();
								
				if(ArrayLen(arr_Valid) gt 0) { // validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 // execute
					success = obj.savesource_ref(theDataObject);
				
					if (success) {
						announceEvent("setSourceRefSuccess");
					} else {
						arguments.event.setArg("message", "The source ref wasn't added to the database");
						announceEvent("setSourceRefFail", arguments.event.getArgs());
					}
				}
			</cfscript>	
	</cffunction>
	<cffunction name="deleteSourceRef" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("source_RefService");				
				var success = false;				
				
				success = obj.deletesource_ref(arguments.event.getArg("source_code"));
					
				if (success) {
					announceEvent("setSourceRefSuccess");
				} else {
					arguments.event.setArg("message", "The source ref wasn't deleted.");
					announceEvent("setSourceRefFail", arguments.event.getArgs());
				}				
			</cfscript>
	</cffunction>
	<cffunction name="getRecordsByCodes" access="private" output="false" returntype="array">
		<cfargument name="theCodes" type="string" required="true">
			<cfset var obj = application.beanFactory.getBean("source_refService") />					
			<cfset var arrObjects = arrayNew(1) />
			<cfset var i = 0 />
			
			<cfloop index="i" list="#arguments.theCodes#">	
				<cfset arrayAppend(arrObjects, obj.getsource_ref("#i#")) />
			</cfloop> 	
	
		<cfreturn arrObjects /> 
	</cffunction>
</cfcomponent>