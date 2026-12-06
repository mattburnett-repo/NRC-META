<cfset theArray = arguments.event.getArg('permissibleValues') />

<cfif isDefined("autoChange") and autoChange eq true>
	<cfset theOnChange = "onChange='javascript:this.form.submit();'" /> 
<cfelse>
	<cfset theOnChange = "" />
</cfif>

<cfif not isDefined("theSelectName")>
	<cfset theSelectName = "value_domain_id" />
</cfif>

<cfoutput>
	<select name="#theSelectName#" #theOnChange#>
		<option value="0">--</option>
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getPermissible_Value_Code() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<!--- <option value="#theArray[i].getPermissible_Value_Code()#" #isSelected#>#theArray[i].getValue_Meaning_Descr()#</option> --->
			<option value="#theArray[i].getPermissible_Value_Code()#" #isSelected#>#theArray[i].getPermissible_Value_Code()#</option>
		</cfloop>
	</select>
</cfoutput>