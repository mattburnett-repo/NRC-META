<!--- this comes from the listener --->
<cfset theArray = arguments.event.getArg('sP') />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Standards Packages</title>
	</head>
		
	<table align="center" border="0">
		<tr class="columnHeader">
			<!--- <td>ID</td> --->
			<td>Document Version</td>
			<td>Comment</td>
			<td>Notes</td>
			<td>EARB Review Flag</td>
			<td>Data Steward Review Flag</td>
			<td>Project Manager Review Flag</td>
			<td>Data Architect Review Flag</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<td>#theArray[i].getStandards_Package_ID()#</td>
				<td>#theArray[i].getDocument_Version()#</td>
				<td>#theArray[i].getComment_TEXT()#</td>
				<td>#theArray[i].getNotes_TEXT()#</td>
				<td>#theArray[i].getEARB_Review_FLG()#</td>
				<td>#theArray[i].getData_Steward_Review_FLG()#</td>
				<td>#theArray[i].getProject_Manager_Review_FLG()#</td>
				<td>#theArray[i].getData_Architect_Review_FLG()#</td>
		
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editStandardsPackage&Standards_Package_ID=#theArray[i].getStandards_Package_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteStandardsPackage&Standards_Package_ID=#theArray[i].getStandards_Package_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>