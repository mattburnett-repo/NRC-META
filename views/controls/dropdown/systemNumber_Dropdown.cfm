<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="system_number" #theOnChange#>
		<option value="">--</option>	
		<cfloop index="theSystemNumber" list="200,300,302">
			<cfif isDefined("theID") AND theSystemNumber eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>	
			<option value="#theSystemNumber#" #isSelected#>#theSystemNumber#</option>
		</cfloop>
	</select>
</cfoutput>