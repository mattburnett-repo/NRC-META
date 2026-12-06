<cfoutput>
		<script>
			//
			function loadUserGroup(theID)
			{
				getGroupPrivs(theID); 
				getGroupUsers(theID);
			}
			
			// PRIVILEGES
			function getGroupPrivs(groupID)
			{
				http('GET', '#Application.REMOTING_ROOT#/user_group_privilege/remote.cfc?method=getGroupAssignedPrivs&groupID=' + groupID, getAssignedPrivs);
			}
			function assignPrivToGroup(privID, groupID)
			{						
				http('GET', '#Application.REMOTING_ROOT#/user_group_privilege/remote.cfc?method=assignPrivToGroup&privID=' + privID + '&groupID=' + groupID, getAssignedPrivs);
			}		
			function removePrivFromGroup(privID, groupID)
			{
				http('GET', '#Application.REMOTING_ROOT#/user_group_privilege/remote.cfc?method=removePrivFromGroup&privID=' + privID + '&groupID=' + groupID, getAssignedPrivs);
			}	
			function getAssignedPrivs(result)
			{
				document.getElementById("assignedPrivs").innerHTML = "" // clear out any left-behinds		
				for(i=0; i < result.privilege_id.length; i++) {						
					document.getElementById("assignedPrivs").innerHTML += "<a href='javascript: removePrivFromGroup(" + result.privilege_id[i] + ", " + #theForm.getUSER_GROUP_ID()# + ")'>" + result.privilege_desc[i] + "</a><br>"				
				}					
			}
			
			// USERS	
			function getGroupUsers(groupID)
			{
				http('GET', '#Application.REMOTING_ROOT#/user_group_meta_user/remote.cfc?method=getGroupAssignedUsers&groupID=' + groupID, getAssignedUsers);
			}
			function assignUserToGroup(userID, groupID)
			{
				document.getElementById("assignedUsers").innerHTML = "" // clear out any left-behinds					
				http('GET', '#Application.REMOTING_ROOT#/user_group_meta_user/remote.cfc?method=assignUserToGroup&userID=' + userID+ '&groupID=' + groupID, getAssignedUsers);
			}	
			function removeUserFromGroup(userID, groupID)
			{
				http('GET', '#Application.REMOTING_ROOT#/user_group_meta_user/remote.cfc?method=removeUserFromGroup&userID=' + userID + '&groupID=' + groupID, getAssignedUsers);
			}	
			function getAssignedUsers(result)
			{					
				document.getElementById("assignedUsers").innerHTML = "" // clear out any left-behinds		
				for(i=0; i < result.user_id.length; i++) {						
					document.getElementById("assignedUsers").innerHTML += "<a href='javascript: removeUserFromGroup(" + result.user_id[i] + ", " + #theForm.getUSER_GROUP_ID()# + ")'>" + result.user_login_name[i] + "</a><br>"									 
				}					
			}
			
			// Active_FLG
			function setActiveFlag(theVal)
			{
				http('GET', '#Application.REMOTING_ROOT#/user_group/remote.cfc?method=setGroupActiveFlag&groupID=#theForm.getUSER_GROUP_ID()#&flagVal=' + theVal, noCallBack);
			}
			
			// Name
			function setGroupName(theVal)
			{
				http('GET', '#Application.REMOTING_ROOT#/user_group/remote.cfc?method=setGroupName&groupID=#theForm.getUSER_GROUP_ID()#&theName=' + theVal, noCallBack);
			}			
		</script>
</cfoutput>