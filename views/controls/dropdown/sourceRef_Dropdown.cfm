<cfset theArray = arguments.event.getArg('sR') />

<cfif not isDefined("theSelectName")>
	<cfset theSelectName = "Source_CODE" />
</cfif>

<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="#theSelectName#" #theOnChange#>
		<option value="">--</option> 
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getSource_Code() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getSource_Code()#" #isSelected#>#theArray[i].getSource_Name()#</option>
		</cfloop>
	</select>
</cfoutput>