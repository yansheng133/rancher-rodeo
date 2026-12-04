---
slug: welcome
type: challenge
title: '<span id="ch1.title" lang="en">🤠 Chapter 1: Welcome to the Rancher rodeo</span>'
teaser: <span id="ch1.teaser" lang="en">Log in to SUSE Rancher Prime, meet the three clusters it runs for you and tag the two that will ride together later.</span>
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
timelimit: 900
---
🤠 Chapter 1: Welcome to the Rancher rodeo
==========================================

<span lang="en" id="ch1.story1">Welcome to the rodeo. In this lab you have your own SUSE Rancher Prime,
and it already runs three Kubernetes clusters for you. One person, one Rancher, many clusters:
that is the whole idea.</span>

<span lang="en" id="ch1.story2">Over the next chapters you will deploy apps, publish them, share a cluster
between teams, let Git drive two clusters, back up, upgrade and audit them, all from one place.</span>

🔐 Credentials
==============

<span lang="en" id="ch1.creds">Open **Credentials** in the header of this page. Log in to Rancher with the
user <span no id="ch1.user">admin</span> and the password shown there.</span>

🔑 Task 1: Log in
=================

<span lang="en" id="ch1.t1.a">Open the **SUSE Rancher Prime** tab and log in. You land on the **Home** page,
which lists every cluster this Rancher manages.</span>

🗺️ Task 2: Meet your clusters
=============================

<span lang="en" id="ch1.t2.a">Open the **☰** menu at the top left and choose **Cluster Management**.
You should see three clusters in the **Active** state, plus <span no id="ch1.local">local</span>,
the cluster Rancher itself runs on:</span>

| <span lang="en" id="ch1.t2.col1">Cluster</span> | <span lang="en" id="ch1.t2.col2">Distribution</span> | <span lang="en" id="ch1.t2.col3">Nodes</span> |
|---|---|---|
| <span no id="ch1.c1">k3s-single</span> | <span no id="ch1.d1">K3s</span> | 1 |
| <span no id="ch1.c2">rke2-single</span> | <span no id="ch1.d2">RKE2</span> | 1 |
| <span no id="ch1.c3">rke2-ha</span> | <span no id="ch1.d3">RKE2</span> | 3 |

<span lang="en" id="ch1.t2.b">Click a cluster name and look around: its nodes, its Kubernetes version
and the **Machines** list. Rancher created all three clusters for you, so it can also upgrade,
back up and scale them.</span>

🏷️ Task 3: Tag your RKE2 clusters
=================================

<span lang="en" id="ch1.t3.a">Labels on clusters let Rancher pick clusters by what they are, not by
name. You will use this label in Chapter 5.</span>

<span lang="en" id="ch1.t3.b">In **Cluster Management**, on the row of <span no id="ch1.t3.c1">rke2-single</span>,
open the **⋮** menu and choose **Edit Config**. The yellow note about reprovisioning does not
apply here: a label changes nothing on the nodes. Under **Cluster Configuration**, choose
**Labels & Annotations** in the list on the left. In the **Labels** part (not **Annotations**),
click **Add Label**, enter the key <span no id="ch1.t3.key">stage</span> and the value
<span no id="ch1.t3.val">lab</span>, then click **Save**.</span>

<span lang="en" id="ch1.t3.c">Do the same for <span no id="ch1.t3.c2">rke2-ha</span>. Leave
<span no id="ch1.t3.c3">k3s-single</span> without the label. Then click **Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch1.why">Rancher gives you one login, one place and one way of working for every
cluster, wherever it runs. Labels turn "these three clusters" into "every cluster in the lab
stage", which is how you manage ten or a thousand clusters the same way.</span>

📚 More information
===================

- <span lang="en" id="ch1.more1">[Rancher Prime documentation](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
