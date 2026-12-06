<link href="./views/styles.css" type="text/css" rel="stylesheet">

<cfset theColspan="2" />
<cfset theReportEvent="processSearchDataElementsForRegStatusReport" />

<cfoutput>
	<table align="center" border="0">
		<tr class="header"><td colspan="#theColspan#" align="center">Search Data Elements:</td></tr>
		<cfmodule template="../display/inc_navStrip.cfm" context="#url.event#" theColspan="#theColspan#">
		<cfinclude template="./inc_searchCriteria.cfm" />		
	</table>
</cfoutput>