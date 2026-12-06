<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>			
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter Data Element</title>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Enter Data Element:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEnterDataElement" method="post">
					<input type="hidden" name="Data_Element_ID" value="0" />		<!--- need a dummy value to get through the 'set' method --->
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />
					
					<input type="hidden" name="orig_entity_id" value="0" />
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#">
					<tr valign="top">
						<td>
							<table>
								<tr>
									<td class="required">Name</td>
									<td><input type="text" name="Data_Element_Name" value="" /></td>
								</tr>
								<tr>
									<td class="required">Originating Source</td>
									<cfset theSelectName = "originating_source_code" />
									<td><cfinclude template="../dropdown/sourceRef_Dropdown.cfm" /></td>
								</tr>						
								<tr>
									<td class="required">Current Registration Status</td>
									<td>
										<cfset theSelectName="Current_Registration_Status_CODE">
										<cfinclude template="../dropdown/registrationStatus_Dropdown.cfm" />
									</td>
								</tr>
								<tr>
									<td class="required">Value Domain</td>
									<td>
										<cfset theSelectName="Value_Domain_ID">
										<cfinclude template="../dropdown/valueDomain_Dropdown.cfm" />
									</td>
								</tr>
							</table>						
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