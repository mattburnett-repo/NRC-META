<cfoutput>
	<script>
		function setSourceRefName(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/source_ref/remote.cfc?method=setSourceRefName&theCode=#theForm.getSource_CODE()#&theVal=' + theVal, noCallBack);
		}
		
		function setSourceRefActiveFlag(theVal)
		{			
			http('GET', '#Application.REMOTING_ROOT#/source_ref/remote.cfc?method=setSourceRefActiveFlag&theCode=#theForm.getSource_CODE()#&theVal=' + theVal, noCallBack);
		}
	</script>
</cfoutput>