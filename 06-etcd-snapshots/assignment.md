---
slug: etcd-snapshots
type: challenge
title: '<span id="ch7.title" lang="zh-TW">⏪ 第 6 章：用 etcd 快照穿越時空</span>'
teaser: <span id="ch7.teaser" lang="zh-TW">替叢集拍一份快照，刪掉一樣珍貴的東西，再把整座叢集還原到刪除之前。</span>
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
timelimit: 1800
---
⏪ 第 6 章：用 etcd 快照穿越時空
============================================

<span lang="zh-TW" id="ch7.story">Kubernetes 叢集知道的一切都存在 etcd 裡。對於 Rancher 建立的叢集，Rancher 可以替 etcd
拍快照，並且只要按幾下就能還原。在 <span no id="ch7.c">rke2-single</span> 上有一個名為
<span no id="ch7.ns">vault</span> 的命名空間，裡面放著一個名為 <span no id="ch7.cm">gold</span>
的 ConfigMap。您即將弄丟它，而且是故意的。</span>

📸 任務 1：拍一份快照
==========================

<span lang="zh-TW" id="ch7.t1">在 **☰** 選單中開啟 **Cluster Management**，按一下
<span no id="ch7.t1.c">rke2-single</span>。開啟 **Snapshots** 頁籤，按一下 **Snapshot Now**。
大約一分鐘後會出現一份新的快照，名稱以 <span no id="ch7.t1.n">on-demand</span> 開頭，
狀態為 **Successful**。快照就儲存在節點本身上。</span>

💥 任務 2：弄丟黃金
========================

<span lang="zh-TW" id="ch7.t2">開啟 <span no id="ch7.t2.c">rke2-single</span> 的叢集瀏覽器，前往
**Cluster > Projects/Namespaces**，找到 <span no id="ch7.t2.ns">vault</span>，開啟它的 **⋮** 選單，
選擇 **Delete**。Rancher 會要求您輸入名稱 <span no id="ch7.t2.ns2">vault</span> 來確認，
然後按一下 **Delete**。這個命名空間和裡面的 ConfigMap 就不見了。</span>

⏪ 任務 3：還原快照
===============================

<span lang="zh-TW" id="ch7.t3.a">回到 **Cluster Management > rke2-single > Snapshots**，開啟您在任務 1
拍的那份快照的 **⋮** 選單，選擇 **Restore**。在 **Restore Type** 底下選擇 **Only etcd**
（它不是預設值），然後按一下 **Restore**。</span>

<span lang="zh-TW" id="ch7.t3.b">叢集會進入 **Updating** 狀態，Rancher 會先停止 Kubernetes、還原 etcd，
再重新啟動。整個過程大約四分鐘，請等到叢集再次顯示 **Active**。</span>

🔍 任務 4：檢查保險庫
==========================

<span lang="zh-TW" id="ch7.t4">再次開啟 <span no id="ch7.t4.c">rke2-single</span> 的叢集瀏覽器（可能需要重新整理頁面）。
命名空間 <span no id="ch7.t4.ns">vault</span> 回來了，裡面的 ConfigMap
<span no id="ch7.t4.cm">gold</span> 也在。按一下 **Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch7.why">在升級或進行有風險的變更之前，快照就是您的安全網。Rancher 會替它佈建的叢集排程拍快照
（預設每 12 小時一次、保留 5 份），也能把快照送到相容 S3 的儲存空間，
所以就算節點整個遺失，您仍然能夠還原。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch7.more1">[備份與還原 RKE2 和 K3s 叢集](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
