<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter META User</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Enter META User:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEnterMetaUser" method="post">
					<input type="hidden" name="User_ID" value="0" />
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#">
					<tr>
						<td class="required">Login Name</td>
						<td><input type="text" name="User_Login_Name" value="" /></td>
					</tr>
					<tr>
						<td class="required">Password</td>
						<td><input type="text" name="User_Password" value="" /></td>
					</tr>
					<tr>
						<td colspan="#theColspan#" align="center"><input type="submit" name="submit" value="Submit" /></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>