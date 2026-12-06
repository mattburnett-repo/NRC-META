<cfset theArray = arguments.event.getArg('permissibleValues') />
<cfset theColspan = "7" />

<cfoutput>	
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Permissible Values</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Permissible Values</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<td>Code</td>	
			<td>Value Meaning Description</td>
			<td>Value Domain</td>		
			<td>Begin Date</td>			
			<td>End Date</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr valign="top">
				<td>#theArray[i].getPermissible_Value_Code()#</td>
				<td>#theArray[i].getValue_Meaning_Descr()#</td>
				<td>#theArray[i].Value_Domain.getValue_Domain_Name()#</td> 
				<td>#DateFormat(theArray[i].getPermissible_Value_Begin_DT(), "MMM-DD-YYYY")#</td>				
				<td>#DateFormat(theArray[i].getPermissible_Value_End_DT(), "MMM-DD-YYYY")#</td>
		
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->

				<td><a href="index.cfm?event=editPermissibleValue&Permissible_Value_Code=#theArray[i].getPermissible_Value_Code()#&value_domain_id=#theArray[i].getValue_Domain_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deletePermissibleValue&Permissible_Value_Code=#theArray[i].getPermissible_Value_Code()#&value_domain_id=#theArray[i].getValue_Domain_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>