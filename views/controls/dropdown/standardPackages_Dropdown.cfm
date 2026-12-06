<cfset theArray = arguments.event.getArg('sP') />

<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="standards_package_id" #theOnChange#>
		<option value="">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getStandards_Package_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getStandards_Package_ID()#" #isSelected#>#theArray[i].getStandards_Package_ID()#</option>
		</cfloop>
	</select>
</cfoutput>