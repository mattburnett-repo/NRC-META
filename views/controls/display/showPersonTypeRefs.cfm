<cfset theColspan="5" />
<cfset theArray = arguments.event.getArg('pTr') />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Person Type Refs</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Person Type Refs</td></tr>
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
				<td>#theArray[i].getPerson_Type_CODE()#</td>
				<td>#theArray[i].getPerson_Type_Name()#</td>				
				
				<cfif theArray[i].getActive_FLG() eq "I">
					<cfset theFontColor = "red" />
				<cfelse>	
					<cfset theFontColor = "black" />
				</cfif>
				<td align="center"><font color="#theFontColor#">#theArray[i].getActive_FLG()#</td>
		
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editPersonTypeRef&PERSON_TYPE_CODE=#theArray[i].getPERSON_TYPE_CODE()#">Edit<a/></td>
				<!--- <td><a href="index.cfm?event=deletePersonTypeRef&PERSON_TYPE_CODE=#theArray[i].getPERSON_TYPE_CODE()#">Delete<a/></td> --->
			</tr>
		</cfloop>		
	</table>
</cfoutput>