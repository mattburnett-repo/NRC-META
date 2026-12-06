<cfcomponent name="remote" extends="META.model.baseRemote">	
	<cffunction name="assignPrivToGroup" access="remote" returntype="query">
		<cfargument name="privID" required="yes">	
		<cfargument name="groupID" required="yes">	
		
		<cfscript>
			try {
				obj = application.beanFactory.getBean("user_group_privilegeService");
				theDataObject = createObject("component","META.model.user_group_privilege.user_group_privilege").init();
				
				theDataObject.setPrivilege_ID(Arguments.privID);
				theDataObject.setUser_Group_ID(Arguments.groupID);
				theDataObject.setEnter_DT(Now());
				theDataObject.setEnter_By(session.User.User_ID);
				theDataObject.setUpdate_DT(Now());
				theDataObject.setUpdate_By(session.User.User_ID);
				
				obj.saveuser_group_privilege(theDataObject);
			} catch(database e) {
				// odds are that they tried to make a duplicate assignment. do nothing and return the assigned privs
			}
			
			return getGroupAssignedPrivs(Arguments.groupID);
		</cfscript>
	</cffunction>
	
	<cffunction name="removePrivFromGroup" access="remote" returntype="query">
		<cfargument name="privID" required="yes">	
		<cfargument name="groupID" required="yes">	
		
		<cfscript>
			obj = application.beanFactory.getBean("user_group_privilegeService");
			obj.deleteuser_group_privilege(Arguments.privID,Arguments.groupID);
			
			return getGroupAssignedPrivs(Arguments.groupID);
		</cfscript>
	</cffunction>
	
	<cffunction name="getGroupAssignedPrivs" access="remote" returntype="query">
		<cfargument name="groupID" required="true" />			
			
			<cfquery name="q1" datasource="#Application.dsn#">
				SELECT isNull(privilege_id, 0) AS privilege_id, isNull(privilege_desc, ' ') AS privilege_desc
				FROM privilege
				WHERE privilege_id IN (#getPrivIdByGroupID(Arguments.groupID)#)
			</cfquery>
			
		<cfreturn q1 />
	</cffunction>
	
	<cffunction name="getPrivIdByGroupID" access="remote" returntype="string">
		<cfargument name="groupID" required="true" />					
			<cfquery name="q1" datasource="#Application.dsn#">
				SELECT isNull(privilege_id, 0) AS privilege_id 
				FROM user_group_privilege
				WHERE user_group_id = #arguments.groupID#
			</cfquery> 
			
			<cfif q1.recordcount eq 0>
				<cfreturn 0 />	
			<cfelse>
				<cfreturn ValueList(q1.privilege_id) />	
			</cfif>
		
	</cffunction>
</cfcomponent>