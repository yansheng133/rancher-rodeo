---
slug: upgrade
type: challenge
title: '<span id="ch8.title" lang="en">⬆️ Chapter 8: Upgrade without fear</span>'
teaser: <span id="ch8.teaser" lang="en">Upgrade a cluster to a newer Kubernetes patch release from the Rancher UI and watch it happen.</span>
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
⬆️ Chapter 8: Upgrade without fear
==================================

<span lang="en" id="ch8.story">Kubernetes ships a patch release every few weeks. Because Rancher created
<span no id="ch8.c">rke2-single</span>, it can also upgrade it: you pick the version, Rancher drains,
upgrades and brings back each node. You took a snapshot in Chapter 7, so you have a way back.</span>

🔎 Task 1: Look at the upgrade strategy
=======================================

<span lang="en" id="ch8.t1">In **Cluster Management**, open the **⋮** menu of
<span no id="ch8.t1.c">rke2-single</span> and choose **Edit Config**. Find **Upgrade Strategy** in the
menu on the left: how many control plane and worker nodes Rancher upgrades at a time, and whether
it drains them first. Leave it as it is.</span>

⬆️ Task 2: Pick a newer version
===============================

<span lang="en" id="ch8.t2">In the same form, under **Basics**, open the **Kubernetes Version** list. Note
the version the cluster runs now, then choose the newest **patch** release of the same minor
version (for example from <span no id="ch8.t2.a">v1.36.4+rke2r1</span> to
<span no id="ch8.t2.b">v1.36.6+rke2r1</span>; the list may show newer ones). Click **Save**.</span>

⏳ Task 3: Watch the rollout
============================

<span lang="en" id="ch8.t3">The cluster goes to **Updating**. Click its name and open the **Machines** tab
to follow the node, or the **Conditions** tab for the details. With one node it takes about two
minutes; with three nodes Rancher does them one by one. Wait until the cluster is **Active** and
shows the new version, then click **Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch8.why">Upgrades stop being a project when the tool that created the cluster also
upgrades it. Rancher's list only offers versions it supports, the upgrade strategy keeps workloads
running on clusters with several nodes, and a snapshot taken first is your rollback.</span>

📚 More information
===================

- <span lang="en" id="ch8.more1">[Upgrading Kubernetes in Rancher](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
- <span lang="en" id="ch8.more2">[RKE2 release notes](https://docs.rke2.io/release-notes/)</span>
