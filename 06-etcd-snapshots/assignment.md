---
slug: etcd-snapshots
type: challenge
title: '<span id="ch7.title" lang="en">⏪ Chapter 6: Time travel with etcd snapshots</span>'
teaser: <span id="ch7.teaser" lang="en">Take a snapshot of a cluster, delete something precious, then bring the whole cluster back to before.</span>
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
⏪ Chapter 6: Time travel with etcd snapshots
============================================

<span lang="en" id="ch7.story">Everything a Kubernetes cluster knows lives in etcd. Rancher can snapshot
etcd for the clusters it created and restore one with a few clicks. On
<span no id="ch7.c">rke2-single</span> there is a namespace called <span no id="ch7.ns">vault</span>
holding a ConfigMap named <span no id="ch7.cm">gold</span>. You are about to lose it, on purpose.</span>

📸 Task 1: Take a snapshot
==========================

<span lang="en" id="ch7.t1">From the **☰** menu, open **Cluster Management** and click
<span no id="ch7.t1.c">rke2-single</span>. Open the **Snapshots** tab and click **Snapshot Now**. After
about a minute a new snapshot appears, its name starting with
<span no id="ch7.t1.n">on-demand</span>, state **Successful**. It is stored on the node itself.</span>

💥 Task 2: Lose the gold
========================

<span lang="en" id="ch7.t2">Open the cluster explorer of <span no id="ch7.t2.c">rke2-single</span>, go to
**Cluster > Projects/Namespaces**, find <span no id="ch7.t2.ns">vault</span>, open its **⋮** menu and
choose **Delete**. Rancher asks you to type the name <span no id="ch7.t2.ns2">vault</span> to confirm;
then click **Delete**. The namespace and the ConfigMap in it are gone.</span>

⏪ Task 3: Restore the snapshot
===============================

<span lang="en" id="ch7.t3.a">Back in **Cluster Management > rke2-single > Snapshots**, open the **⋮** menu
of the snapshot you took in Task 1 and choose **Restore**. Under **Restore Type**, choose **Only etcd**
(it is not the default) and click **Restore**.</span>

<span lang="en" id="ch7.t3.b">The cluster goes into **Updating** while Rancher stops Kubernetes, restores
etcd and starts it again. It takes about four minutes; wait until the cluster is **Active** again.</span>

🔍 Task 4: Check the vault
==========================

<span lang="en" id="ch7.t4">Open the cluster explorer of <span no id="ch7.t4.c">rke2-single</span> again (you
may need to reload the page). The namespace <span no id="ch7.t4.ns">vault</span> is back, with the
ConfigMap <span no id="ch7.t4.cm">gold</span> in it. Click **Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch7.why">A snapshot is the safety net before an upgrade or a risky change. Rancher
schedules snapshots for the clusters it provisions (every 12 hours by default, keeping 5) and can
send them to S3-compatible storage, so you can restore even when a node is lost.</span>

📚 More information
===================

- <span lang="en" id="ch7.more1">[Backing up and restoring RKE2 and K3s clusters](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
