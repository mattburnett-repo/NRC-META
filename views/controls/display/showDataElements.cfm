<cfset theArray = arguments.event.getArg('dEs') />
<cfset theColspan = "12" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Data Elements</title>
	</head>

	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Data Elements</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<!--- <td>ID</td> --->
			<td>Name</td>
			<td>Definition</td>			
			
			<td>Entity</td>
			<td>Current Registration Status</td>
			<td>Information System</td>
			<td>System of Record</td>
			<td>Data Steward</td>
			
			<!--- <td>Standard Package Flag</td>
			<td>Derived Flag</td>
			<td>Target Flag</td>
			<td>Baseline Flag</td> --->
			
			<td>Originating Source Code</td>
			<td>Authoritative Source Code</td>
			<td>Standard Package ID</td>
			
			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">	
			<tr valign="top">
				<!--- <td>#theArray[i].getData_Element_ID()#</td> --->
				<td>#theArray[i].getData_Element_Name()#</td>
				<td>#theArray[i].getData_Element_Definition()#</td>				
				
				<td>#theArray[i].Entity.getEntity_Name()#</td>
				<cfset theFontColor = "black" /> <!--- the idea here is that at some point we'll count all the codes and change the color when > 1 --->
				<td><font color="#theFontColor#">#theArray[i].getCurrent_Registration_Status_CODE()#</font></td>				
				<td>#theArray[i].Information_System.getSystem_Name()#</td>
				<td>#theArray[i].getSystem_of_Record_Information_System_ID()#</td>
				<td>#theArray[i].Data_Steward.getPerson_Last_Name()#</td>
				
				<!--- <td>#theArray[i].getStandards_Package_FLG()#</td>
				<td>#theArray[i].getDerived_FLG()#</td>
				<td>#theArray[i].getTarget_FLG()#</td>
				<td>#theArray[i].getBaseline_FLG()#</td> --->
				
				<td>#theArray[i].getOriginating_Source_CODE()#</td>
				<td>#theArray[i].getAuthoritative_Data_Source_CODE()#</td>
				<td>#theArray[i].Standards_Package.getStandards_Package_ID()#</td>
				
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editDataElement&Data_Element_ID=#theArray[i].getData_Element_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteDataElement&Data_Element_ID=#theArray[i].getData_Element_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>
