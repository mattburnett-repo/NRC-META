<cfif not isDefined("attributes.theColspan")>
	<cfset attributes.theColspan = "2" />
</cfif>

<tr valign="top">
	<td colspan="<cfoutput>#attributes.theColspan#</cfoutput>" class="columnHeader">
		All Fields Are Required
	</td>
</tr>