<cfset theArray = arguments.event.getArg('orgs') />

<cfif not isDefined("theSelectName")>
	<cfset theSelectName = "Organization_ID" />
</cfif>

<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="#theSelectName#" #theOnChange#>
		<option value="">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getOrganization_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getOrganization_ID()#" #isSelected#>#theArray[i].getOrg_Name()#</option>
		</cfloop>
	</select>
</cfoutput>