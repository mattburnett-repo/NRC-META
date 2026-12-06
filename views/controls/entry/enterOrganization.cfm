<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter Organization</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Enter Organization:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEnterOrganization" method="post">
					<input type="hidden" name="ORGANIZATION_ID" value="0" />
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#">
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Org_Name" value="" /></td>
					</tr>
					<tr>
						<td class="required">Description</td>
						<td><input type="text" name="Org_Descr" value="" /></td>
					</tr>
					<tr>
						<td class="required">Is Registration Authority</td>
						<td>
							<input type="radio" name="Registration_Authority_FLG" value="T" />Yes
							<input type="radio" name="Registration_Authority_FLG" value="F" checked="true" />No
						</td>
					</tr>				
					<tr>
						<td colspan="#theColspan#" align="center"><input type="submit" name="submit" value="Submit" /></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>