# 🎤 雲端 KTV 點唱系統 (Cloud KTV v2.6.0)

跨平台（Android 手機 / Google TV 電視盒 / iOS Safari 主畫面 App / GitHub Pages 網頁版）雲端 KTV 點唱機，整合 **舞台級全螢幕 (`#tv-stage`) 與 3.5 秒自動隱藏底部感應控制列**、**Android WebView `youtube-nocookie.com` 合法 Origin 與硬體加速解鎖（徹底修復錯誤 150/152/153 與自動連播）**、**左側半透明點歌面板（不超過左半邊）＋ 右側「已點歌曲」側邊欄**、**165 位歌星與樂團曲庫＋「✨ 線上搜更多金曲」**、**大字體霓虹趣味彈幕＋包廂氣氛音效** 與 **獨立 Firebase 專案 (`cktv-room`) 跨裝置掃碼遙控點歌**。

## ✨ v2.6.0 核心升級與功能亮點

- **舞台級全螢幕 (`#tv-stage`) ＋ 3.5 秒自動隱藏底部感應控制列**：
  - 移除畫面上方突兀的 `[全螢幕]` 與 `[X]` 浮動按鈕，保持 MV 畫面純淨無遮擋。
  - YouTube IFrame API 強制鎖定 `fs: 0`、`controls: 0`、`rel: 0`、`iv_load_policy: 3`，杜絕誤觸跳進 YouTube 原生全螢幕；點擊 **[呼叫控制列]** 內的全螢幕圖示、**雙擊畫面** 或按鍵盤 **`F` 鍵**，統一由外層容器 `#tv-stage` 進入舞台級全螢幕。
  - 內建透明舞台互動遮罩與底部感應熱區（解決 `iframe` 吃掉滑鼠移動事件問題），滑鼠/飛鼠移向螢幕下方或點擊畫面時，KTV 專屬控制列（播放/暫停、切歌、重唱、原唱/伴唱切換、已點歌單、全螢幕切換）立即平滑浮現，**靜止 3.5 秒後自動淡出隱藏**。
- **Android TV / Google TV 播放引擎底層修復（徹底解決錯誤 150 / 152 / 153）**：
  - 改用 `loadDataWithBaseURL("https://www.youtube-nocookie.com/", ...)` 載入完整網頁並注入標準 HTTPS Origin 與 Referer，徹底解決本地載入 Origin 為空導致 YouTube 拒播的問題。
  - 強制啟用 `setMediaPlaybackRequiresUserGesture(false)`、`MIXED_CONTENT_ALWAYS_ALLOW`、第三方 Cookie 與 `LAYER_TYPE_HARDWARE` 硬體加速，搭配完整 `WebChromeClient`，開機即進入原生沉浸式全螢幕且掃碼點歌 / 自動切歌無需手動點擊即可連播。
- **雙側半透明面板 ＋ 15 秒閒置自動全螢幕**：
  - 橫向螢幕與電視端點歌面板限制在左半邊（不超過 50% 寬度），點擊「📋 已點歌曲」滑出右側懸浮清單（支援立即播 / 插歌 / 刪除），閒置 15 秒自動收合進入純淨全螢幕演唱模式。
- **165 位歌星與樂團曲庫 ＋ 趣味霓虹彈幕 ＋ 掃碼遙控**：
  - 收錄華語男、華語女、台語男、台語女、樂團團體共 165 位歌星，支援「✨ 線上搜更多金曲」、大字體安全軌道霓虹彈幕、包廂氣氛音效與手機掃碼即時同步點歌。

## 📱 安裝與使用方式

### 1. Android 手機 / Google TV 安裝 APK（`com.cposram.cloudktv`）
1. 前往本儲存庫上方的 **Actions** 分頁，點選最新一筆 `Build Cloud KTV Android APK` 工作流程。
2. 滑動至頁面最下方的 **Artifacts**，下載 **`cloudktv-debug-apk`** 並解壓縮取得 APK 安裝檔。

### 2. iOS Safari / 掃碼點歌網頁版
1. 開啟 GitHub Pages 網址（例如 `https://cposram.github.io/cktv/`）。
2. 在 iPhone / iPad Safari 點擊底部分享按鈕 → **「加入主畫面」** 即可全螢幕使用；或直接掃描主唱台左上角的 QR Code 進入手機遙控器模式。
