---
slug: projects-quotas
type: challenge
title: '<span id="ch4.title" lang="en">👥 Chapter 4: Teams, quotas and roles</span>'
teaser: <span id="ch4.teaser" lang="en">Give a team its own project, cap what it may use and invite a teammate, without giving away the whole cluster.</span>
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
👥 Chapter 4: Teams, quotas and roles
=====================================

<span lang="en" id="ch4.story">Clusters are shared. A Rancher **project** groups namespaces for one team,
so you can set limits and permissions once for all of them. Your teammate
<span no id="ch4.alice">alice</span> already has a Rancher account; in this chapter you give her a
project on <span no id="ch4.k3s">k3s-single</span> and nothing more.</span>

🗂️ Task 1: Create a project with a quota
========================================

<span lang="en" id="ch4.t1.a">In the cluster explorer of <span no id="ch4.t1.cl">k3s-single</span>, open
**Cluster > Projects/Namespaces** and click **Create Project**. Name it
<span no id="ch4.t1.n">team-web</span>.</span>

<span lang="en" id="ch4.t1.b">On the **Resource Quotas** tab, click **Add Resource** twice, pick each **Resource Type** from its list and set:</span>

| <span lang="en" id="ch4.t1.r">Resource Type</span> | <span lang="en" id="ch4.t1.pl">Project Limit</span> | <span lang="en" id="ch4.t1.nl">Namespace Default Limit</span> |
|---|---|---|
| <span no id="ch4.t1.cpu">CPU Limit</span> | <span no id="ch4.t1.cpuv1">1000</span> mCPUs | <span no id="ch4.t1.cpuv2">500</span> mCPUs |
| <span no id="ch4.t1.mem">Memory Limit</span> | <span no id="ch4.t1.memv1">512</span> MiB | <span no id="ch4.t1.memv2">256</span> MiB |

<span lang="en" id="ch4.t1.c">On the **Container Default Resource Limit** tab, set the CPU limit to
<span no id="ch4.t1.dcpu">100</span> mCPUs, the memory limit to <span no id="ch4.t1.dmem">64</span> MiB,
the CPU reservation to <span no id="ch4.t1.rcpu">50</span> mCPUs and the memory reservation to
<span no id="ch4.t1.rmem">32</span> MiB. Containers that do not say what they need get these values,
so the quota can count them. Click **Create**.</span>

📁 Task 2: Give the team a namespace
====================================

<span lang="en" id="ch4.t2">On the **Projects/Namespaces** page, find the project
<span no id="ch4.t2.p">team-web</span> and click **Create Namespace** in its row. Name the namespace
<span no id="ch4.t2.n">team-web-apps</span> and click **Create**. It gets the namespace default limits
of the project.</span>

🚧 Task 3: Hit the ceiling
==========================

<span lang="en" id="ch4.t3.a">Create a Deployment (**Workloads > Deployments > Create**) in the namespace
<span no id="ch4.t3.ns">team-web-apps</span>, named <span no id="ch4.t3.n">busy</span>, with
<span no id="ch4.t3.r">6</span> replicas and the image <span no id="ch4.t3.i">nginx:1.29-alpine</span>.</span>

<span lang="en" id="ch4.t3.b">Only 4 of the 6 Pods start. Open the Deployment and look at its
**Conditions** or **Recent Events** (the list already shows the Deployment as **Error**, which is expected): the namespace quota of 256 MiB allows four containers of 64 MiB, and
Kubernetes refuses the rest with *exceeded quota*. The team cannot take more than you gave it.</span>

🤝 Task 4: Invite a teammate
============================

<span lang="en" id="ch4.t4">Back on **Projects/Namespaces**, open the **⋮** menu of
<span no id="ch4.t4.p">team-web</span> and choose **Edit Config**. On the **Members** tab, click **Add**,
search for <span no id="ch4.t4.u">alice</span>, choose the role **Member** and click **Add**, then
**Save**. Alice can now deploy in the team's namespaces, and only there. Click **Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch4.why">Projects are a Rancher idea on top of Kubernetes namespaces: one place to set
quotas, default limits and who may do what for a whole team. Rancher turns them into ordinary
ResourceQuotas, LimitRanges and RoleBindings in every namespace of the project.</span>

📚 More information
===================

- <span lang="en" id="ch4.more1">[Projects and namespaces in Rancher](https://documentation.suse.com/cloudnative/rancher-manager/)</span>
