<cfcomponent name="standards_packageListener" displayname="standards_packageListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getStandardsPackage" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("standards_packageService");			
			arguments.event.setArg("sP", obj.getstandards_package(arguments.event.getArg("standards_package_id")));		
		</cfscript>
	
	</cffunction>
	<cffunction name="getStandardsPackages" access="public" output="false" returntype="void">
		<cfset var obj = application.beanFactory.getBean("standards_packageService") />
		
		<cfset arguments.event.setArg("sP", obj.getstandards_packages()) />
	</cffunction>
	<cffunction name="setStandardsPackage" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">			
			<cfscript>
				var theDataObject = createObject("component", "META.model.standards_package.standards_package").init();
				var obj = application.beanFactory.getBean("standards_packageService");
				var arr_Valid = "";
				var success = false;
				
				theDataObject.setStandards_Package_ID(arguments.event.getArg("standards_package_id"));
				theDataObject.setDocument_Version(arguments.event.getArg("document_version"));
				theDataObject.setComment_TEXT(arguments.event.getArg("comment_text"));				
				theDataObject.setNotes_TEXT(arguments.event.getArg("notes_text"));

				theDataObject.setEARB_Review_FLG(arguments.event.getArg("earb_review_flg"));
				theDataObject.setData_Steward_Review_FLG(arguments.event.getArg("data_steward_review_flg"));
				theDataObject.setProject_Manager_Review_FLG(arguments.event.getArg("project_manager_review_flg"));
				theDataObject.setData_Architect_Review_FLG(arguments.event.getArg("data_architect_review_flg"));
				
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
					success = obj.savestandards_package(theDataObject);
					
					if (success) {
						announceEvent("setStandardsPackageSuccess");
					} else {
						arguments.event.setArg("message", "the standards package didn't save."); 
						announceEvent("setStandardsPackageFail", arguments.event.getArgs());
					}					
				}				
			</cfscript>	
	</cffunction>
	<cffunction name="deleteStandardsPackage" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("standards_packageService");				
				var success = false;				
				
				success = obj.deletestandards_package(arguments.event.getArg("standards_package_id"));
					
				if (success) {
					announceEvent("setStandardsPackageSuccess");
				} else {
					arguments.event.setArg("message", "The standards package wasn't deleted.");
					announceEvent("setStandardsPackageFail", arguments.event.getArgs());
				}				
			</cfscript>
	</cffunction>
</cfcomponent>