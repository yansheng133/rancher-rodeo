---
slug: monitoring
type: challenge
title: '<span id="ch6.title" lang="en">📊 Chapter 6: Watch your cluster: Monitoring</span>'
teaser: <span id="ch6.teaser" lang="en">Install Monitoring from Apps, read your cluster in Grafana and write an alert rule that fires.</span>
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
📊 Chapter 6: Watch your cluster: Monitoring
============================================

<span lang="en" id="ch6.story">You cannot run what you cannot see. Rancher Monitoring packages Prometheus,
Alertmanager and Grafana with dashboards and alerts ready for Kubernetes. You install it on
<span no id="ch6.ha">rke2-ha</span>, the three-node cluster, the same way you would install any app.</span>

🧩 Task 1: Install Monitoring from Apps
=======================================

<span lang="en" id="ch6.t1.a">Open the cluster explorer of <span no id="ch6.t1.c">rke2-ha</span>, then
**Apps > Charts**. Search for **Monitoring**, open it and click **Install**. Keep the defaults,
click **Next**, then **Install**.</span>

<span lang="en" id="ch6.t1.b">A window shows the Helm log. Wait until it ends with
<span no id="ch6.t1.ok">SUCCESS</span> (about two minutes). A new **Monitoring** entry appears in the
left menu.</span>

📈 Task 2: Open Grafana
=======================

<span lang="en" id="ch6.t2">Open **Monitoring** in the left menu and click **Grafana**. Grafana opens in a
new browser tab, already signed in through Rancher. Open **Dashboards** and choose
**Kubernetes / Compute Resources / Cluster**: CPU and memory of the whole cluster, per namespace.
Find <span no id="ch6.t2.ns">cattle-monitoring-system</span>, the namespace you just installed.</span>

🚨 Task 3: Write an alert rule
==============================

<span lang="en" id="ch6.t3.a">Back in Rancher, open **Monitoring > Advanced > PrometheusRules** and click
**Create**:</span>

| <span lang="en" id="ch6.t3.f">Field</span> | <span lang="en" id="ch6.t3.v">Value</span> |
|---|---|
| <span lang="en" id="ch6.t3.ns">Namespace</span> | <span no id="ch6.t3.nsv">cattle-monitoring-system</span> |
| <span lang="en" id="ch6.t3.n">Name</span> | <span no id="ch6.t3.nv">rodeo-rules</span> |
| <span lang="en" id="ch6.t3.g">Rule Group Name</span> | <span no id="ch6.t3.gv">rodeo</span> |
| <span lang="en" id="ch6.t3.a2">Alert Name</span> | <span no id="ch6.t3.av">RodeoAlwaysFiring</span> |
| <span lang="en" id="ch6.t3.e">PromQL Expression</span> | <span no id="ch6.t3.ev">vector(1)</span> |
| <span lang="en" id="ch6.t3.s">Severity label</span> | <span no id="ch6.t3.sv">warning</span> |

<span lang="en" id="ch6.t3.b">The expression is always true, so the alert fires right away: a safe way to
see the whole path. Click **Create**.</span>

🔔 Task 4: See it fire
======================

<span lang="en" id="ch6.t4">Open **Monitoring** and click **Alertmanager**. After a minute or two,
<span no id="ch6.t4.a">RodeoAlwaysFiring</span> shows up next to the alerts Monitoring ships with. In a real
cluster you would route it to e-mail, Slack or a pager with an **AlertmanagerConfig**. Click
**Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch6.why">Monitoring is installed per cluster from the same Apps page as any other chart,
and the same rules and dashboards work on every cluster. Because it is plain Prometheus, your
rules, dashboards and alert routes are Kubernetes resources you can keep in Git and roll out with
Fleet.</span>

📚 More information
===================

- <span lang="en" id="ch6.more1">[Prometheus alerting rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/)</span>
