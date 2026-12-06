<cfset theForm = arguments.event.getArg("rSr") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Registration Status Ref</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/registrationStatusRefScripts.cfm" />
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Edit Registration Status Ref: #theForm.getRegistration_Status_CODE()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEditRegistrationStatusRef" method="post">
					<tr>
						<td class="required">Code</td>
						<td>#theForm.getRegistration_Status_CODE()#</td>
					</tr>
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Registration_Status_Name" onBlur="setRegistrationStatusRefName(this.value)" value="#theForm.getRegistration_Status_Name()#" /></td>
					</tr>	
					<tr>
						<td class="required">Active Flag</td>
						<td>
							<input type="radio" name="Active_FLG" value="A" onChange="setRegistrationStatusRefActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "A">checked="true"</cfif>>Active</input>
							<input type="radio" name="Active_FLG" value="I" onChange="setRegistrationStatusRefActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "I">checked="true"</cfif>>Inactive</input>
						</td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>