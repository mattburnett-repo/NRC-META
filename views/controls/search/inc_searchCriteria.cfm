<cfoutput>
	<tr class="assocTable">
		<td colspan="#theColspan#">
			<table>
				<form name="f1" action="index.cfm?event=#theReportEvent#" method="post">
					<tr>
						<td>Data Element Name (partial allowed)</td>
						<td><input type="text" name="Data_Element_Name" value="" /></td>
					</tr>
					<tr>
						<td>Owning Entity Name (partial allowed)</td>
						<td><input type="text" name="Entity_Name" value="" /></td>
					</tr>
					<tr>
						<td>System Name (partial allowed)</td>
						<td><input type="text" name="Nrc_System_Name" value="" /></td>
					</tr>
					<tr> 
						<td>Organization</td>
						<td>
							<cfset theSelectName = "organization_id" />
							<cfinclude template="../dropdown/organization_Dropdown.cfm">
						</td>
					</tr>
					<tr>
						<td>Registration Status</td>
						<td>
							<cfset theSelectName = "registration_status_code" />
							<cfinclude template="../dropdown/registrationStatus_Dropdown.cfm">
						</td>
					</tr>
					<tr>
						<td colspan="2" align="center"><input type="submit" name="submit" value="Submit" /></td>
					</tr>	
				</form>
			</table>
		</td>
	</tr>	
</cfoutput>