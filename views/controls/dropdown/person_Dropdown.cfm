<cfset theArray = arguments.event.getArg('persons') />

<cfoutput>
	<select name="Person_ID">
		<option value="0">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getPerson_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getPerson_ID()#" #isSelected#>#theArray[i].getPerson_First_Name()# #theArray[i].getPerson_Middle_Initial()# #theArray[i].getPerson_Last_Name()#</option>
		</cfloop>
	</select>
</cfoutput>