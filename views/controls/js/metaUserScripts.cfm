<cfoutput>
	<script>
		function setPassword(pswd)
		{
			http('GET', '#Application.REMOTING_ROOT#/meta_user/remote.cfc?method=setPassword&userID=#theForm.getUser_ID()#&password=' + pswd);
		}
		
		function assignGroupToUser(groupID)
		{
			http('GET', '#Application.REMOTING_ROOT#/user_group_meta_user/remote.cfc?method=assignGroupToUser&userID=#theForm.getUser_ID()#&groupID=' + groupID, getAssignedGroups);
		}	
						
		function getMetaUserUserGroups(userID)
		{
			http('GET', '#Application.REMOTING_ROOT#/user_group_meta_user/remote.cfc?method=getUserAssignedGroups&userID=' + userID, getAssignedGroups);
		}
		function getAssignedGroups(result)
		{
			document.getElementById("assignedGroups").innerHTML = "" // clear out any left-behinds		
			for(i=0; i < result.user_group_id.length; i++) {						
				document.getElementById("assignedGroups").innerHTML += "<a href='javascript: removeGroupFromUser(#theForm.getUser_ID()#, " + result.user_group_id[i] + ")'>" + result.user_group_desc[i] + "</a><br>"
			}					
		}
		function removeGroupFromUser(userID, groupID)
		{
			http('GET', '#Application.REMOTING_ROOT#/user_group_meta_user/remote.cfc?method=removeGroupFromUser&userID=' + userID + '&groupID=' + groupID, getAssignedGroups);
		}				
	</script>
</cfoutput>