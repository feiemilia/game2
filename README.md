# 小小夢魔：生活理財冒險

[立即遊玩網頁版 →](https://feiemilia.github.io/game2/index.html)

一款原創 Godot 4 兒童生活理財冒險遊戲，採用使用者選定的「資源配置盤」玩法與「微光紙雕劇場」美術方向。目標年齡暫定 8–12 歲，尚待實際目標年齡試玩確認。

## 開始遊戲

雙擊 `Run_Game.bat`，或以 Godot 4.7.2 開啟 `project.godot`。標題畫面按 Enter 或點開始。

- 方向鍵或 A / D：移動；空白鍵、W 或 ↑：跳躍。
- 靠近互動站按 E，或點畫面上的挑戰提示。
- 互動配置時按 1–3 選格、Space 增加 20、Backspace 減少 20、Enter 檢查；也可點卡片上的 − / +。
- 按 H（或 E）看提示；理由階段按 1–3 作答。無倒數，可重新思考。

## 兩關玩法

1. **月光市集**：把 100 枚星幣分成每包 20 枚，先準備雨衣至少 20 枚、星星燈存款至少 40 枚，再選擇怎麼使用剩餘資源。需完成配置並說明理由才得到 KEY。
2. **星星果園**：把 100 枚資源分給蘋果、梨子與柚子樹；至少分給兩種樹，單一樹種最多 60 枚，再說明寒霜情境下分散風險的作用。分散可降低集中風險，但不保證獲利；通過後取得 KEY。

兩關顯示各自分數、總分和 KEY。合理配置得 40 分；理由答對可得最高 60 分，使用提示或先答錯會降低理由分。每關可收集三枚星星果實加分。結尾會顯示兩項學習目標的進度。這些分數只代表遊戲內表現，未經學生前後測驗證，不能視為學習成效證明。

## Web 字型

遊戲隨包附上 Noto Sans TC 動態字型，讓瀏覽器也能正確顯示繁體中文；授權依 SIL Open Font License 1.1 隨附於 ssets/fonts/OFL-1.1-Noto-Sans-TC.txt。

## Blender 主角模型

- [Blender 場景](/blender/dream_sprite.blend)
- [GLB 匯出](/blender/dream_sprite.glb)
- [建模腳本](/blender/create_dream_sprite.py)

模型已產生，但目前是獨立 3D 資產，未載入本遊戲的 2D 關卡。可用相容的 Blender 版本重跑 `create_dream_sprite.py`；此專案未附 Blender 可攜執行檔。原本 `C:\blender` 的 Blender 5.3 曾無法在此環境啟動，模型是使用 Blender 4.5.3 產生。

## 遊戲測試

已用 Godot 4.7.2 headless 跑過兩關流程 smoke test，覆蓋標題、移動與收集、預算門檻、分散配置、提示／錯答的分數影響、兩把 KEY 和結算。命令：

```powershell
C:\Godot\Godot_v4.7.2-stable_win64_console.exe --headless --path . --script res://tests/flow_smoke.gd
```

自動流程測試不等同瀏覽器手動試玩或目標年齡兒童試玩；後續仍需驗證不同螢幕、操作易懂度與學習成果。

## Web 版

`web-export/` 是 Godot 4.7.2 Web Release 匯出。執行 `Export_Web.ps1` 可重新匯出，`Run_Web_Preview.ps1` 會透過本機 HTTP 伺服器預覽；網頁版直接開啟 [遊戲入口](https://feiemilia.github.io/game2/index.html)。不要直接以 `file://` 開啟 HTML。Web 範本位於 `.godot-web-runtime` 的專案範圍內。

GitHub Pages：<https://feiemilia.github.io/game2/> ；原始碼與匯出檔：<https://github.com/feiemilia/game2>。網頁採全螢幕 Godot 畫布與深色載入頁，分數、KEY 和互動介面顯示於遊戲中。

## 設計紀錄

核心選擇與視覺稿收錄在 `design/concept-tournament.md`、`design/visual-directions/`、`decision-log.md` 和 `project-state.yaml`。參考作品只提供氣氛方向；角色、道具與場景均為原創。


