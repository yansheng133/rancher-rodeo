---
slug: ingress-storage
type: challenge
title: '<span id="ch3.title" lang="en">🚪 Chapter 3: Open the doors: Ingress and storage</span>'
teaser: <span id="ch3.teaser" lang="en">Publish your web server with an Ingress and give it a disk that outlives its Pods.</span>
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
🚪 Chapter 3: Open the doors: Ingress and storage
=================================================

<span lang="en" id="ch3.story">Your web server runs, but nobody can reach it, and anything it writes
disappears with its Pods. In this chapter you give it a name on the network and a disk of its own,
still on <span no id="ch3.k3s">k3s-single</span>.</span>

<span lang="en" id="ch3.note">This lab's clusters live on a private network behind the lab host, so you
test the Ingress from the **Terminal** tab, which runs on that host.</span>

🔌 Task 1: Give the Deployment a Service
========================================

<span lang="en" id="ch3.t1.a">In the cluster explorer of <span no id="ch3.t1.c">k3s-single</span>, open
**Workloads > Deployments**, and on <span no id="ch3.t1.d">web</span> choose **⋮ > Edit Config**.
In the container section, find **Networking**, click **Add Port or Service** and set:</span>

| <span lang="en" id="ch3.t1.f">Field</span> | <span lang="en" id="ch3.t1.v">Value</span> |
|---|---|
| <span lang="en" id="ch3.t1.st">Service Type</span> | <span no id="ch3.t1.stv">Cluster IP</span> |
| <span lang="en" id="ch3.t1.n">Name</span> | <span no id="ch3.t1.nv">http</span> |
| <span lang="en" id="ch3.t1.p">Private Container Port</span> | <span no id="ch3.t1.pv">80</span> |

<span lang="en" id="ch3.t1.b">Click **Save**. Rancher creates a Service for the Deployment. You find it
under **Service Discovery > Services**.</span>

🌐 Task 2: Create an Ingress
============================

<span lang="en" id="ch3.t2.a">Open **Service Discovery > Ingresses** and click **Create**:</span>

| <span lang="en" id="ch3.t2.f">Field</span> | <span lang="en" id="ch3.t2.v">Value</span> |
|---|---|
| <span lang="en" id="ch3.t2.ns">Namespace</span> | <span no id="ch3.t2.nsv">rodeo</span> |
| <span lang="en" id="ch3.t2.n">Name</span> | <span no id="ch3.t2.nv">web</span> |
| <span lang="en" id="ch3.t2.h">Request Host</span> | <span no id="ch3.t2.hv">web.rodeo.lab</span> |
| <span lang="en" id="ch3.t2.p">Path</span> | <span no id="ch3.t2.pv">/</span> (Prefix) |
| <span lang="en" id="ch3.t2.s">Target Service</span> | <span no id="ch3.t2.svn">web</span> |
| <span lang="en" id="ch3.t2.sp">Port</span> | <span no id="ch3.t2.svp">80</span> <span lang="en" id="ch3.t2.sv">(the list fills in once the Service is chosen)</span> |

<span lang="en" id="ch3.t2.b">Click **Create**.</span>

🔎 Task 3: Knock on the door
============================

<span lang="en" id="ch3.t3.a">Open the **Terminal** tab and ask the cluster's Ingress controller for
your host name (<span no id="ch3.t3.ip">192.168.122.41</span> is the
<span no id="ch3.t3.c">k3s-single</span> node):</span>

```
curl -H "Host: web.rodeo.lab" http://192.168.122.41/
```

<span lang="en" id="ch3.t3.b">You get the HTML of the nginx welcome page: the request went through the
Ingress, the Service and on to one of your Pods.</span>

💾 Task 4: Claim a disk
=======================

<span lang="en" id="ch3.t4.a">Open **Storage > PersistentVolumeClaims** and click **Create**:</span>

| <span lang="en" id="ch3.t4.f">Field</span> | <span lang="en" id="ch3.t4.v">Value</span> |
|---|---|
| <span lang="en" id="ch3.t4.ns">Namespace</span> | <span no id="ch3.t4.nsv">rodeo</span> |
| <span lang="en" id="ch3.t4.n">Name</span> | <span no id="ch3.t4.nv">web-data</span> |
| <span lang="en" id="ch3.t4.sc">Storage Class</span> | <span no id="ch3.t4.scv">local-path</span> |
| <span lang="en" id="ch3.t4.sz">Request Storage</span> | <span no id="ch3.t4.szv">1 GiB</span> |

<span lang="en" id="ch3.t4.b">Click **Create**. The claim shows **Pending**: that is expected.
<span no id="ch3.t4.lp">local-path</span> only creates the volume once a Pod uses it.</span>

📎 Task 5: Mount the disk
=========================

<span lang="en" id="ch3.t5.a">Edit the Deployment <span no id="ch3.t5.d">web</span> again
(**⋮ > Edit Config**). On the **Pod** tab, open **Storage**, click **Add Volume >
Persistent Volume Claim** and pick <span no id="ch3.t5.pvc">web-data</span> as the claim. Then, on the
**container-0** tab, open **Storage**, click **Select Volume**, choose the volume you just added and
enter this **Mount Point**:</span>

```
/data
```

<span lang="en" id="ch3.t5.b">Click **Save**. Rancher rolls the Pods out again; the claim turns
**Bound**. Then click **Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch3.why">Services, Ingresses and volume claims are how an app becomes reachable and
keeps its data. Rancher shows them per cluster in the same place, and the Storage Class decides
where the data lives: here a folder on the node, in production a storage system such as SUSE
Storage.</span>

📚 More information
===================

- <span lang="en" id="ch3.more1">[Kubernetes Ingress](https://kubernetes.io/docs/concepts/services-networking/ingress/)</span>
- <span lang="en" id="ch3.more2">[Persistent volumes](https://kubernetes.io/docs/concepts/storage/persistent-volumes/)</span>
