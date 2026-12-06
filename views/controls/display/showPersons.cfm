<cfset theArray = arguments.event.getArg('persons') />
<cfset theColspan="9" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Persons</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Persons</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<!--- <td>ID</td> --->
			<td>First Name</td>
			<td>Middle Initial</td>
			<td>Last Name</td>
			<td>Current Org</td>
			<td>Phone Number</td>
			<td>Level</td>
			<td>Type</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<!--- <td>#theArray[i].getPerson_ID()#</td> --->
				<td>#theArray[i].getPerson_First_Name()#</td>
				<td>#theArray[i].getPerson_Middle_Initial()#</td>
				<td>#theArray[i].getPerson_Last_Name()#</td>
				<td>#theArray[i].Organization.getOrg_Name()#</td>
				<td>#theArray[i].getPhone_Number()#</td>
				<td>#theArray[i].getPerson_Level()#</td>
				
				<td>#theArray[i].personTypeRef.getPerson_Type_Name()#</td>
				
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editPerson&Person_ID=#theArray[i].getPerson_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deletePerson&Person_ID=#theArray[i].getPerson_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>