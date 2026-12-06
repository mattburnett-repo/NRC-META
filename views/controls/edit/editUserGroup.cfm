<cfset theForm = arguments.event.getArg("uG") />
<cfset thePrivs = arguments.event.getArg("priv") />
<cfset theUsers = arguments.event.getArg("mUs") />

<cfset theColspan = "4" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit User Group</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/userGroupScripts.cfm" />			
		</head>
		<body onload="loadUserGroup(#theForm.getUSER_GROUP_ID()#)">
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Edit User Group: #theForm.getUser_Group_Desc()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=editUserGroup" method="post">
					<cfset theID = theForm.getUser_Group_ID() />
					<tr><td colspan="#theColspan#"><hr></td></tr>	
					<tr>
						<td colspan="#theColspan#" align="center">
							Edit User Group Other Than#Repeatstring('&nbsp;', 5)#
							<cfset autoChange = "true" />
							<cfinclude template="../dropdown/userGroup_dropdown.cfm">
						</td>
					</tr>	
				</form>	
				<tr><td colspan="#theColspan#"><hr></td></tr>	
				<form name="f2" action="index.cfm?event=processEditUserGroup" method="post">					
					<tr>
						<td colspan="4">
							<table align="center" border="0">
								<tr>
									<td>Code</td>
									<td>#Repeatstring('&nbsp;', 8)#<strong>#theForm.getUser_Group_Code()#</strong></td>
								</tr>
								<tr>
									<td>Description</td>
									<td>#Repeatstring('&nbsp;', 8)#<input type="text" name="User_Group_Desc" value="#theForm.getUser_Group_Desc()#" onBlur="javascript:setGroupName(this.value)"/></td>
								</tr>
								<tr>
									<td>Active Flag</td>
									<td>
										#Repeatstring('&nbsp;', 8)#
										<input type="radio" name="Active_FLG" value="A" onClick="javascript:setActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "A">checked="true"</cfif>>Active</input>
										<input type="radio" name="Active_FLG" value="I" onClick="javascript:setActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "I">checked="true"</cfif>>Inactive</input>
									</td>
								</tr>							
							</table>
						</td>
					</tr>
				</form>
				<tr><td colspan="#theColspan#"><hr></td></tr>
				<tr valign="top">
					<td>
						<table class="assocTable">
							<tr class="attributeHeader">
								<td>All Privileges</td>
								<td>Assigned Privileges</td>									
							</tr>			
							<tr valign="top">
								<td>							
									<cfloop index="i" from="1" to="#ArrayLen(thePrivs)#">
										<a href="javascript: assignPrivToGroup(#thePrivs[i].getPrivilege_ID()#, #theForm.getUser_Group_ID()#)">#thePrivs[i].getPrivilege_Desc()#</a><br>
									</cfloop>							
								</td>
								<td>
									<span id="assignedPrivs"/>
								</td>
							</tr>		
						</table>	
					</td>
					<td>		
						<table class="assocTable">	
							<tr class="attributeHeader">							
								<td>All META Users</td>
								<td>Assigned META Users</td>
							</tr>
							<tr valign="top">	
								<td>
									<cfloop index="i" from="1" to="#ArrayLen(theUsers)#">
										<a href="javascript: assignUserToGroup(#theUsers[i].getUser_ID()#, #theForm.getUser_Group_ID()#)">#theUsers[i].getUser_Login_Name()# <br>
									</cfloop>	
								</td>
								<td>
									<span id="assignedUsers"/>
								</td>
							</tr>					
						</table>
					</td>				
				</tr>
			</table>
		</body>
	</html>
</cfoutput>