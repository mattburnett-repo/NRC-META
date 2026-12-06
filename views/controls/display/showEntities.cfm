<cfset theArray = arguments.event.getArg('entities') />
<cfset theColspan = "6" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Entities</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Entities</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<!--- <td>ID</td> --->
			<td>Name</td>						
			<td>Description</td>
			<td>Information System</td>
			<td>Originating Source Code</td>
			<!--- <td>Business Architecture Segment</td> --->
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr valign="top">
				<!--- <td>#theArray[i].getEntity_ID()#</td> --->
				<td>#theArray[i].getEntity_Name()#</td>							
				<td>#theArray[i].getEntity_Descr()#</td>
				
				<td>#theArray[i].InformationSystem.getSystem_Name()#</td>
				<td>#theArray[i].getOriginating_Source_Code()#</td>
				<!--- <td><a href="javascript: alert('(TBD) Show a popup list of all of the assigned BAS\'s for this entity?')" title="This will show a popup list of all of the assigned BAS's for this entity.">TBD</a></td> --->
				
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editEntity&ENTITY_ID=#theArray[i].getEntity_ID()#&Information_SYSTEM_ID=#theArray[i].getInformation_SYSTEM_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteEntity&ENTITY_ID=#theArray[i].getEntity_ID()#&Information_SYSTEM_ID=#theArray[i].getInformation_SYSTEM_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>