<cfcomponent name="meta_userListener" displayname="meta_userListener" output="false" extends="MachII.framework.listener">
	<!--- talk to Coldspring beanFactory and get all of the data element records. --->
	<!--- beanFactory is set in application.cfc's onApplicationStart() method --->
	<!--- VAR SCOPE EVERYTHING --->	
	<cffunction name="configure" access="public" output="false" returntype="void">
		<!--- do nothing for now --->
	</cffunction>
	<cffunction name="getMetaUser" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">	
		
		<cfscript>
			var obj = application.beanFactory.getBean("meta_userService");	
			var theMetaUserObj = createObject("component", "META.model.meta_user.meta_user").init();

			theMetaUserObj = obj.getmeta_user(arguments.event.getArg("user_id"));
	
			arguments.event.setArg("mU", theMetaUserObj);
		</cfscript>
	</cffunction>
	<cffunction name="getMetaUsers" access="public" output="false" returntype="void">	
		<cfset var obj = application.beanFactory.getBean("meta_userService") />
		
		<cfset arguments.event.setArg("mUs", obj.getmeta_users()) />		
	</cffunction>
	<cffunction name="setMetaUser" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var theMetaUser = createObject("component","META.model.meta_user.meta_user").init();				
				var obj = application.beanFactory.getBean("meta_userService");
				var obj_gateway = application.beanFactory.getBean("meta_userGateway");
				
				var arr_Valid = ArrayNew(1);
				
				theMetaUser.setUser_ID(arguments.event.getArg("user_id")); 
				theMetaUser.setUser_Login_Name(arguments.event.getArg("user_login_name"));
				theMetaUser.setUser_Password(arguments.event.getArg("user_password"));

				arr_Valid = theMetaUser.validate();
				
				if(ArrayLen(arr_Valid) gt 0) { // validate
					arguments.event.setArg("message", arr_valid[1].message);
					announceEvent("setValidationFail", arguments.event.getArgs());
				} else {											 // execute
					try {
						obj.savemeta_user(theMetaUser);
						theMetaUser = obj_gateway.getByAttributesQuery(user_login_name=arguments.event.getArg("user_login_name"));							
						
						arguments.event.setArg("user_id", theMetaUser.User_ID);
						announceEvent("editMetaUser", arguments.event.getArgs());		// move on to add more attribs in edit mode.		
					} catch(any e) {
						arguments.event.setArg("message", e.message);
						announceEvent("setMetaUserFail", arguments.event.getArgs());							
					} // end try/catch		
				}		// end validation
			</cfscript>	
	</cffunction>
	<cffunction name="getUserPrivileges" access="public" output="false" returntype="string">
		<cfargument name="userID" required="true">			
			<!--- return val is a string because the PermissionFilter doodad in Mach-II uses comma-delim list --->
			<cfset retVal = "" />
			
			<cfquery name="q1" datasource="#application.dsn#">
				SELECT c.privilege_entity_code + '_' + c.privilege_action as privilege
				FROM user_group_meta_user a, user_group_privilege b, privilege c
				WHERE c.privilege_id = b.privilege_id
				AND b.user_group_id = a.user_group_id
				AND meta_user_id = #arguments.userID#						
			</cfquery>
			
			<cfif q1.recordcount gt 0>
				<cfset retVal = ValueList(q1.privilege) />
			</cfif>
		<cfreturn retVal />
	</cffunction>	
	<cffunction name="deleteMetaUser" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("meta_userService");	
				var i = 0;		
	
				// get the 'dependent objects'...
				var user_group_meta_user_obj = application.beanFactory.getBean("user_group_meta_userService");	
				
				// ...and their respective id's
				var userGroupMetaUsers = user_group_meta_user_obj.getuser_group_meta_users(user_id=arguments.event.getArg("user_id"));				
				
				try
				{
					// first, we have to delete the 'dependent objects' to avoid constraint violations...
					for(i=1; i LTE ArrayLen(userGroupMetaUsers); i=i+1) 
					{
						user_group_meta_user_obj.deleteuser_group_meta_user(meta_user_id=arguments.event.getArg("user_id"), user_group_id=userGroupMetaUsers[i].getUser_group_ID());
					}
					
					// ...then we delete the 'base object'
					obj.deleteMeta_User(arguments.event.getArg("user_id"));
					
					announceEvent("setMetaUserSuccess");
				} catch(any e) {
					arguments.event.setArg("message", "The user wasn't deleted.");
					announceEvent("setMetaUserFail", arguments.event.getArgs());												
				} // end try										
			</cfscript>	
	</cffunction>
	<cffunction name="processLogin" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				var obj = application.beanFactory.getBean("meta_userGateway"); // use gateway to query by attributes.
				var theDataObj = createObject("component", "META.model.meta_user.meta_user").init(); 
				
				var arr_Valid = ArrayNew(1);
				
				theDataObj.setUser_ID(arguments.event.getArg("user_id"));
				theDataObj.setUser_Login_Name(arguments.event.getArg("user_login_name"));
				theDataObj.setUser_Password(arguments.event.getArg("user_password"));
							
				arr_Valid = theDataObj.validate();		
				
				if(ArrayLen(arr_Valid) gt 0) { // validate
					arguments.event.setArg("message", "Login unsuccessful. Please retry.");
					announceEvent("fail", arguments.event.getArgs());	
				} else {
					try {
						theDataObj = obj.getByAttributesQuery(user_login_name=arguments.event.getArg("user_login_name"), user_password=arguments.event.getArg("user_password"));					
						
						if (Len(theDataObj.user_id) AND Len(theDataObj.user_login_name) AND Len(theDataObj.user_password)) {
							User = StructNew(); 	
							User.user_id = theDataObj.user_id;
							User.user_login_name = theDataObj.user_login_name;
							User.user_password = theDataObj.user_password;
							User.privileges = getUserPrivileges(theDataObj.user_id);
							
							session.User = User;	
								
							arguments.event.setArg("message", "Login succeeded.");
							announceEvent("success", arguments.event.getArgs());
						} else {
							arguments.event.setArg("message", "Login unsuccessful. Please retry.");
							announceEvent("fail", arguments.event.getArgs());
						}
					} catch (any e) {
						// arguments.event.setArg("message", "asdf: " & e.message);
						arguments.event.setArg("message", "asdf: " & e.detail);
						announceEvent("fail", arguments.event.getArgs());
					}
				}
			</cfscript> 			
	</cffunction>
	<cffunction name="processLogout" access="public" output="false" returntype="void">
		<cfargument name="event" type="MachII.framework.Event" required="true">
			<cfscript>
				try {	
					StructDelete(session, "User");
					arguments.event.setArg("message", "Logout successful.");
					announceEvent("success", arguments.event.getArgs());
				} catch (any e) {
					arguments.event.setArg("message", e.message);
					announceEvent("fail", arguments.event.getArgs());
				}
			</cfscript>					
	</cffunction>
</cfcomponent>