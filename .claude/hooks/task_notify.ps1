# Stop 훅: Claude의 답변이 끝나면 소리를 내고 데스크톱 알림을 띄운다.
Add-Type -AssemblyName System.Windows.Forms, System.Drawing

[System.Media.SystemSounds]::Asterisk.Play()

$icon = New-Object System.Windows.Forms.NotifyIcon
$icon.Icon = [System.Drawing.SystemIcons]::Information
$icon.Visible = $true
$icon.ShowBalloonTip(5000, 'Claude Code', '작업이 완료되었습니다.', 'Info')

# 프로세스가 바로 끝나면 알림이 사라지므로 잠시 기다린다.
Start-Sleep -Seconds 5
$icon.Dispose()
