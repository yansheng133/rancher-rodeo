---
slug: first-workload
type: challenge
title: '<span id="ch2.title" lang="zh-TW">🚀 第 2 章：您的第一個工作負載</span>'
teaser: <span id="ch2.teaser" lang="zh-TW">用表單部署一台網頁伺服器，查看它的記錄、在裡面開一個 shell，再把它橫向擴充。</span>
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
timelimit: 1500
---
🚀 第 2 章：您的第一個工作負載
=================================

<span lang="zh-TW" id="ch2.story">叢集上要有東西在跑才有意思。這一章您會在 <span no id="ch2.k3s">k3s-single</span>
上部署一台小型網頁伺服器，而且一行 YAML 都不用寫：Rancher 的表單會替您產生。</span>

🧭 任務 1：開啟叢集
===========================

<span lang="zh-TW" id="ch2.t1">在 **☰** 選單的 **Explore Cluster** 底下，選擇
<span no id="ch2.t1.c">k3s-single</span>。這就是叢集瀏覽器（cluster explorer）：
這座叢集裡執行的所有東西，都依類別整理在左側選單中。</span>

📦 任務 2：建立 Deployment
==============================

<span lang="zh-TW" id="ch2.t2.a">在左側選單開啟 **Workloads > Deployments**，按一下 **Create**。
依下表填寫表單：</span>

| <span lang="zh-TW" id="ch2.t2.f">欄位</span> | <span lang="zh-TW" id="ch2.t2.v">值</span> |
|---|---|
| <span lang="zh-TW" id="ch2.t2.ns">Namespace</span> | <span lang="zh-TW" id="ch2.t2.nsv">**Create a new Namespace**，命名為 <span no id="ch2.ns">rodeo</span></span> |
| <span lang="zh-TW" id="ch2.t2.name">Name</span> | <span no id="ch2.name">web</span> |
| <span lang="zh-TW" id="ch2.t2.rep">Replicas</span> | <span no id="ch2.rep">2</span> |
| <span lang="zh-TW" id="ch2.t2.img">Container Image</span> | <span no id="ch2.img">nginx:1.29-alpine</span> |

<span lang="zh-TW" id="ch2.t2.b">按一下 **Create**。幾秒內 Deployment 就會顯示
**Active**，2 個 Pod 中有 2 個正在執行。</span>

📜 任務 3：查看記錄
========================

<span lang="zh-TW" id="ch2.t3">按一下 Deployment <span no id="ch2.t3.n">web</span> 查看它的 Pod。
在其中一個 Pod 上開啟 **⋮** 選單，選擇 **View Logs**，就會看到 nginx 啟動時的訊息。
看完後關閉記錄視窗。</span>

🐚 任務 4：在容器裡開 shell
======================================

<span lang="zh-TW" id="ch2.t4.a">在同一個 Pod 上開啟 **⋮ > Execute Shell**，瀏覽器裡會直接開出一個
容器內的終端機。執行：</span>

```
nginx -v
```

<span lang="zh-TW" id="ch2.t4.b">畫面會顯示 nginx 的版本。接著關閉 shell 視窗。</span>

📈 任務 5：橫向擴充
====================

<span lang="zh-TW" id="ch2.t5">回到 Deployment 頁面，按 Pod 數量旁邊的 **+**，直到顯示
<span no id="ch2.t5.n">3</span>。Rancher 會再啟動一個 Pod。完成後按一下 **Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch2.why">表單、記錄和 shell 在 Rancher 管理的每一座叢集上用法都一樣，
所以開發人員不需要為每座叢集各準備一份 kubeconfig，就能部署和除錯。您剛才按的每一步，
背後仍然是標準的 Kubernetes：在 Deployment 上選 **⋮ > Edit YAML**，就能看到 Rancher 替您寫了什麼。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch2.more1">[Rancher 中的工作負載與 Pod](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
