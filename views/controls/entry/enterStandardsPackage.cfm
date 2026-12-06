<cfset theColspan = "2" />

<html>
	<head>
		<title>#application.headTagTitle# -- Enter Standards Package</title>
		<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
	</head>
	<body>
		<table align="center" border="0">
			<tr class="header"><td colspan="#theColspan#">Enter Standards Package:</td></tr>
			<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
			
			<form name="f1" action="index.cfm?event=processEnterStandardsPackage" method="post">
				<input type="hidden" name="Standards_Package_ID" value="0" />
				<input type="hidden" name="recordAction" value="enter" />
				<input type="hidden" name="Enter_By" value="" />
				<input type="hidden" name="Enter_DT" value="" />
				<tr>
					<td>Document Version:</td>
					<td><input type="text" name="Document_Version" value="" /></td>
				</tr>
				<tr>
					<td>Comments:</td>
					<td><input type="text" name="Comment_TEXT" value="" /></td>
				</tr>
				<tr>
					<td>Notes:</td>
					<td><input type="text" name="Notes_TEXT" value="" /></td>
				</tr>
				<tr>
					<td>Is EARB Review:</td>
					<td>
						<input type="radio" name="EARB_Review_FLG" value="T" />Yes
						<input type="radio" name="EARB_Review_FLG" value="F" checked="true" />No
					</td>
				</tr>
				<tr>
					<td>Is Data Steward Review:</td>
					<td>
						<input type="radio" name="Data_Steward_Review_FLG" value="T" />Yes
						<input type="radio" name="Data_Steward_Review_FLG" value="F" checked="true" />No
					</td>
				</tr>
				<tr>
					<td>Is Project Manager Review:</td>
					<td>
						<input type="radio" name="Project_Manager_Review_FLG" value="T" />Yes
						<input type="radio" name="Project_Manager_Review_FLG" value="F" checked="true" />No
					</td>
				</tr>
				<tr>
					<td>Is Data Architect Review:</td>
					<td>
						<input type="radio" name="Data_Architect_Review_FLG" value="T" />Yes
						<input type="radio" name="Data_Architect_Review_FLG" value="F" checked="true" />No
					</td>
				</tr>
				<tr>
					<td colspan="2" align="center"><input type="submit" name="submit" value="Submit" /></td>
				</tr>
			</form>
		</table>
	</body>
</html>