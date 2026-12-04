---
slug: monitoring
type: challenge
title: '<span id="ch6.title" lang="zh-TW">📊 第 6 章：看顧您的叢集：Monitoring</span>'
teaser: <span id="ch6.teaser" lang="zh-TW">從 Apps 安裝 Monitoring，在 Grafana 中解讀叢集狀況，再寫一條會觸發的告警規則。</span>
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
📊 第 6 章：看顧您的叢集：Monitoring
============================================

<span lang="zh-TW" id="ch6.story">看不見的東西就管不好。Rancher Monitoring 把 Prometheus、Alertmanager 和 Grafana
打包在一起，並附上為 Kubernetes 準備好的儀表板與告警。您要把它安裝在三節點叢集
<span no id="ch6.ha">rke2-ha</span> 上，方式就跟安裝任何應用程式一樣。</span>

🧩 任務 1：從 Apps 安裝 Monitoring
=======================================

<span lang="zh-TW" id="ch6.t1.a">開啟 <span no id="ch6.t1.c">rke2-ha</span> 的叢集瀏覽器，再開啟
**Apps > Charts**。搜尋 **Monitoring**，開啟後按一下 **Install**。保留預設值，
按一下 **Next**，再按 **Install**。</span>

<span lang="zh-TW" id="ch6.t1.b">畫面上會出現一個顯示 Helm 記錄的視窗。等到最後出現
<span no id="ch6.t1.ok">SUCCESS</span>（約兩分鐘）。左側選單會多出一個 **Monitoring** 項目。</span>

📈 任務 2：開啟 Grafana
=======================

<span lang="zh-TW" id="ch6.t2">在左側選單開啟 **Monitoring**，按一下 **Grafana**。Grafana 會在新的瀏覽器分頁中開啟，
並已透過 Rancher 自動登入。開啟 **Dashboards**，選擇
**Kubernetes / Compute Resources / Cluster**：這裡依命名空間列出整座叢集的 CPU 與記憶體用量。
找找 <span no id="ch6.t2.ns">cattle-monitoring-system</span>，也就是您剛才安裝的命名空間。</span>

🚨 任務 3：撰寫告警規則
==============================

<span lang="zh-TW" id="ch6.t3.a">回到 Rancher，開啟 **Monitoring > Advanced > PrometheusRules**，按一下
**Create**：</span>

| <span lang="zh-TW" id="ch6.t3.f">欄位</span> | <span lang="zh-TW" id="ch6.t3.v">值</span> |
|---|---|
| <span lang="zh-TW" id="ch6.t3.ns">Namespace</span> | <span no id="ch6.t3.nsv">cattle-monitoring-system</span> |
| <span lang="zh-TW" id="ch6.t3.n">Name</span> | <span no id="ch6.t3.nv">rodeo-rules</span> |
| <span lang="zh-TW" id="ch6.t3.g">Rule Group Name</span> | <span no id="ch6.t3.gv">rodeo</span> |
| <span lang="zh-TW" id="ch6.t3.a2">Alert Name</span> | <span no id="ch6.t3.av">RodeoAlwaysFiring</span> |
| <span lang="zh-TW" id="ch6.t3.e">PromQL Expression</span> | <span no id="ch6.t3.ev">vector(1)</span> |
| <span lang="zh-TW" id="ch6.t3.s">Severity 標籤</span> | <span no id="ch6.t3.sv">warning</span> |

<span lang="zh-TW" id="ch6.t3.b">這個運算式永遠成立，所以告警會立刻觸發：這是安全地走完整條告警路徑的好方法。
按一下 **Create**。</span>

🔔 任務 4：看它觸發
======================

<span lang="zh-TW" id="ch6.t4">開啟 **Monitoring**，按一下 **Alertmanager**。一兩分鐘後，
<span no id="ch6.t4.a">RodeoAlwaysFiring</span> 會出現在 Monitoring 內建的告警旁邊。在實際的叢集中，
您會用 **AlertmanagerConfig** 把它轉送到電子郵件、Slack 或呼叫器。按一下
**Check my work**。</span>

💼 為什麼重要
=================

<span lang="zh-TW" id="ch6.why">Monitoring 是以叢集為單位，從和其他 chart 相同的 Apps 頁面安裝，
同樣的規則和儀表板在每座叢集上都能使用。因為它就是標準的 Prometheus，您的規則、儀表板和告警轉送設定
都是 Kubernetes 資源，可以放進 Git，再用 Fleet 部署出去。</span>

📚 更多資訊
===================

- <span lang="zh-TW" id="ch6.more1">[Prometheus 告警規則](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/)</span>
