<cfset theForm = arguments.event.getArg("mU") />
<cfset theGroups = arguments.event.getArg("uGs") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Meta User</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/metaUserScripts.cfm" />
		</head>
		<body onLoad="getMetaUserUserGroups(#theForm.getUser_ID()#)">
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Edit META User: #theForm.getUser_Login_Name()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=editMetaUser" method="post">
					<cfset theID = theForm.getUser_ID() />
					<tr>
						<td>Select User Other Than</td>
						<td>
							<cfset theOnChange = "onChange='javascript:this.form.submit();'" />
							<cfinclude template="../dropdown/metaUser_dropdown.cfm">
						</td>
					</tr>	 
				</form>
				<tr><td colspan="#theColspan#"><hr></td></tr>	
				<form name="f2" action="index.cfm?event=processEditMetaUser" method="post">					
					<tr>
						<td colspan="#theColspan#">
							<table>
								<tr>
									<td align="left">Login Name</td>
									<td><strong>#theForm.getUser_Login_Name()#</strong></td>
								</tr>
								<tr>
									<td align="left">Password</td>
									<td><input type="text" name="User_Password" value="#theForm.getUser_Password()#" onBlur="setPassword(this.value)"/></td>							
								</tr>
							</table>
						</td>			
					</tr>
				</form>
						
				<tr>
					<td colspan="#theColspan#" align="center"><hr /></td>						
				</tr>
				<tr>
					<td colspan="#theColspan#" align="center">
						<table class="assocTable">
							<tr class="attributeHeader">
								<td>All Groups</td>
								<td>Assigned Groups</td>
							</tr>
							<tr valign="top">
								<td>							
									<cfloop index="i" from="1" to="#ArrayLen(theGroups)#">
										<a href="javascript: assignGroupToUser(#theGroups[i].getUSER_GROUP_ID()#)">#theGroups[i].getUser_Group_Desc()#</a><br>
									</cfloop>							
								</td>
								<td>
									<span id="assignedGroups"/>
								</td>		
							</tr>
						</table>					
					</td>				
				</tr>
			</table>
		</body>
	</html>
</cfoutput>