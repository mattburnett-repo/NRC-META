<cfset theColspan = "5" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Ref Tables</title>
	</head>
		 
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Maintain Ref Tables</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		
		<tr>
			<td>
				<table class="assocTable">
					<tr class="columnHeader"><td>Person Type</td></tr>
					<tr><td><a href="index.cfm?event=enterPersonTypeRef">Enter</a></td></tr>
					<tr><td><a href="index.cfm?event=showPersonTypeRefs">Browse</a></tr>
				</table>			
			</td>
			<td>
				<table class="assocTable">
					<tr class="columnHeader"><td>Registration Status</td></tr>
					<tr><td><a href="index.cfm?event=enterRegistrationStatusRef">Enter</a></td></tr>
					<tr><td><a href="index.cfm?event=showRegistrationStatusRefs">Browse</a></tr>
				</table>
			</td>
			<td>
				<table class="assocTable">
					<tr class="columnHeader"><td>Source</td></tr>
					<tr><td><a href="index.cfm?event=enterSourceRef">Enter</a></td></tr>
					<tr><td><a href="index.cfm?event=showSourceRefs">Browse</a></tr>
				</table>
			</td>					
		</tr>
	</table>
</cfoutput>