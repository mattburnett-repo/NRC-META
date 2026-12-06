<cfset theArray = arguments.event.getArg('entities') />

<cfoutput>
	<select name="Entity_ID">
		<option value="0">--</option><!---  --->
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getEntity_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getEntity_ID()#" #isSelected#>#theArray[i].getEntity_Name()#</option>
		</cfloop>
	</select>
</cfoutput>