---
slug: compliance
type: challenge
title: '<span id="ch9.title" lang="en">🛡️ Chapter 9: Prove it: Compliance scans</span>'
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
🛡️ Chapter 9: Prove it: Compliance scans
========================================

<span lang="en" id="ch9.story">"Is this cluster hardened?" is a question auditors ask and screenshots do not
answer. Rancher Compliance runs the checks of a CIS Kubernetes benchmark on every node of a
cluster and gives you a report you can read, filter and download. You scan
<span no id="ch9.c">rke2-ha</span>.</span>

🧩 Task 1: Install Rancher Compliance
=====================================

<span lang="en" id="ch9.t1">In the cluster explorer of <span no id="ch9.t1.c">rke2-ha</span>, open
**Apps > Charts**, search for **Compliance**, open **Rancher Compliance** and click **Install**. Keep
the defaults and install. When the Helm log shows <span no id="ch9.t1.ok">SUCCESS</span>, a
**Compliance** entry appears in the left menu.</span>

🔍 Task 2: Run a scan
=====================

<span lang="en" id="ch9.t2">Open **Compliance > Scans** and click **Create**. As the scan profile choose
<span no id="ch9.t2.p">rke2-cis-2.0-profile</span> (or the newest <span no id="ch9.t2.p2">rke2-cis</span>
profile in the list) and click **Create**. The scan runs on all three nodes and finishes in about
two minutes.</span>

📋 Task 3: Read the report
==========================

<span lang="en" id="ch9.t3">Open the finished scan. The summary counts the checks that passed, failed,
gave a warning or do not apply. Filter on **Fail** and open one of the failed checks: it says what
was tested, what was found and how to fix it. Most failures on this lab cluster come from settings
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
