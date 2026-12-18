# task_notify

Claude Code의 답변이 끝나면 알림음을 내고 데스크톱 알림을 띄우는 `Stop` 훅입니다. 코드는 [task_notify.ps1](.claude/hooks/task_notify.ps1)에 있습니다.

## 요구 사항

- Claude Code
- Windows 10 이상 (Windows PowerShell 사용, 추가 설치 없음)

## 설치

모든 프로젝트에 적용하는 방법입니다.

1. `task_notify.ps1`을 `~/.claude/hooks/` 폴더에 복사합니다.
2. `~/.claude/settings.json`에 아래 설정을 추가합니다. 파일이 이미 있으면 덮어쓰지 말고 `hooks` 항목만 합칩니다.

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "powershell -NoProfile -ExecutionPolicy Bypass -File \"$HOME/.claude/hooks/task_notify.ps1\"",
            "async": true
          }
        ]
      }
    ]
  }
}
```

## 동작 방식

- Claude가 답변을 마칠 때마다 실행됩니다.
- `async`로 실행하므로 알림이 떠 있는 동안에도 Claude Code를 바로 사용할 수 있습니다.
- 사용자가 직접 중단한 경우에는 `Stop` 훅이 실행되지 않습니다.
- 권한 확인을 기다리는 상황은 알리지 않습니다. 필요하면 같은 설정을 `Notification` 훅에도 추가합니다.

## 알림이 안 보일 때

- Windows 설정의 **시스템 > 알림 및 작업**에서 알림이 켜져 있는지 확인합니다.
- **집중 지원**이 켜져 있으면 알림이 표시되지 않을 수 있습니다.
