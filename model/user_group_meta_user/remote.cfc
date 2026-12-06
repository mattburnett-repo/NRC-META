<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="assignUserToGroup" access="remote" returntype="query">
		<cfargument name="userID" required="yes">	
		<cfargument name="groupID" required="yes">	
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("user_group_meta_userService");
				theDataObject =  createObject("component","META.model.user_group_meta_user.user_group_meta_user").init();
				
				theDataObject.setmeta_user_id(Arguments.userID);
				theDataObject.setuser_group_id(Arguments.groupID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.saveuser_group_meta_user(theDataObject);
			} catch(database e) {
				// odds are that they tried to make a duplicate assignment. do nothing and return the assigned privs
			}
			
			return getGroupAssignedUsers(Arguments.groupID);
		</cfscript>
	</cffunction>

	<cffunction name="assignGroupToUser" access="remote" returntype="query">
		<cfargument name="groupID" required="yes">	
		<cfargument name="userID" required="yes">	
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("user_group_meta_userService");
				theDataObject =  createObject("component","META.model.user_group_meta_user.user_group_meta_user").init();
				
				theDataObject.setmeta_user_id(Arguments.userID);
				theDataObject.setuser_group_id(Arguments.groupID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.saveuser_group_meta_user(theDataObject);
			} catch(database e) {
				// odds are that they tried to make a duplicate assignment. do nothing and return the assigned privs
			}
			
			return getUserAssignedGroups(Arguments.userID);
		</cfscript>
	</cffunction>
		
	<cffunction name="removeUserFromGroup" access="remote" returntype="query">
		<cfargument name="userID" required="yes">	
		<cfargument name="groupID" required="yes">	
		
		<cfscript>
			obj = application.beanFactory.getBean("user_group_meta_userService");
			obj.deleteuser_group_meta_user(Arguments.userID,Arguments.groupID);
			
			return getGroupAssignedUsers(Arguments.groupID);
		</cfscript>
	</cffunction>
	
	<cffunction name="removeGroupFromUser" access="remote" returntype="query">
		<cfargument name="userID" required="yes">	
		<cfargument name="groupID" required="yes">	
		
		<cfscript>
			obj = application.beanFactory.getBean("user_group_meta_userService");
			obj.deleteuser_group_meta_user(Arguments.userID,Arguments.groupID);
			
			return getUserAssignedGroups(Arguments.userID);
		</cfscript>
	</cffunction>
	
	<cffunction name="getGroupAssignedUsers" access="remote" returntype="query">
		<cfargument name="groupID" required="true" />			
			<cfquery name="q1" datasource="#Application.dsn#">
				SELECT user_id, user_login_name
				FROM meta_user
				WHERE user_id IN (#getUserIdByGroupID(Arguments.groupID)#)
			</cfquery>
		<cfreturn q1 />
	</cffunction>
	<cffunction name="getUserAssignedGroups" access="remote" returntype="query">
		<cfargument name="userID" required="true" />			
			<cfquery name="q1" datasource="#Application.dsn#">
				SELECT user_group_id, user_group_desc
				FROM user_group
				WHERE user_group_id IN (#getGroupIdByUserID(Arguments.userID)#)
			</cfquery>
		<cfreturn q1 />
	</cffunction>
	<cffunction name="getUserIdByGroupID" access="remote" returntype="string">
		<cfargument name="groupID" required="true" />					
			<cfquery name="q1" datasource="#Application.dsn#">
				SELECT isNull(meta_user_id, 0) AS meta_user_id
				FROM user_group_meta_user
				WHERE user_group_id = #arguments.groupID#
			</cfquery> 
			
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />	
			<cfelse>
				<cfreturn ValueList(q1.meta_user_id) />	
			</cfif>
			
		<cfreturn q1 />
	</cffunction>
	<cffunction name="getGroupIdByUserID" access="remote" returntype="string">
		<cfargument name="userID" required="true" />					
			<cfquery name="q1" datasource="#Application.dsn#">
				SELECT isNull(user_group_id, 0) AS user_group_id
				FROM user_group_meta_user
				WHERE meta_user_id = #arguments.userID#
			</cfquery> 
			
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />	
			<cfelse>
				<cfreturn ValueList(q1.user_group_id) />	
			</cfif>
			
		<cfreturn q1 />
	</cffunction>
</cfcomponent>