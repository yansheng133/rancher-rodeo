---
slug: projects-quotas
type: challenge
title: '<span id="ch4.title" lang="zh-TW">👥 第 4 章：團隊、配額與角色</span>'
teaser: <span id="ch4.teaser" lang="zh-TW">給團隊一個專屬的專案、限制它能用多少資源，再邀請一位隊友加入，而不必交出整座叢集。</span>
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
timelimit: 1500
---
👥 第 4 章：團隊、配額與角色
=====================================

<span lang="zh-TW" id="ch4.story">叢集通常是共用的。Rancher 的 **project**（專案）把屬於同一個團隊的命名空間
集合在一起，讓您只要設定一次，限制和權限就套用到全部命名空間。您的隊友
<span no id="ch4.alice">alice</span> 已經有 Rancher 帳號了；這一章您要在
<span no id="ch4.k3s">k3s-single</span> 上給她一個專案，而且只給這個專案。</span>

🗂️ 任務 1：建立有配額的專案
========================================

<span lang="zh-TW" id="ch4.t1.a">在 <span no id="ch4.t1.cl">k3s-single</span> 的叢集瀏覽器中，開啟
**Cluster > Projects/Namespaces**，按一下 **Create Project**。將它命名為
<span no id="ch4.t1.n">team-web</span>。</span>

<span lang="zh-TW" id="ch4.t1.b">在 **Resource Quotas** 頁籤按兩次 **Add Resource**，從各自的清單選擇 **Resource Type**，並設定：</span>

| <span lang="zh-TW" id="ch4.t1.r">Resource Type</span> | <span lang="zh-TW" id="ch4.t1.pl">Project Limit</span> | <span lang="zh-TW" id="ch4.t1.nl">Namespace Default Limit</span> |
|---|---|---|
| <span no id="ch4.t1.cpu">CPU Limit</span> | <span no id="ch4.t1.cpuv1">1000</span> mCPUs | <span no id="ch4.t1.cpuv2">500</span> mCPUs |
| <span no id="ch4.t1.mem">Memory Limit</span> | <span no id="ch4.t1.memv1">512</span> MiB | <span no id="ch4.t1.memv2">256</span> MiB |

<span lang="zh-TW" id="ch4.t1.c">在 **Container Default Resource Limit** 頁籤，把 CPU 上限設為
<span no id="ch4.t1.dcpu">100</span> mCPUs、記憶體上限設為 <span no id="ch4.t1.dmem">64</span> MiB、
CPU 保留量設為 <span no id="ch4.t1.rcpu">50</span> mCPUs、記憶體保留量設為
<span no id="ch4.t1.rmem">32</span> MiB。沒有宣告資源需求的容器會套用這些值，
配額才算得到它們。按一下 **Create**。</span>

📁 任務 2：給團隊一個命名空間
====================================

<span lang="zh-TW" id="ch4.t2">在 **Projects/Namespaces** 頁面找到專案
<span no id="ch4.t2.p">team-web</span>，在它那一列按一下 **Create Namespace**。將命名空間命名為
<span no id="ch4.t2.n">team-web-apps</span>，然後按一下 **Create**。這個命名空間會套用專案設定的
命名空間預設上限。</span>

🚧 任務 3：撞到天花板
==========================

<span lang="zh-TW" id="ch4.t3.a">在命名空間 <span no id="ch4.t3.ns">team-web-apps</span> 中建立一個 Deployment
（**Workloads > Deployments > Create**），名稱為 <span no id="ch4.t3.n">busy</span>，
副本數 <span no id="ch4.t3.r">6</span>，映像檔為 <span no id="ch4.t3.i">nginx:1.29-alpine</span>。</span>

<span lang="zh-TW" id="ch4.t3.b">6 個 Pod 中只有 4 個會啟動。開啟這個 Deployment，查看它的
**Conditions** 或 **Recent Events**（清單上這個 Deployment 已經顯示為 **Error**，這是預期中的）：命名空間的配額是 256 MiB，只容得下四個 64 MiB 的容器，
其餘的會被 Kubernetes 以 *exceeded quota* 拒絕。團隊能用的資源，不會超過您分配給它的量。</span>

🤝 任務 4：邀請隊友
============================

<span lang="zh-TW" id="ch4.t4">回到 **Projects/Namespaces**，開啟 <span no id="ch4.t4.p">team-web</span>
的 **⋮** 選單並選擇 **Edit Config**。在 **Members** 頁籤按一下 **Add**，
搜尋 <span no id="ch4.t4.u">alice</span>，角色選擇 **Member**，按一下 **Add**，再按
**Save**。現在 Alice 可以在這個團隊的命名空間裡部署，而且只能在這裡。按一下 **Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch4.why">專案是 Rancher 在 Kubernetes 命名空間之上加的一層概念：在同一個地方，
替整個團隊設定配額、預設上限，以及誰可以做什麼。Rancher 會把這些設定轉成專案內每個命名空間裡
一般的 ResourceQuota、LimitRange 和 RoleBinding。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch4.more1">[Rancher 的專案與命名空間](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
