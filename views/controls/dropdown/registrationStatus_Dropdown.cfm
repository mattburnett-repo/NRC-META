<cfset theArray = arguments.event.getArg('rSr') />

<cfif not isDefined("theSelectName")>
	<cfset theSelectName = "Registration_Status_CODE" />
</cfif>

<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="#theSelectName#" #theOnChange#>
		<option value="">--</option> 
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getRegistration_Status_CODE() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getRegistration_Status_CODE()#" #isSelected#>#theArray[i].getRegistration_Status_Name()#</option>
		</cfloop>
	</select>
</cfoutput>