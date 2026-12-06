<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter Entity</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
		</head>
		<!--- <body onLoad="loadAllBAS()"> --->
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Enter Entity:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEnterEntity" method="post">
					<input type="hidden" name="ENTITY_ID" value="0" />
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#">
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Entity_Name" value="" /></td>
					</tr>
					<tr>
						<td class="required">Description</td>
						<td><input type="text" name="Entity_Descr" size="35" value="" /></td>
					</tr>
					<tr>						
						<td class="required">Originating Source</td>
						<td>
							<cfset theSelectName = "originating_source_code" />
							<cfinclude template="../dropdown/sourceRef_Dropdown.cfm" />
						</td>
					</tr>
					<!--- <tr>
						<td>Information System:</td>
						<td>
							<cfset theSelectName = "information_system_id" />
							<cfinclude template="../dropdown/information_systemsDropdown.cfm" />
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