<cfset theForm = arguments.event.getArg("valueDomain") />
<cfset theColspan = "4" />

<cfoutput>
	<html>
		<head>
			<link href="./views/styles.css" type="text/css" rel="stylesheet">
			<title>#application.headTagTitle# -- Edit Value Domain</title>
			<script type='text/javascript' src='/META/plugins/ajax.jsmxengine.js'></script>
			<cfinclude template="../js/valueDomainScripts.cfm" />
		</head>
		<body>
			<table align="center" border="0">
				<tr class="header"><td colspan="#theColspan#">Edit Value Domain: #theForm.getValue_Domain_Name()#</td></tr>
				<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
				<form name="f2" action="index.cfm?event=processEditValueDomain" method="post">										
					<tr>
						<td class="required">Name</td>
						<td><input type="text" name="Value_Domain_Name" value="#theForm.getValue_Domain_Name()#" size="50" onBlur="setValueDomainName(this.value)" /></td>
					</tr>		
					<tr>
						<td>Description</td>
						<td><input type="text" name="Value_Domain_Descr" value="#theForm.getValue_Domain_Descr()#" size="50" onBlur="setValueDomainDescription(this.value)" /></td>
					</tr>	
					<tr>
						<cfset theID = #theForm.getSource_CODE()#>
						<cfset theOnChange="onChange=setValueDomainSourceCode(this.value)" />
						<cfset theSelectName = "source_code" />
						<td>Source:</td>
						<td><cfinclude template="../dropdown/sourceRef_Dropdown.cfm"></td>
					</tr>	
					<tr>
						<td>Datatype</td>
						<td>
							<cfset theOnChange="onChange=setValueDomainDatatype(this.value)" />
							<cfset theID="#theForm.getValue_Domain_Datatype()#" />
							<cfset theSelectName = "value_domain_datatype" />
							<cfinclude template="../dropdown/dataType_Dropdown.cfm" />
						</td>						
					</tr>
					<tr>
						<td>Data Length</td>
						<td>
							<cfset theOnChange="onChange=setValueDomainDataLength(this.value)" />
							<cfset theID="#theForm.getValue_Domain_Data_Length()#" />
							<cfset theSelectName = "value_domain_datatype" />
							<cfinclude template="../dropdown/dataLength_Dropdown.cfm" />							
						</td>
					</tr>
					<tr>
						<td>Unit of Measure Name</td>
						<td><input type="text" name="Value_Domain_Unit_of_Measure_Name" value="#theForm.getValue_Domain_Unit_of_Measure_Name()#" size="20" maxlength="20" onBlur="setValueDomainUnitOfMeasureName(this.value)" /></td>
					</tr>
					<tr>
						<td>Format</td>
						<td><input type="text" name="Value_Domain_Format" value="#theForm.getValue_Domain_Format()#" onBlur="setValueDomainFormat(this.value)" /></td>
					</tr>
				</form>	
				<!--- PERMISSIBLE VALUE ENTRY/ASSIGNMENT --->
				<tr><td colspan="#theColspan#"><hr></td></tr>				
				<form name="f3" action="index.cfm?event=assignPermissibleValueToValueDomain" method="post" onSubmit="return valForm(this)">
					<input type="hidden" name="value_domain_id" value="#theForm.getValue_Domain_ID()#" /> 
					<input type="hidden" name="recordAction" value="assignPermVal" />
					<tr>
						<td colspan="#theColspan#" align="center">
							<table class="assocTable">								
								<tr class="header"><th colspan="2" align="center">Assign <a href="index.cfm?event=showPermissibleValues">Permissible Value</a> to #theForm.getValue_Domain_Name()#</th></tr>
								<tr>
									<td class="required">Permissible Value</td>
									<td><input type="text" name="permissible_value_code" value="" /></td>	
								</tr>
								<tr>
									<td class="required">Value Meaning Description</td>
									<td><input type="text" name="value_meaning_descr" value="" /></td>						
								</tr>
								<tr>
									<td>Begin Date</td>
									<td><cf_ct_date_input name="permissible_value_begin_dt" btn_src="/META/views/controls/edit/calendar.gif"></td>
								</tr>
								<tr>					
									<td>End Date</td>
									<td><cf_ct_date_input name="permissible_value_end_dt" btn_src="/META/views/controls/edit/calendar.gif"></td>
								</tr>
								<tr>					
									<td colspan="2" align="center"><input type="submit" name="assign" value="Assign to #theForm.getValue_Domain_Name()#" /></td>
								</tr>														
							</table>						
						</td>
					</tr>
				</form>			
						
				<!--- ASSIGNED PERMISSIBLE VALUES STUFF HERE --->	
				<tr><td colspan="#theColspan#"><hr></td></tr>					
				<cfinclude template="../display/showAssignedPermissibleValues.cfm" />		
			</table>
		</body>
	</html>
</cfoutput>