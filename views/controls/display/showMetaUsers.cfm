<cfset theArray = arguments.event.getArg('mUs') />
<cfset theColspan = "5" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Users</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse META Users</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<td>ID</td>
			<td>User Login Name</td>
			<td>Password</td>
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<td>#theArray[i].getUser_ID()#</td>
				<td>#theArray[i].getUser_Login_Name()#</td>
				<td>#theArray[i].getUser_Password()#</td>

				<td><a href="index.cfm?event=editMetaUser&User_ID=#theArray[i].getUser_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteMetaUser&User_ID=#theArray[i].getUser_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>