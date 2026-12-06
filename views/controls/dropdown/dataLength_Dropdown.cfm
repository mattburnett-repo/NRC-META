<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfif not isDefined("theSelectName")>
	<cfset theSelectName = "data_element_data_length" />
</cfif>

<cfoutput>
	<select name="#theSelectName#" #theOnChange#>
		<option value="">--</option>	
		<cfloop index="i" from="1" to="255">
			<cfif isDefined("theID") AND i eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>	
			<option value="#i#" #isSelected#>#i#</option>
		</cfloop>
	</select>
</cfoutput>