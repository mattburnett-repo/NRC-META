<cfset theArray = arguments.event.getArg('dEs') />
<cfset theColspan = "2" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Data Elements Details Report</title>
	</head>
		
	<table align="center" border="0">
		<tr class="reportHeader"><td colspan="#theColspan#">Data Element Details Report</td></tr>
		<cfmodule template="../controls/display/inc_navStrip.cfm" context="#url.event#" theHeaderClass="reportColumnHeader" theColspan="#theColspan#">
		
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">	
			<tr>
				<td>Data Element Name:</td>
				<td>#theArray[i].getData_Element_Name()#</td>
			</tr>		
			<tr>
				<td>Entity Name:</td>
				<td>#theArray[i].Entity.getEntity_Name()#</td>
			</tr>			
			<tr>
				<td>Data Element Originating Source Code:</td>
				<td>#theArray[i].getOriginating_Source_Code()#</td>
			</tr>
			<tr>
				<td>Data Element Definition:</td>
				<td>#theArray[i].getData_Element_Definition()#</td>
			</tr>	
			<tr class="reportColumnHeader">
				<td colspan="#theColspan#">&nbsp;</td>
			</tr>				
			<!--- <tr>
				<td>System Name:</td>
				<td>#theArray[i].NRC_System.getSystem_Name()#</td>
			</tr>
			<tr>
				<td>Alias</td>
				<td>#theArray[i].getData_Element_Alias()#</td>
			</tr>
			<tr>
				<td>Concept</td>
				<td>#theArray[i].getData_Element_Concept()#</td>
			</tr>
			<tr>
				<td>Organization:</td>
				<td>#theArray[i].Organization.getOrg_Name()#</td>
			</tr> 
						<tr>
				<td>Concept</td>
				<td>#theArray[i].getData_Element_Concept()#</td>
			</tr>
			<tr>
				<td>Standard Package Flag</td>
				<td>#theArray[i].getStandards_Package_FLG()#</td>
			</tr>
			<tr>
				<td>Derived Flag</td>
				<td>#theArray[i].getDerived_FLG()#</td>
			</tr>
			<tr>
				<td>Target Flag</td>
				<td>#theArray[i].getTarget_FLG()#</td>
			</tr>
			<tr>
				<td>Baseline Flag</td>
				<td>#theArray[i].getBaseline_FLG()#</td>
			</tr>
			<tr>
				<td>Originating Source Code</td>
				<td>#theArray[i].getOriginating_Source_CODE()#</td>
			</tr>
			<tr>
				<td>Authoritative Source Code</td>
				<td>#theArray[i].getAuthoritative_Data_Source_CODE()#</td>
			</tr>
			<tr>
				<td>Standard Package ID</td>
				<td>#theArray[i].getStandards_Package_ID()#</td> 
			</tr>
			<tr>
				<td>Date Entered</td>
				<td>#theArray[i].getEnter_DT()#</td>
			</tr>
			<tr>
				<td>Entered By</td>
				<td>#theArray[i].getEnter_By()#</td>
			</tr>
			<tr>
				<td>Date Updated</td>
				<td>#theArray[i].getUpdate_DT()#</td>
			</tr>
			<tr>
				<td>Updated By</td> 
				<td>#theArray[i].getUpdate_By()#</td>
			</tr>
			--->	
			<!--- <tr><td colspan="#theColspan#">&nbsp;</tr> --->
		</cfloop>		
	</table>
</cfoutput>
