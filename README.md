# TidyDraw

不知道從哪開始整理，就按一下抽一件 5 分鐘內做得完的小任務。

![demo](media/demo.gif)

<p align="center">
  <img src="media/01_home.png" width="240">
  <img src="media/02_draw_first.png" width="240">
  <img src="media/04_done_one.png" width="240">
</p>

## 功能

- 10 個整理小任務，每個有地點、標題、所需分鐘數、小提醒和代表色
- 抽籤會排除目前這張和已完成的；全部做完時才重新從整份清單抽
- 不想做可以「換一件」，做完按「完成」，上方累計今天完成幾件、共幾分鐘
- 骰子轉動、卡片滑入滑出、數字翻動和完成時的震動回饋

## 作業需求對照

海大 SwiftUI iOS 課，作業 #226（隨機 App）。

| 需求 | 做法 | 檔案 |
|---|---|---|
| 點按鈕隨機出現結果 | 「抽一件／換一件」呼叫 `draw()`，用 `randomElement()` 抽 | `Sources/TidyDrawApp.swift` |
| 用圖片加文字呈現答案 | 卡片上有 SF Symbols 圖示和標題、地點、提醒 | `Sources/TidyDrawApp.swift`（`TaskCard`） |
| 自訂型別 | `struct TidyTask: Identifiable, Equatable` | `Sources/TidyDrawApp.swift` |
| 至少 5 筆資料存在 Array | `TidyTask.all` 共 10 筆 | `Sources/TidyDrawApp.swift` |
| 顯示至少 3 種資訊 | 地點、標題、小提醒、分鐘數、圖示，加上今天完成件數與累計分鐘 | `Sources/TidyDrawApp.swift` |

## 建置方式

需要 Xcode 26 以上，iOS 最低支援 18.0。

直接開 `TidyDraw.xcodeproj`，選 iPhone 模擬器執行即可。

專案由 [XcodeGen](https://github.com/yonaskolb/XcodeGen) 的 `project.yml` 產生。想重新產生的話：

```bash
brew install xcodegen
xcodegen generate
```

UI 測試（`testDemoFlow` 會把主要操作流程走一遍）：在 Xcode 選 `TidyDraw` scheme 後按 ⌘U，或用指令列。模擬器名稱換成你機器上有的，可用 `xcrun simctl list devices` 查。

```bash
xcodebuild test -project TidyDraw.xcodeproj -scheme TidyDraw \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
```

本專案由作者與 AI（Claude）協作開發。
