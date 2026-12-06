<cfset theArray = arguments.event.getArg('pDe') />

<cfset theDataElementService = application.beanFactory.getBean("data_elementService") />	
<cfset thePersonService = application.beanFactory.getBean("personService") />	

<cfset theDataElementObj =  createObject("component","META.model.data_element.data_element").init() />
<cfset thePersonObj =  createObject("component","META.model.person.person").init() />

<cfset theColspan = "4" />

<link href="./views/styles.css" type="text/css" rel="stylesheet">

<cfoutput>
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Browse Data Element/Data Steward Assignments</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr class="columnHeader">
			<td>Person (Data Steward)</td>
			<td>Data Element</td>

			<!--- <td>Date Entered</td>
			<td>Entered By</td>
			<td>Date Updated</td>
			<td>Updated By</td>  --->
			
			<td colspan="2">Actions</td>
		</tr>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfset thePersonObj = thePersonService.getPerson("#theArray[i].getPerson_ID()#") />
			<cfset theDataElementObj = theDataElementService.getData_Element("#theArray[i].getData_Element_ID()#") />
			
			<tr>
				<td>#thePersonObj.getPerson_First_Name()# #thePersonObj.getPerson_Middle_Initial()# #thePersonObj.getPerson_Last_Name()#</td>
				<td>#theDataElementObj.getData_Element_Name()#</td>
				
				<!--- <td>#theArray[i].getEnter_DT()#</td>
				<td>#theArray[i].getEnter_By()#</td>
				<td>#theArray[i].getUpdate_DT()#</td>
				<td>#theArray[i].getUpdate_By()#</td> --->
				
				<td><a href="index.cfm?event=editDataElementDataSteward&Person_ID=#theArray[i].getPerson_ID()#&Data_Element_ID=#theArray[i].getData_Element_ID()#">Edit<a/></td>
				<td><a href="index.cfm?event=deleteDataElementDataSteward&Person_ID=#theArray[i].getPerson_ID()#&Data_Element_ID=#theArray[i].getData_Element_ID()#">Delete<a/></td>
			</tr>
		</cfloop>		
	</table>
</cfoutput>