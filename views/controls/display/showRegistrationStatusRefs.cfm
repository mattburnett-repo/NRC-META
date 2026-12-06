<cfset theColspan = "5" />
<cfset theArray = arguments.event.getArg('rSr') />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Registration Status Refs</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Registration Status Refs</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<td>Code</td>
			<td>Name</td>
			<td>Active</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<td>#theArray[i].getRegistration_Status_CODE()#</td>
				<td>#theArray[i].getRegistration_Status_Name()#</td>
			
				<cfif theArray[i].getActive_FLG() eq "I">
					<cfset theFontColor = "red" />
				<cfelse>
					<cfset theFontColor = "black" />
				</cfif>
				<td align="center"><font color="#theFontColor#">#theArray[i].getActive_FLG()#</font></td>
				
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editRegistrationStatusRef&Registration_Status_CODE=#theArray[i].getRegistration_Status_CODE()#">Edit<a/></td>
				<!--- <td><a href="index.cfm?event=deleteRegistrationStatusRef&Registration_Status_CODE=#theArray[i].getRegistration_Status_CODE()#">Delete<a/></td> --->
			</tr>
		</cfloop>		
	</table>
</cfoutput>