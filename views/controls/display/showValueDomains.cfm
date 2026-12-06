<cfset theArray = arguments.event.getArg('valueDomains') />
<cfset theColspan = "9" />

<cfoutput>	
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Value Domains</title>
	</head>
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Value Domains</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<!--- <td>ID</td>	 --->
			<td>Name</td>
			<td>Source Code</td>
			<td>Description</td>
			
			<td>Datatype</td>			
			<td>Data Length</td>
			<td>Unit of Measure Name</td>
			<td>Format</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<tr valign="top">
				<!--- <td>#theArray[i].getValue_Domain_ID()#</td> --->
				<td>#theArray[i].getValue_Domain_Name()#</td>
				<td>#theArray[i].getSource_Code()#</td>				
				<td>#theArray[i].getValue_Domain_Descr()#</td>	
				
				<td>#theArray[i].getValue_Domain_Datatype()#</td>				
				<td>#theArray[i].getValue_Domain_Data_Length()#</td>
				<td>#theArray[i].getValue_Domain_Unit_of_Measure_Name()#</td>
				<td>#theArray[i].getValue_Domain_Format()#</td>
		
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editValueDomain&Value_Domain_ID=#theArray[i].getValue_Domain_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteValueDomain&Value_Domain_ID=#theArray[i].getValue_Domain_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>