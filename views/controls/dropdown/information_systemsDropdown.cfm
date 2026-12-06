<cfset theArray = arguments.event.getArg('iSs') />

<cfif not isDefined("theSelectName")>
	<cfset theSelectName = "Information_System_ID" />
</cfif>

<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="#theSelectName#" #theOnChange#>
		<option value="">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getInformation_System_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getInformation_System_ID()#" #isSelected#>#theArray[i].getSystem_Name()#</option>
		</cfloop>
	</select>
</cfoutput>