<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter Person</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Enter Person:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEnterPerson" method="post">
					<input type="hidden" name="PERSON_ID" value="0" />
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#"><!---  --->
					<tr>
						<td class="required">First Name</td>
						<td><input type="text" name="Person_First_Name" value="" /></td>
					</tr>
					<tr>
						<td class="required">Last Name</td>
						<td><input type="text" name="Person_Last_Name" value="" /></td>
					</tr>
					<tr>
						<td class="required">Current Organization</td>
						<td><cfinclude template="../dropdown/organization_Dropdown.cfm"></td>
					</tr>
					<tr>
						<td colspan="#theColspan#" align="center"><input type="submit" name="submit" value="Submit" /></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>