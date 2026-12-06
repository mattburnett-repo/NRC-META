<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<title>#application.headTagTitle# -- Enter Value Domain</title>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Enter Value Domain:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEnterValueDomain" method="post">
					<input type="hidden" name="Value_Domain_ID" value="0" />
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#"><!---  --->
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Value_Domain_Name" size="50" value="" /></td>
					</tr>
					<tr>
						<td colspan="#theColspan#" align="center"><input type="submit" name="submit" value="Submit" /></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>