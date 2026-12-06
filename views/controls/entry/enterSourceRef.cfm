<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter Source Ref</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Enter Source Ref:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
			
				<form name="f1" action="index.cfm?event=processEnterSourceRef" method="post">
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					<tr>
						<td class="required">Code</td>
						<td><input type="text" name="source_code" value="" size="2" maxlength="2" /></td>
					</tr>
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="source_name" value="" /></td>
					</tr>	
					<tr>
						<td class="required">Active Flag</td>
						<td>
							<input type="radio" name="Active_FLG" value="A">Active</input>
							<input type="radio" name="Active_FLG" value="I" checked>Inactive</input>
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