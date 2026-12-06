<cfset theArray = arguments.event.getArg('dEs') />

<cfif not isDefined("theOnChange") >	
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="Data_Element_ID" #theOnChange#>
		<option value="0">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getData_Element_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getData_Element_ID()#" #isSelected#>#theArray[i].getData_Element_Name()#</option>
		</cfloop>
	</select>
</cfoutput>