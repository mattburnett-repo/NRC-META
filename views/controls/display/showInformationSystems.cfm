<cfset theColspan="8" />
<cfset theArray = arguments.event.getArg('iSs') />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Information Systems</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Information Systems</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<!--- <td>ID</td> --->
			<td>Name</td>
			<td>System Number</td>
			<td>Description</td>
			<td>Source Code</td>
			<td>Information System</td>
			<td>NRC System FLG</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<td>#theArray[i].getInformation_System_ID()#</td>
				<td>#theArray[i].getSystem_Name()#</td>
				<td>#theArray[i].getSystem_Number()#</td>
				<td>#theArray[i].getSystem_Descr()#</td>
				<td>#theArray[i].getSource_CODE()#</td>
				<td>#theArray[i].getNRC_System_FLG()#</td>
				
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editInformationSystem&Information_System_ID=#theArray[i].getInformation_System_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteInformationSystem&Information_System_ID=#theArray[i].getInformation_System_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>