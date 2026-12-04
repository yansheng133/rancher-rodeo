---
slug: ingress-storage
type: challenge
title: '<span id="ch3.title" lang="zh-TW">🚪 第 3 章：打開大門：Ingress 與儲存空間</span>'
teaser: <span id="ch3.teaser" lang="zh-TW">用 Ingress 對外發布您的網頁伺服器，並給它一顆比 Pod 活得更久的磁碟。</span>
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
🚪 第 3 章：打開大門：Ingress 與儲存空間
=================================================

<span lang="zh-TW" id="ch3.story">您的網頁伺服器已經在跑了，但沒有人連得到它，而且它寫下的任何資料都會跟著 Pod 一起消失。
這一章您要替它在網路上取個名字，再給它一顆專屬的磁碟，一樣是在
<span no id="ch3.k3s">k3s-single</span> 上進行。</span>

<span lang="zh-TW" id="ch3.note">這個實驗環境的叢集位在實驗主機後方的私有網路中，因此要從 **Terminal**
分頁測試 Ingress，這個分頁就是在那台主機上執行的。</span>

🔌 任務 1：替 Deployment 建立 Service
========================================

<span lang="zh-TW" id="ch3.t1.a">在 <span no id="ch3.t1.c">k3s-single</span> 的叢集瀏覽器中，開啟
**Workloads > Deployments**，在 <span no id="ch3.t1.d">web</span> 上選擇 **⋮ > Edit Config**。
在容器區段找到 **Networking**，按一下 **Add Port or Service**，並設定：</span>

| <span lang="zh-TW" id="ch3.t1.f">欄位</span> | <span lang="zh-TW" id="ch3.t1.v">值</span> |
|---|---|
| <span lang="zh-TW" id="ch3.t1.st">Service Type</span> | <span no id="ch3.t1.stv">Cluster IP</span> |
| <span lang="zh-TW" id="ch3.t1.n">Name</span> | <span no id="ch3.t1.nv">http</span> |
| <span lang="zh-TW" id="ch3.t1.p">Private Container Port</span> | <span no id="ch3.t1.pv">80</span> |

<span lang="zh-TW" id="ch3.t1.b">按一下 **Save**。Rancher 會替這個 Deployment 建立一個 Service（服務），
您可以在 **Service Discovery > Services** 底下找到它。</span>

🌐 任務 2：建立 Ingress
============================

<span lang="zh-TW" id="ch3.t2.a">開啟 **Service Discovery > Ingresses**，按一下 **Create**：</span>

| <span lang="zh-TW" id="ch3.t2.f">欄位</span> | <span lang="zh-TW" id="ch3.t2.v">值</span> |
|---|---|
| <span lang="zh-TW" id="ch3.t2.ns">Namespace</span> | <span no id="ch3.t2.nsv">rodeo</span> |
| <span lang="zh-TW" id="ch3.t2.n">Name</span> | <span no id="ch3.t2.nv">web</span> |
| <span lang="zh-TW" id="ch3.t2.h">Request Host</span> | <span no id="ch3.t2.hv">web.rodeo.lab</span> |
| <span lang="zh-TW" id="ch3.t2.p">Path</span> | <span no id="ch3.t2.pv">/</span> (Prefix) |
| <span lang="zh-TW" id="ch3.t2.s">Target Service</span> | <span no id="ch3.t2.svn">web</span> |
| <span lang="zh-TW" id="ch3.t2.sp">Port</span> | <span no id="ch3.t2.svp">80</span> <span lang="zh-TW" id="ch3.t2.sv">（選好 Service 後，這個清單才會出現選項）</span> |

<span lang="zh-TW" id="ch3.t2.b">按一下 **Create**。</span>

🔎 任務 3：敲敲門
============================

<span lang="zh-TW" id="ch3.t3.a">開啟 **Terminal** 分頁，向叢集的 Ingress 控制器查詢您設定的主機名稱
（<span no id="ch3.t3.ip">192.168.122.41</span> 是
<span no id="ch3.t3.c">k3s-single</span> 的節點）：</span>

```
curl -H "Host: web.rodeo.lab" http://192.168.122.41/
```

<span lang="zh-TW" id="ch3.t3.b">您會拿到 nginx 歡迎頁的 HTML：這個請求經過了 Ingress、Service，
最後送到您的其中一個 Pod。</span>

💾 任務 4：申請一顆磁碟
=======================

<span lang="zh-TW" id="ch3.t4.a">開啟 **Storage > PersistentVolumeClaims**，按一下 **Create**：</span>

| <span lang="zh-TW" id="ch3.t4.f">欄位</span> | <span lang="zh-TW" id="ch3.t4.v">值</span> |
|---|---|
| <span lang="zh-TW" id="ch3.t4.ns">Namespace</span> | <span no id="ch3.t4.nsv">rodeo</span> |
| <span lang="zh-TW" id="ch3.t4.n">Name</span> | <span no id="ch3.t4.nv">web-data</span> |
| <span lang="zh-TW" id="ch3.t4.sc">Storage Class</span> | <span no id="ch3.t4.scv">local-path</span> |
| <span lang="zh-TW" id="ch3.t4.sz">Request Storage</span> | <span no id="ch3.t4.szv">1 GiB</span> |

<span lang="zh-TW" id="ch3.t4.b">按一下 **Create**。這個申請（claim）會顯示 **Pending**，這是正常的：
<span no id="ch3.t4.lp">local-path</span> 要等到有 Pod 使用它時，才會真正建立磁碟區。</span>

📎 任務 5：掛載磁碟
=========================

<span lang="zh-TW" id="ch3.t5.a">再次編輯 Deployment <span no id="ch3.t5.d">web</span>
（**⋮ > Edit Config**）。在 **Pod** 頁籤開啟 **Storage**，按一下 **Add Volume >
Persistent Volume Claim**，申請（claim）選擇 <span no id="ch3.t5.pvc">web-data</span>。接著在
**container-0** 頁籤開啟 **Storage**，按一下 **Select Volume**，選擇剛才加入的磁碟區，
並在 **Mount Point** 輸入：</span>

```
/data
```

<span lang="zh-TW" id="ch3.t5.b">按一下 **Save**。Rancher 會重新推出 Pod，申請的狀態會變成
**Bound**。完成後按一下 **Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch3.why">Service、Ingress 和 PersistentVolumeClaim 是讓應用程式能被連到、
又能保住資料的關鍵。Rancher 把它們依叢集集中顯示在同樣的位置，而 Storage Class 決定資料存放在哪裡：
在這裡是節點上的一個資料夾，在正式環境則會是像 SUSE Storage 這樣的儲存系統。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch3.more1">[Kubernetes Ingress](https://kubernetes.io/docs/concepts/services-networking/ingress/)</span>
- <span lang="zh-TW" id="ch3.more2">[持久性磁碟區（Persistent Volumes）](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)</span>
