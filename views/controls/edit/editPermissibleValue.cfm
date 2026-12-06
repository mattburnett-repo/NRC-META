<cfset theForm = arguments.event.getArg("permissibleValue") />
<cfset theColspan = "4" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Permissible Value</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/permissibleValueScripts.cfm" />
		</head>
		<!--- <body onLoad="loadPermissibleValue()"> --->
		<body>
			<table align="center" border="0" class="assocTable">
				<tr class="header"><td colspan="#theColspan#">Edit Permissible Value: #theForm.getPermissible_Value_CODE()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">

				<form name="f1" action="index.cfm?event=processEditPermissibleValue" method="post">										
					<tr>
						<td>Code</td>
						<td><strong>#theForm.getPermissible_Value_Code()#</strong></td>
					</tr>	
					<tr>
						<td>Value Domain</td>	<!--- changing the value domain changes the "nature" of the permissible value. create a new one if the val dom needs to be different that what this one is. --->					
						<td>#theForm.Value_Domain.getValue_Domain_Name()#</td>
					</tr>						
					<tr>
						<td class="required">Value Meaning Description</td>
						<td><input type="text" name="Value_Meaning_Descr" value="#theForm.getValue_Meaning_Descr()#" onBlur="setValueMeaningDescription(this.value)" /></td>
					</tr>						
					<tr>
						<td>Begin Date</td> 	
						<td><cf_ct_date_input name="Permissible_Value_Begin_DT" value="#theForm.getPermissible_Value_Begin_DT()#" onChange="setPermissibleValueBeginDT(this.value)" btn_src="/META/views/controls/edit/calendar.gif"></td>
					</tr>
					<tr>
						<td>End Date</td>
						<td><cf_ct_date_input name="Permissible_Value_End_DT" value="#theForm.getPermissible_Value_End_DT()#" onChange="setPermissibleValueEndDT(this.value)" btn_src="/META/views/controls/edit/calendar.gif"></td>
					</tr>
				</form>
			</table>
		</body>
	</html>
</cfoutput>