<cfset theArray = arguments.event.getArg('mUs') />

<cfif not isDefined("theOnChange")>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="User_ID" #theOnChange#>
		<option value="0">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getUser_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getUser_ID()#" #isSelected#>#theArray[i].getUser_Login_Name()#</option>
		</cfloop>
	</select>
</cfoutput>