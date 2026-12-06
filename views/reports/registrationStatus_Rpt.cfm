<cfset theArray = arguments.event.getArg('dEs') />
<cfset theColspan = "2" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Registration Status Report</title>
	</head>
		
	<table align="center" border="0">
		<tr class="reportHeader"><td colspan="#theColspan#">Registration Status Report</td></tr>
		<cfmodule template="../controls/display/inc_navStrip.cfm" context="#url.event#" theHeaderClass="reportColumnHeader" theColspan="#theColspan#">
		
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr>
				<td>Data Element Name:</td>
				<td>#theArray[i].getData_Element_Name()#</td>
			</tr>
			<tr>
				<td>Data Element Registration Status:</td>
				<td>#theArray[i].getCurrent_Registration_Status_CODE()#</td>
			</tr>
			<!--- <tr>
				<td>Data Element Registration Status Comment:</td>
				<td>#theArray[i].Registration_Status.Status_Comment_TEXT#</td>
			</tr> --->
			<tr>
				<td>Person ID:</td>
				<td>#theArray[i].Data_Steward.getPerson_ID()#</td>
			</tr>
			<tr>
				<td>Person Name:</td>
				<td>#theArray[i].Data_Steward.getPerson_First_Name()#&nbsp;#theArray[i].Data_Steward.getPerson_Middle_Initial()#.&nbsp;#theArray[i].Data_Steward.getPerson_Last_Name()#</td>
			</tr>
			<tr>
				<td>Organization Name:</td>
				<td> #theArray[i].Organization.getOrg_Name()#</td>
			</tr>
			<tr class="reportColumnHeader">
				<td colspan="#theColspan#">&nbsp;</td>
			</tr>			
		</cfloop>		
	</table>
</cfoutput>