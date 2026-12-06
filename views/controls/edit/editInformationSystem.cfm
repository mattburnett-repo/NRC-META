<cfset theForm = arguments.event.getArg("iS") />
<cfset theColspan = "2" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Information System</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/infoSysScripts.cfm" />
		</head>
		<body onLoad="loadEditInformationSystem(#theForm.getINFORMATION_SYSTEM_ID()#)">
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Edit Information System: #theForm.getSystem_Name()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				
				<tr><td colspan="#theColspan#"><hr /></td></tr>
				<form name="f1" action="index.cfm?event=editInformationSystem" method="post">					
					<tr align="center">
						<td colspan="#theColspan#">
							<cfset theOnChange = "onChange=javascript:this.form.submit();">
							<cfset theSelectName = "information_system_id" />
							<cfset theID = #theForm.getInformation_System_ID()# />
							
							Edit Information System Other Than:&nbsp;							
							<cfinclude template="../dropdown/information_systemsDropdown.cfm">
						</td>
					</tr>
					<tr><td colspan="#theColspan#"><hr /></td></tr>
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="System_Name" value="#theForm.getSystem_Name()#" size="50" onBlur="setInfoSysName(this.value)" /></td>
					</tr>
					<tr>
						<td class="required">System Number</td>
						<td>
							<cfset theID = theForm.getSystem_Number() />
							<cfset theOnChange = "onChange=setInfoSysSystemNumber(this.value)" />
							<cfinclude template="../dropdown/systemNumber_Dropdown.cfm" />
						</td>
					</tr>	
					<tr>
						<td class="required">Description:</td>
						<td><input type="text" name="System_Descr" value="#theForm.getSystem_Descr()#" size="50" onBlur="setInfoSysDesc(this.value)" /></td>
					</tr>
					<tr>
						<cfset theID = theForm.getSource_CODE() />
						<cfset theSelectName = "source_code" />
						<cfset theOnChange = "onChange=setInfoSysSource(this.value)" />
						<td class="required">Source:</td>
						<td><cfinclude template="../dropdown/sourceRef_Dropdown.cfm" /></td>
					</tr>			
					<tr><td colspan="#theColspan#"><hr /></td></tr>		
					<tr>
						<td>Is NRC System</td>
						<td>
							<input type="radio" name="NRC_System_FLG" value="T" onChange="setNRCsystemFlag(this.value)" <cfif theForm.getNRC_System_FLG() eq "T">checked</cfif>/>Yes
							<input type="radio" name="NRC_System_FLG" value="F" onChange="setNRCsystemFlag(this.value)" <cfif theForm.getNRC_System_FLG() eq "F">checked</cfif>/>No
						</td>
					</tr>	
					<tr><td colspan="#theColspan#"><hr /></td></tr>					
					<tr valign="top">
						<td colspan="#theColspan#">
							<table align="center" class="assocTable">
								<tr>								
									<td align="center"><a href="index.cfm?event=showDataElements">Data Elements</a></td>
								</tr>
								<tr>
									<td>
										<table>
											<tr class="attributeHeader">
												<td>All</td>
												<td>Assigned</td>
											</tr>
											<tr valign="top">
												<td><span id="allDE" /></td>
												<td><span id="assignedDE"></td>
											</tr>	
										</table>
									</td>								
								</tr>
							</table>
						</td>
					</tr>								
				</form>
			</table>
		</body>
	</html>
</cfoutput>