<cfset theArray = arguments.event.getArg('valueDomains') />

<cfif isDefined("autoChange") and autoChange eq true>
	<cfset theOnChange = "onChange='javascript:this.form.submit();'" /> 
<cfelseif isDefined("autoChange") and autoChange eq "setValDomainID">
	<cfset theOnChange = "onChange='setDataElementValueDomainID(this.value);'" />	
<cfelseif isDefined("autoChange") and autoChange eq "permVal">
	<cfset theOnChange = "onChange='setPermissibleValueValueDomainID(this.value);'" />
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
			<cfif isDefined("theID") AND theArray[i].getValue_Domain_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			<option value="#theArray[i].getValue_Domain_ID()#" #isSelected#>#theArray[i].getValue_Domain_Name()#</option>
		</cfloop>
	</select>
</cfoutput>