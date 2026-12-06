<cfset theForm = arguments.event.getArg("sR") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Source Ref</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/sourceRefScripts.cfm" />
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#" align="center">Edit Source Ref: #theForm.getSource_CODE()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<form name="f1" action="index.cfm?event=processEditSourceRef" method="post">
					<tr>
						<td class="required">Code</td>
						<td><strong>#theForm.getSource_CODE()#</strong></td>
					</tr>
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Source_Name" onBlur="setSourceRefName(this.value)"  value="#theForm.getSource_Name()#" /></td>
					</tr>	
					<tr>
						<td class="required">Active Flag</td>
						<td>
							<input type="radio" name="Active_FLG" value="A" onChange="setSourceRefActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "A">checked="true"</cfif>>Active</input>
							<input type="radio" name="Active_FLG" value="I" onChange="setSourceRefActiveFlag(this.value)" <cfif theForm.getActive_FLG() eq "I">checked="true"</cfif>>Inactive</input>
						</td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>