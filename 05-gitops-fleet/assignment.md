---
slug: gitops-fleet
type: challenge
title: '<span id="ch5.title" lang="zh-TW">🔁 第 5 章：用 Continuous Delivery 實踐 GitOps</span>'
teaser: <span id="ch5.teaser" lang="zh-TW">讓一個 Git 儲存庫同時驅動兩座叢集，再看 Rancher 如何抓到並復原手動做的變更。</span>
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
🔁 第 5 章：用 Continuous Delivery 實踐 GitOps
=============================================

<span lang="zh-TW" id="ch5.story">只有一座叢集時，用滑鼠按一按就夠了。叢集一多，您會希望由 Git 來定義什麼東西跑在哪裡，
再由某個機制讓實際狀態符合 Git。Rancher 的 **Continuous Delivery**（Fleet）會監看一個 Git
儲存庫，並把內容部署到所有符合選擇器（selector）的叢集；在這裡就是您在第 1 章加上
<span no id="ch5.lbl">stage=lab</span> 標籤的那兩座叢集。</span>

📥 任務 1：新增 Git 儲存庫
===============================

<span lang="zh-TW" id="ch5.t1.a">在 **☰** 選單中選擇 **Continuous Delivery**。確認上方的工作區選擇器顯示
<span no id="ch5.t1.ws">fleet-default</span>，開啟 **Resources > Git Repos**，按一下
**Add Repository**。畫面會開啟一個分成四個步驟的精靈：**Metadata**、**Repository details**、
**Target details** 和 **Advanced**。依下表填寫前兩個步驟（步驟之間按一下 **Next**；
路徑要先按一下 **Add Path**）：</span>

| <span lang="zh-TW" id="ch5.t1.f">欄位</span> | <span lang="zh-TW" id="ch5.t1.v">值</span> |
|---|---|
| <span lang="zh-TW" id="ch5.t1.n">Name</span> | <span no id="ch5.t1.nv">guestbook</span> |
| <span lang="zh-TW" id="ch5.t1.u">Repository URL</span> | <span no id="ch5.t1.uv">https://github.com/rancher/fleet-examples</span> |
| <span lang="zh-TW" id="ch5.t1.b">Branch Name</span> | <span no id="ch5.t1.bv">master</span> |
| <span lang="zh-TW" id="ch5.t1.p">Paths</span> | <span no id="ch5.t1.pv">simple</span> |

<span lang="zh-TW" id="ch5.t1.c">在 **Target details** 步驟的 **Deploy To** 底下，選擇 **Manually selected
clusters**。在 **Select by labels** 底下按一下 **Add cluster selector**，輸入標籤
<span no id="ch5.t1.k">stage</span>、值為 <span no id="ch5.t1.val">lab</span>（運算子維持
**in list**）。右側的方框現在會列出兩座 RKE2 叢集。在 **Target Namespace** 輸入
<span no id="ch5.t1.tns">guestbook</span>。按一下 **Next**，**Advanced** 維持原樣，再按一下
**Create**。</span>

👀 任務 2：看著它部署出去
============================

<span lang="zh-TW" id="ch5.t2">開啟 Git 儲存庫 <span no id="ch5.t2.n">guestbook</span>。一分鐘內它就會顯示
**Active**，2 座叢集中有 2 座就緒。在叢集瀏覽器中開啟
<span no id="ch5.t2.c">rke2-single</span>，查看命名空間
<span no id="ch5.t2.ns">guestbook</span> 裡的 **Workloads > Deployments**：
<span no id="ch5.t2.d">frontend</span> 和兩個 <span no id="ch5.t2.r">redis</span> Deployment
都是從 Git 來的，不是您建立的。</span>

✋ 任務 3：手動改點東西
===================================

<span lang="zh-TW" id="ch5.t3">在 <span no id="ch5.t3.c">rke2-single</span> 上，用 **+** 按鈕把 Deployment
<span no id="ch5.t3.d">frontend</span> 從 3 個 Pod 擴充到 5 個。回到
**Continuous Delivery > Git Repos**：半分鐘內 <span no id="ch5.t3.n">guestbook</span> 就會變成
**Not Ready**，2 座叢集中只有 1 座就緒。開啟它並查看 **Resources** 頁籤：
<span no id="ch5.t3.d2">frontend</span>（位於 <span no id="ch5.t3.c2">rke2-single</span>）標示為 **Modified**。
Fleet 發現這座叢集已經和 Git 的內容不一致了。</span>

🧹 任務 4：讓 Git 說了算
======================

<span lang="zh-TW" id="ch5.t4">在 **Git Repos** 中，開啟 <span no id="ch5.t4.n">guestbook</span> 的 **⋮** 選單，
選擇 **Edit Config**。會開啟同一個精靈：一路按 **Next** 到 **Advanced**，在 **Resource Handling**
底下勾選 **Enable self-healing**，然後按一下 **Save**。Fleet 會把
<span no id="ch5.t4.d">frontend</span> 縮回 3 個 Pod，儲存庫也會回到 2 座叢集中 2 座就緒。按一下
**Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch5.why">採用 GitOps 後，Git 的歷史紀錄就是變更紀錄：誰在什麼時候改了什麼、要怎麼退回，
一目了然。Fleet 隨 Rancher 內建，從兩座叢集到數千座都能應付；由標籤決定哪些叢集拿到什麼，
因此只要新叢集帶著正確的標籤，就會自動收到它該有的應用程式。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch5.more1">[Fleet 官方文件](https://fleet.rancher.io/)</span>
- <span lang="zh-TW" id="ch5.more2">[GitHub 上的 fleet-examples](https://github.com/rancher/fleet-examples)</span>
