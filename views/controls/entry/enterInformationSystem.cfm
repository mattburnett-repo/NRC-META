<cfset theColspan="2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter Information System</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Enter Information System:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEnterInformationSystem" method="post">
					<input type="hidden" name="INFORMATION_SYSTEM_ID" value="0" />
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#">
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="System_Name" value="" /></td>
					</tr>
					<tr>
						<td class="required">System Number</td>
						<td><input type="text" name="System_Number" value="" /></td>
					</tr>	
					<tr>
						<td class="required">Description</td>
						<td><input type="text" name="System_Descr" value="" /></td>
					</tr>
					<tr>
						<td class="required">Source</td>
						<td><cfinclude template="../dropdown/sourceRef_Dropdown.cfm" /></td>
					</tr>
					<!--- <tr>
						<td class="required">Is NRC System</td>
						<td>
							<input type="radio" name="NRC_System_FLG" value="T" />Yes
							<input type="radio" name="NRC_System_FLG" value="F" checked />No
						</td>
					</tr>	 --->
					<tr>
						<td colspan="#theColspan#" align="center"><input type="submit" name="submit" value="Submit" /></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>