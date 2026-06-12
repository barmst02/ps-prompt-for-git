function prompt {
	$base = "PS "
	$path = "$($executionContext.SessionState.Path.CurrentLocation)"
	$userPrompt = "$('>' * ($nestedPromptLevel + 1)) "

	Write-Host "`n$base" -NoNewLine

	$gitBranch = & git branch --show-current 2> $null

	if ($gitBranch) {
		Write-Host $path -NoNewLine
		Write-Host " ($gitBranch)" -ForegroundColor Blue
	}
	else {
		Write-Host $path 
	}
	return $userPrompt
}

if (!(test-path $profile)) {
	copy-item	$PSCommandPath $profile
}
