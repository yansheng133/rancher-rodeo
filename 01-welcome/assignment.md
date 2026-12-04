---
slug: welcome
type: challenge
title: '<span id="ch1.title" lang="zh-TW">🤠 第 1 章：歡迎來到 Rancher 牛仔競技場</span>'
teaser: <span id="ch1.teaser" lang="zh-TW">登入 SUSE Rancher Prime，認識它替您管理的三座叢集，並替之後要一起出場的兩座叢集加上標籤。</span>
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
difficulty: basic
timelimit: 900
---
🤠 第 1 章：歡迎來到 Rancher 牛仔競技場
========================================

<span lang="zh-TW" id="ch1.story1">歡迎來到牛仔競技場！在這個實驗環境裡，您有一套專屬的 SUSE Rancher Prime，
而且它已經替您執行著三座 Kubernetes 叢集。一個人、一套 Rancher、管理多座叢集：
這就是整個概念的核心。</span>

<span lang="zh-TW" id="ch1.story2">接下來的幾章，您會部署應用程式、對外發布、讓多個團隊共用一座叢集、
讓 Git 同時驅動兩座叢集，還會備份、升級與稽核這些叢集，全部都在同一個地方完成。</span>

🔐 登入資訊
==============

<span lang="zh-TW" id="ch1.creds">請開啟本頁上方的 **Credentials**。使用帳號
<span no id="ch1.user">admin</span> 與該處顯示的密碼登入 Rancher。</span>

🔑 任務 1：登入
=================

<span lang="zh-TW" id="ch1.t1.a">開啟 **SUSE Rancher Prime** 分頁並登入。登入後會進入 **Home** 頁面，
這裡列出這套 Rancher 管理的所有叢集。</span>

🗺️ 任務 2：認識您的叢集
=============================

<span lang="zh-TW" id="ch1.t2.a">開啟左上角的 **☰** 選單，選擇 **Cluster Management**。
您應該會看到三座狀態為 **Active** 的叢集，另外還有 <span no id="ch1.local">local</span>，
也就是 Rancher 本身所在的叢集：</span>

| <span lang="zh-TW" id="ch1.t2.col1">叢集</span> | <span lang="zh-TW" id="ch1.t2.col2">發行版</span> | <span lang="zh-TW" id="ch1.t2.col3">節點數</span> |
|---|---|---|
| <span no id="ch1.c1">k3s-single</span> | <span no id="ch1.d1">K3s</span> | 1 |
| <span no id="ch1.c2">rke2-single</span> | <span no id="ch1.d2">RKE2</span> | 1 |
| <span no id="ch1.c3">rke2-ha</span> | <span no id="ch1.d3">RKE2</span> | 3 |

<span lang="zh-TW" id="ch1.t2.b">按一下任一個叢集名稱四處看看：它的節點、Kubernetes 版本，
以及 **Machines** 清單。這三座叢集都是 Rancher 替您建立的，所以 Rancher 也能替它們升級、
備份和擴充規模。</span>

🏷️ 任務 3：替 RKE2 叢集加上標籤
=================================

<span lang="zh-TW" id="ch1.t3.a">叢集上的標籤（label）讓 Rancher 依叢集的性質來挑選叢集，而不是依名稱。
您會在第 5 章用到這個標籤。</span>

<span lang="zh-TW" id="ch1.t3.b">在 **Cluster Management** 中，找到 <span no id="ch1.t3.c1">rke2-single</span> 這一列，
開啟 **⋮** 選單並選擇 **Edit Config**。畫面上關於重新佈建（reprovisioning）的黃色提示在這裡不適用：
標籤不會改變節點上的任何東西。在 **Cluster Configuration** 下，從左側清單選擇
**Labels & Annotations**。在 **Labels** 區塊（不是 **Annotations**）按一下
**Add Label**，鍵（key）輸入 <span no id="ch1.t3.key">stage</span>、值輸入
<span no id="ch1.t3.val">lab</span>，然後按一下 **Save**。</span>

<span lang="zh-TW" id="ch1.t3.c">對 <span no id="ch1.t3.c2">rke2-ha</span> 做同樣的設定。
<span no id="ch1.t3.c3">k3s-single</span> 則不要加這個標籤。完成後按一下 **Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch1.why">不論叢集在哪裡執行，Rancher 都讓您用同一組帳號、在同一個地方、
以同一套方式管理。標籤把「這三座叢集」變成「所有屬於 lab 階段的叢集」，
這正是用同樣方式管理十座甚至一千座叢集的關鍵。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch1.more1">[Rancher Prime 官方文件](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
