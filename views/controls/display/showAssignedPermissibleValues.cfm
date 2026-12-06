<cfset theArray = arguments.event.getArg('assignedPermissibleValues') />
<cfset theColspan = "6" />

<cfif isDefined("theForm")>
	<cfset theSectionHeader = "Permissible Values Assigned to #theForm.getValue_Domain_Name()#" />
<cfelse>
	<cfset theSectionHeader = "Assigned Permissible Values" />
</cfif>

<cfoutput>
	<tr valign="top">
		<td colspan="2" align="center">
			<table align="center" border="0" class="assocTable">
				<tr class="header">
					<td colspan="#theColspan#" align="center">#theSectionHeader#</td>
				</tr>
				<tr class="attributeHeader">
					<td>Value</td>
					<td>Value Meaning Description</td>
					<td>Begin Date</td>
					<td>End Date</td>	
					<td colspan="2">Actions</td>
				</tr>	
				<cfloop index="i" from="1" to="#ArrayLen(theArray)#">	
					<tr valign="top">
						<td>#theArray[i].getPermissible_Value_CODE()#</td>	
						<td>#theArray[i].getValue_Meaning_Descr()#</td>
						<td>#DateFormat(theArray[i].getPermissible_Value_Begin_DT(), "MMM-DD-YYYY")#</td>				
						<td>#DateFormat(theArray[i].getPermissible_Value_End_DT(), "MMM-DD-YYYY")#</td>
						
						<td><a href="index.cfm?event=editPermissibleValue&Permissible_Value_CODE=#theArray[i].getPermissible_Value_CODE()#&Value_Domain_ID=#theForm.getValue_Domain_ID()#">Edit<a/></td>
						<td><a href="index.cfm?event=removePermissibleValueFromValueDomain&Permissible_Value_CODE=#theArray[i].getPermissible_Value_CODE()#&Value_Domain_ID=#theForm.getValue_Domain_ID()#">Delete<a/></td>
					</tr>		
				</cfloop>					
			</table>
		</td>
	</tr>	
</cfoutput>		