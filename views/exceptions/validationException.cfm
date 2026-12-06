<cfoutput>
	an error occurred during validation: <i>#arguments.event.getArg('message')#</i><br><br>
	here's all of the available diagnostic information:
</cfoutput>
<br /><br>
<cfdump var="#arguments.event.getArgs()#">