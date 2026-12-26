# aiCodeGame

Godot 4.5 小游戏：控制角色移动，躲避不断从屏幕上方落下的陨石。成功躲过一颗得 10 分，被陨石砸到即游戏结束，按 `R` 重新开始。

## 运行

用 Godot 4.5 打开 `project.godot`，按 F5 运行。

已配置 Windows 导出预设（`export_presets.cfg`）；导出的 `aiCodeGame.exe` / `aiCodeGame.pck` 属于构建产物，未纳入版本库，需要时可在 Godot 中重新导出。

## 操作

- 方向键：移动（输入动作 `move_left` / `move_right` / `move_up` / `move_down`）
- `R`：游戏结束后重新开始

## 结构

| 文件 | 说明 |
|---|---|
| `main.gd` / `Main.tscn` | 主场景：生成计时器、计分与结束判定 |
| `meteor.gd` / `Meteor.tscn` | 陨石：匀速下落，越过屏幕底部后发出 `escaped` 信号 |
| `player.gd` | 玩家移动（CharacterBody2D） |
| `addons/breakpoint_mcp/` | 开发期用的调试插件（不影响游戏运行） |
