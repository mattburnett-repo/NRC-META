<cfset theArray = arguments.event.getArg('orgs') />
<cfset theColspan = "7" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Organizations</title>
	</head>
	
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#">Browse Organizations</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<!--- <td>ID</td> --->
			<td>Name</td>
			<td>Description</td>
			
			<td>Registration Authority Flag</td>			
			<td>Type</td>
			<td>Level</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<!--- <td>#theArray[i].getOrganization_ID()#</td> --->
				<td>#theArray[i].getOrg_Name()#</td>
				<td>#theArray[i].getOrg_Descr()#</td>
				
				<td align="center">#theArray[i].getRegistration_Authority_FLG()#</td>
				<td>#theArray[i].getOrg_Type()#</td>
				<td>#theArray[i].getOrg_Level()#</td>	
				
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editOrganization&Organization_ID=#theArray[i].getOrganization_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteOrganization&Organization_ID=#theArray[i].getOrganization_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>