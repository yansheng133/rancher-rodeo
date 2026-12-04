---
slug: compliance
type: challenge
title: '<span id="ch9.title" lang="zh-TW">🛡️ 第 8 章：拿出證據：合規掃描</span>'
teaser: <span id="ch9.teaser" lang="zh-TW">依 CIS Kubernetes 基準設定檔掃描叢集，找出哪些項目沒通過，以及原因。</span>
tabs:
- title: SUSE Rancher Prime
  type: service
  hostname: kvm-host
  path: /
  port: 30002
  protocol: https
- title: Terminal
  type: terminal
  hostname: kvm-host
difficulty: intermediate
timelimit: 1200
---
🛡️ 第 8 章：拿出證據：合規掃描
========================================

<span lang="zh-TW" id="ch9.story">「這座叢集有沒有做好強化？」這是稽核人員一定會問、而截圖回答不了的問題。
Rancher Compliance 會在叢集的每個節點上執行 CIS Kubernetes 基準的檢查項目，
產出一份可以閱讀、篩選和下載的報告。您要掃描的是
<span no id="ch9.c">rke2-ha</span>。</span>

🧩 任務 1：安裝 Rancher Compliance
=====================================

<span lang="zh-TW" id="ch9.t1">在 <span no id="ch9.t1.c">rke2-ha</span> 的叢集瀏覽器中，開啟
**Apps > Charts**，搜尋 **Compliance**，開啟 **Rancher Compliance** 並按一下 **Install this
version**。保留預設值：按一下 **Next**，再按 **Install**。Rancher 會帶您到 **Installed Apps** 頁面；
大約一分鐘後，左側選單會多出一個 **Compliance** 項目（如果沒有出現，請重新載入頁面）。</span>

🔍 任務 2：執行掃描
=====================

<span lang="zh-TW" id="ch9.t2">開啟 **Compliance > Scans**，按一下 **Create**。**Profile** 清單已經顯示
<span no id="ch9.t2.p">rke2-cis-2.0-profile</span>，也就是最新的 <span no id="ch9.t2.p2">rke2-cis</span>
設定檔：維持這個選項，按一下 **Create**。掃描會在三個節點上執行，大約兩分鐘完成。</span>

📋 任務 3：解讀報告
==========================

<span lang="zh-TW" id="ch9.t3">掃描完成後會以紅字顯示 **Fail**：在沒有人做過強化的叢集上，這是預期中的結果。
開啟這次掃描。摘要會統計通過、未通過、出現警告與不適用的檢查項目數量，而且未通過的項目會排在清單最前面。
按一下其中一項的 **>**：會顯示如何修正，以及每個節點上的檢查結果。
這座實驗叢集上的未通過項目，大多是強化設定檔要求、但測試叢集用不到的設定。按一下 **Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch9.why">Compliance 把「我們覺得應該有強化」變成一份報告：每次變更後都能重跑、可以排程，
也能直接交給稽核人員。它在 Rancher 管理的每座叢集上執行方式都一樣，讓您能把各叢集並排比較。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch9.more1">[CIS Kubernetes 基準](https://www.cisecurity.org/benchmark/kubernetes)</span>
- <span lang="zh-TW" id="ch9.more2">[RKE2 強化指南](https://docs.rke2.io/security/hardening_guide)</span>
