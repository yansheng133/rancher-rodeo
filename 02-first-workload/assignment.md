---
slug: first-workload
type: challenge
title: '<span id="ch2.title" lang="en">🚀 Chapter 2: Your first workload</span>'
teaser: <span id="ch2.teaser" lang="en">Deploy a web server from a form, read its logs, open a shell inside it and scale it out.</span>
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
🚀 Chapter 2: Your first workload
=================================

<span lang="en" id="ch2.story">A cluster is only interesting once something runs on it. In this chapter
you deploy a small web server on <span no id="ch2.k3s">k3s-single</span> without writing any YAML:
Rancher's forms write it for you.</span>

🧭 Task 1: Open the cluster
===========================

<span lang="en" id="ch2.t1">From the **☰** menu, under **Explore Cluster**, choose
<span no id="ch2.t1.c">k3s-single</span>. This is the cluster explorer: everything that runs in
this one cluster, grouped in the menu on the left.</span>

📦 Task 2: Create a Deployment
==============================

<span lang="en" id="ch2.t2.a">In the left menu, open **Workloads > Deployments** and click **Create**.
Fill in the form:</span>

| <span lang="en" id="ch2.t2.f">Field</span> | <span lang="en" id="ch2.t2.v">Value</span> |
|---|---|
| <span lang="en" id="ch2.t2.ns">Namespace</span> | <span lang="en" id="ch2.t2.nsv">**Create a new Namespace**, named <span no id="ch2.ns">rodeo</span></span> |
| <span lang="en" id="ch2.t2.name">Name</span> | <span no id="ch2.name">web</span> |
| <span lang="en" id="ch2.t2.rep">Replicas</span> | <span no id="ch2.rep">2</span> |
| <span lang="en" id="ch2.t2.img">Container Image</span> | <span no id="ch2.img">nginx:1.29-alpine</span> |

<span lang="en" id="ch2.t2.b">Click **Create**. Within a few seconds the Deployment shows
**Active** and 2 of 2 Pods are running.</span>

📜 Task 3: Read the logs
========================

<span lang="en" id="ch2.t3">Click the Deployment <span no id="ch2.t3.n">web</span> to see its Pods.
On one Pod, open the **⋮** menu and choose **View Logs**. You see the nginx start-up lines.
Close the log window when you are done.</span>

🐚 Task 4: Open a shell in a container
======================================

<span lang="en" id="ch2.t4.a">On the same Pod, open **⋮ > Execute Shell**. A terminal opens inside the
container, right in your browser. Run:</span>

```
nginx -v
```

<span lang="en" id="ch2.t4.b">It prints the nginx version. Close the shell window.</span>

📈 Task 5: Scale out
====================

<span lang="en" id="ch2.t5">Back on the Deployment page, click **+** next to the Pod count until it shows
<span no id="ch2.t5.n">3</span>. Rancher starts one more Pod. Then click **Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch2.why">The forms, logs and shell work the same on every cluster Rancher manages, so
a developer does not need a kubeconfig per cluster to deploy and debug. Everything you clicked is
still plain Kubernetes: **⋮ > Edit YAML** on the Deployment shows what Rancher wrote.</span>

📚 More information
===================

- <span lang="en" id="ch2.more1">[Workloads and Pods in Rancher](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
