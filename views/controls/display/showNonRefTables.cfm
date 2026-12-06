<cfset theColspan="2" />

<cfoutput>
	<head>
		<link href="./views/styles.css" type="text/css" rel="stylesheet">
		<title>#application.headTagTitle# -- Browse Non-Reference Tables</title>
	</head>
		
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Maintain Non-Ref Tables</td></tr>
		<cfmodule template="./inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">

		<tr>
			<td>
				<table class="assocTable">
					<tr class="columnHeader"><td>Organization</td></tr>
					<tr><td><a href="index.cfm?event=enterOrganization">Enter</a></td></tr>
					<tr><td><a href="index.cfm?event=showOrganizations">Browse</a></tr>
				</table>
			</td>
			<td>
				<table class="assocTable">
					<tr class="columnHeader"><td>Information System</td></tr>
					<tr><td><a href="index.cfm?event=enterInformationSystem">Enter</a></td></tr>
					<tr><td><a href="index.cfm?event=showInformationSystems">Browse</a></tr>
				</table>
			</td>
		</tr>
	</table>
</cfoutput>