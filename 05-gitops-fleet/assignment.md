---
slug: gitops-fleet
type: challenge
title: '<span id="ch5.title" lang="en">🔁 Chapter 5: GitOps with Continuous Delivery</span>'
teaser: <span id="ch5.teaser" lang="en">Let a Git repository drive two clusters at once, then watch Rancher catch and undo a change made by hand.</span>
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
🔁 Chapter 5: GitOps with Continuous Delivery
=============================================

<span lang="en" id="ch5.story">Clicking is fine for one cluster. For many, you want Git to say what runs
where, and something to make it so. Rancher's **Continuous Delivery** (Fleet) watches a Git
repository and deploys it to every cluster that matches a selector, here the two clusters you
labelled <span no id="ch5.lbl">stage=lab</span> in Chapter 1.</span>

📥 Task 1: Add a Git repository
===============================

<span lang="en" id="ch5.t1.a">From the **☰** menu choose **Continuous Delivery**. Check that the workspace
selector at the top shows <span no id="ch5.t1.ws">fleet-default</span>, open **Resources > Git Repos** and
click **Add Repository**. A wizard opens with four steps: **Metadata**, **Repository details**,
**Target details** and **Advanced**. Fill in the first two (click **Next** between steps; for the
path, click **Add Path**):</span>

| <span lang="en" id="ch5.t1.f">Field</span> | <span lang="en" id="ch5.t1.v">Value</span> |
|---|---|
| <span lang="en" id="ch5.t1.n">Name</span> | <span no id="ch5.t1.nv">guestbook</span> |
| <span lang="en" id="ch5.t1.u">Repository URL</span> | <span no id="ch5.t1.uv">https://github.com/rancher/fleet-examples</span> |
| <span lang="en" id="ch5.t1.b">Branch Name</span> | <span no id="ch5.t1.bv">master</span> |
| <span lang="en" id="ch5.t1.p">Paths</span> | <span no id="ch5.t1.pv">simple</span> |

<span lang="en" id="ch5.t1.c">On **Target details**, under **Deploy To**, choose **Manually selected
clusters**. Under **Select by labels**, click **Add cluster selector** and enter the label
<span no id="ch5.t1.k">stage</span> with the value <span no id="ch5.t1.val">lab</span> (keep the operator
**in list**). The box on the right now lists the two RKE2 clusters. In **Target Namespace**, enter
<span no id="ch5.t1.tns">guestbook</span>. Click **Next**, leave **Advanced** as it is and click
**Create**.</span>

👀 Task 2: Watch it roll out
============================

<span lang="en" id="ch5.t2">Open the Git repo <span no id="ch5.t2.n">guestbook</span>. Within a minute it
shows **Active** with 2 of 2 clusters ready. Open
<span no id="ch5.t2.c">rke2-single</span> in the cluster explorer and look at **Workloads > Deployments**
in the namespace <span no id="ch5.t2.ns">guestbook</span>: the
<span no id="ch5.t2.d">frontend</span> and the two <span no id="ch5.t2.r">redis</span> Deployments came
from Git, not from you.</span>

✋ Task 3: Change something by hand
===================================

<span lang="en" id="ch5.t3">On <span no id="ch5.t3.c">rke2-single</span>, scale the Deployment
<span no id="ch5.t3.d">frontend</span> from 3 to 5 Pods with the **+** button. Go back to
**Continuous Delivery > Git Repos**: within half a minute <span no id="ch5.t3.n">guestbook</span> turns
**Not Ready** with 1 of 2 clusters ready. Open it and look at the **Resources** tab:
<span no id="ch5.t3.d2">frontend</span> on <span no id="ch5.t3.c2">rke2-single</span> is **Modified**. Fleet
noticed that the cluster no longer matches Git.</span>

🧹 Task 4: Let Git win
======================

<span lang="en" id="ch5.t4">In **Git Repos**, open the **⋮** menu of <span no id="ch5.t4.n">guestbook</span>
and choose **Edit Config**. The same wizard opens: click **Next** up to **Advanced**, tick
**Enable self-healing** under **Resource Handling** and click **Save**. Fleet scales
<span no id="ch5.t4.d">frontend</span> back to 3 Pods and the repo returns to 2 of 2 ready. Click
**Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch5.why">With GitOps the Git history is the change log: who changed what, when, and how
to roll it back. Fleet ships with Rancher and scales from two clusters to thousands; a label
decides which clusters get what, so a new cluster with the right label simply receives its apps.</span>

📚 More information
===================

- <span lang="en" id="ch5.more1">[Fleet documentation](https://fleet.rancher.io/)</span>
- <span lang="en" id="ch5.more2">[fleet-examples on GitHub](https://github.com/rancher/fleet-examples)</span>
