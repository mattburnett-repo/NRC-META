<cfset obj = application.beanFactory.getBean("data_elementService") />		
<cfset theArray = obj.getdata_elements() /> 	

<!--- 
	args:
		theColumnList (a list of the actual column names)
		the actual array
--->

<cfset l_columns = "data_element_id,data_element_name" />
<cfset theQuery = QueryNew(l_columns) />

<cfloop index="i" from="1" to="#ArrayLen(theArray)#">
	<cfset QueryAddRow(theQuery) />
	<cfloop index="theKey" list="#l_columns#">
		<cfset theMethodName = "theArray[i].get" & theKey & "()" />
		<cfset QuerySetCell(theQuery, theKey, #Evaluate(theMethodName)#) />
	</cfloop>
</cfloop>

<cfdump var="#theQuery#" />