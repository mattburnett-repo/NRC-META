<cfset theColspan = "2" />
<cfset theForm = arguments.event.getArg("pT") />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Person Type Ref</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/personTypeRefScripts.cfm" />
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Edit Person Type Ref: #theForm.getPerson_Type_CODE()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEditPersonTypeRef" method="post">
					<tr>
						<td>Code</td>
						<td><strong>#theForm.getPerson_Type_CODE()#</strong></td>
					</tr>
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Person_Type_Name" onBlur="setPersonTypeRefName(this.value)" value="#theForm.getPerson_Type_Name()#" /></td>
					</tr>	
					<tr>
						<td class="required">Active Flag</td>
						<td>
							<input type="radio" name="Active_FLG" value="A" onChange="setPersonTypeRefActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "A">checked="true"</cfif>>Active</input>
							<input type="radio" name="Active_FLG" value="I" onChange="setPersonTypeRefActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "I">checked="true"</cfif>>Inactive</input>
						</td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>