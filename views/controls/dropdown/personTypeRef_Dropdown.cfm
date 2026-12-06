<cfset theArray = arguments.event.getArg('pTr') />

<cfoutput>
	<select name="Person_Type_CODE">
		<option value="0">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getPerson_Type_CODE() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getPerson_Type_CODE()#" #isSelected#>#theArray[i].getPerson_Type_Name()#</option>
		</cfloop>
	</select>
</cfoutput>