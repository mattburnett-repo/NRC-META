<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Enter Permissible Value</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Enter Permissible Value:</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">								
				
				<form name="f1" action="index.cfm?event=processEnterPermissibleValue" method="post">
					<input type="hidden" name="Data_Element_ID" value="0" />		<!--- need a dummy value to get through the 'set' method --->
					<input type="hidden" name="recordAction" value="enter" />
					<input type="hidden" name="Enter_By" value="" />
					<input type="hidden" name="Enter_DT" value="" />							
					
					<cfmodule template="../display/inc_requiredFieldHeader.cfm" theColspan="#theColspan#">			
					<tr>
						<td class="required">Code</td>
						<td><input type="text" name="Permissible_Value_Code" value=""/></td>
					</tr>	
					<tr>
						<td class="required">Value Meaning Description</td>
						<td><input type="text" name="Value_Meaning_Descr" value=""/></td>
					</tr>	
					<tr>
						<td class="required">Value Domain</td>
						<td>
							<cfinclude template="../dropdown/valueDomain_Dropdown.cfm" />						
						</td>
					</tr>	
					<tr>
						<td colspan="#theColspan#" align="center"><input type="submit" name="submit" value="Submit"/></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>