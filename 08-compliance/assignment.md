---
slug: compliance
type: challenge
title: '<span id="ch9.title" lang="en">🛡️ Chapter 8: Prove it: Compliance scans</span>'
teaser: <span id="ch9.teaser" lang="en">Scan a cluster against a CIS Kubernetes benchmark profile and find out what failed and why.</span>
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
🛡️ Chapter 8: Prove it: Compliance scans
========================================

<span lang="en" id="ch9.story">"Is this cluster hardened?" is a question auditors ask and screenshots do not
answer. Rancher Compliance runs the checks of a CIS Kubernetes benchmark on every node of a
cluster and gives you a report you can read, filter and download. You scan
<span no id="ch9.c">rke2-ha</span>.</span>

🧩 Task 1: Install Rancher Compliance
=====================================

<span lang="en" id="ch9.t1">In the cluster explorer of <span no id="ch9.t1.c">rke2-ha</span>, open
**Apps > Charts**, search for **Compliance**, open **Rancher Compliance** and click **Install this
version**. Keep the defaults: click **Next**, then **Install**. Rancher takes you to **Installed Apps**;
about a minute later a **Compliance** entry appears in the left menu (reload the page if it does not).</span>

🔍 Task 2: Run a scan
=====================

<span lang="en" id="ch9.t2">Open **Compliance > Scans** and click **Create**. The **Profile** list already
shows <span no id="ch9.t2.p">rke2-cis-2.0-profile</span>, the newest <span no id="ch9.t2.p2">rke2-cis</span>
profile: keep it and click **Create**. The scan runs on all three nodes and finishes in about
two minutes.</span>

📋 Task 3: Read the report
==========================

<span lang="en" id="ch9.t3">The scan shows **Fail** in red once it is done: that is expected on a cluster
nobody hardened. Open it. The summary counts the checks that passed, failed, gave a warning or do
not apply, and the failed checks come first in the list. Click **>** on one of them: it shows how to
fix it and the result on each node. Most failures on this lab cluster come from settings
a hardened profile expects and a test cluster does not need. Click **Check my work**.</span>

💼 Why it matters
=================

<span lang="en" id="ch9.why">Compliance turns "we think it is hardened" into a report you can rerun after
every change, schedule, and hand to an auditor. It runs the same way on every cluster Rancher
manages, so you can compare them side by side.</span>

📚 More information
===================

- <span lang="en" id="ch9.more1">[CIS Kubernetes Benchmarks](https://www.cisecurity.org/benchmark/kubernetes)</span>
- <span lang="en" id="ch9.more2">[RKE2 hardening guide](https://docs.rke2.io/security/hardening_guide)</span>
