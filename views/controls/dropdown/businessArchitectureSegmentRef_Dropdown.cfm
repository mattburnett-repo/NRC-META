<cfset theArray = arguments.event.getArg('bASfS') />

<cfoutput>
	<select name="Business_Architecture_Segment_CODE">
		<option value="0">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getBusiness_Architecture_Segment_CODE() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getBusiness_Architecture_Segment_CODE()#" #isSelected#>#theArray[i].getBusiness_Architecture_Segment_Name()#</option>
		</cfloop>
	</select>
</cfoutput>