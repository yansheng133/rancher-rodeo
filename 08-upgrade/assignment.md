---
slug: upgrade
type: challenge
title: '<span id="ch8.title" lang="zh-TW">⬆️ 第 8 章：升級不用怕</span>'
teaser: <span id="ch8.teaser" lang="zh-TW">從 Rancher 介面把叢集升級到較新的 Kubernetes 修補版本，並觀察整個升級過程。</span>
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
⬆️ 第 8 章：升級不用怕
==================================

<span lang="zh-TW" id="ch8.story">Kubernetes 每隔幾週就會推出一個修補版本。因為 <span no id="ch8.c">rke2-single</span>
是 Rancher 建立的，Rancher 也能替它升級：您選好版本，Rancher 就會逐一清空（drain）每個節點、
升級，再讓它重新上線。您在第 7 章已經拍過快照，所以有退路。</span>

🔎 任務 1：查看升級策略
=======================================

<span lang="zh-TW" id="ch8.t1">在 **Cluster Management** 中，開啟 <span no id="ch8.t1.c">rke2-single</span>
的 **⋮** 選單，選擇 **Edit Config**。在左側選單找到 **Upgrade Strategy**：這裡設定 Rancher
一次升級幾個控制平面節點和工作節點，以及升級前是否先清空節點。保持原樣即可。</span>

⬆️ 任務 2：選擇較新的版本
===============================

<span lang="zh-TW" id="ch8.t2">在同一個表單的 **Basics** 底下，開啟 **Kubernetes Version** 清單。先記下叢集目前執行的版本，
再選擇同一個次要版本中最新的 **patch** 版本（例如從 <span no id="ch8.t2.a">v1.36.4+rke2r1</span> 升到
<span no id="ch8.t2.b">v1.36.6+rke2r1</span>；清單中可能會出現更新的版本）。按一下 **Save**。</span>

⏳ 任務 3：觀察升級過程
============================

<span lang="zh-TW" id="ch8.t3">叢集會進入 **Updating** 狀態。按一下叢集名稱並開啟 **Machines** 頁籤追蹤節點狀態，
或開啟 **Conditions** 頁籤查看細節。只有一個節點時大約需要兩分鐘；有三個節點時，Rancher 會一個一個升級。
等到叢集顯示 **Active** 且版本已更新後，按一下 **Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch8.why">當建立叢集的工具也能負責升級，升級就不再是一個大工程。Rancher 的清單只列出它支援的版本，
升級策略讓多節點叢集上的工作負載在升級期間持續執行，而事先拍好的快照就是您的退路。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch8.more1">[在 Rancher 中升級 Kubernetes](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
- <span lang="zh-TW" id="ch8.more2">[RKE2 版本資訊](https://docs.rke2.io/release-notes/)</span>
