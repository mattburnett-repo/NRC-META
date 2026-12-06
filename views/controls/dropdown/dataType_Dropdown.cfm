<cfset theArray = arguments.event.getArg('deDTs') />

<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="data_element_data_type" #theOnChange#>
		<option value="">--</option>	
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getData_Element_Data_Type_Code() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>	
			<option value="#theArray[i].getData_Element_Data_Type_Code()#" #isSelected#>#theArray[i].getData_Element_Data_Type_Descr()#</option>
		</cfloop>
	</select>
</cfoutput>