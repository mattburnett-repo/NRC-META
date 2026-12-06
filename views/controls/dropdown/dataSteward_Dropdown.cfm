<cfset theArray = arguments.event.getArg('persons') />

<!--- set up individual person object --->
<cfset thePersonService = application.beanFactory.getBean("personService") />
<cfset thePersonObj = createObject("component","META.model.person.person").init() />

<cfoutput>
	<select name="Data_Steward_ID">
		<option value="0">--</option> <!--- --->
		<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
			<cfif isDefined("theID") AND theArray[i].getPerson_ID() eq theID>
				<cfset isSelected="selected" />
			<cfelse>
				<cfset isSelected="" />
			</cfif>
			
			<cfset thePersonObj = thePersonService.getPerson("#theArray[i].getPerson_ID()#") />
			<cfset theName = thePersonObj.getPerson_First_Name() & " " />
			<cfset theName = theName & thePersonObj.getPerson_Middle_Initial() & " " />
			<cfset theName = theName & thePersonObj.getPerson_Last_Name() />
			<option value="#theArray[i].getPerson_ID()#" #isSelected#>#theName#</option>
		</cfloop>
	</select>
</cfoutput>