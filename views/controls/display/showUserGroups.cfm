<cfset theArray = arguments.event.getArg('uGs') />
<cfset theColspan = "4" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse User Groups</title>
	</head>
		 
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse User Groups</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<!--- <td>ID</td> --->
			<td>Code</td>
			<td>Description</td>	
					
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td> --->
			
			<td colspan="2" align="center">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<!--- <td>#theArray[i].getUser_Group_ID()#</td> --->
				<td>#theArray[i].getUser_Group_Code()#</td>
				<td>#theArray[i].getUser_Group_Desc()#</td>	
							
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editUserGroup&User_Group_ID=#theArray[i].getUser_Group_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteUserGroup&User_Group_ID=#theArray[i].getUser_Group_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>