<cfset theArray = arguments.event.getArg('uGs') />

<cfif isDefined("autoChange") and autoChange eq true>
	<cfset theOnChange = "onChange='javascript:this.form.submit();'" /> 
<cfelse>
	<cfset theOnChange = "" />
</cfif>

<cfoutput>
	<select name="USER_GROUP_ID" #theOnChange#>
		<option value="0">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getUser_Group_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getUser_Group_ID()#" #isSelected#>#theArray[i].getUser_Group_DESC()#</option>
		</cfloop>
	</select>
</cfoutput>