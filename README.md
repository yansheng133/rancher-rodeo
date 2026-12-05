# Rancher Rodeo: a SUSE Rancher Prime workshop track

> **繁體中文版（zh-TW 分支）**
>
> 這個分支是本工作坊的台灣繁體中文版。八個章節（`NN-*/assignment.md`）的說明文字已翻成繁體中文，檔案結構與 `<span id="...">` 的 id 都和英文版（`main`）一致；`<span no>` 裡的內容、指令與程式碼區塊保持英文原樣。Rancher 介面本身是英文，所以文中以粗體標示的按鈕、選單與欄位名稱也保留英文，方便您對照畫面操作。設定 player 時，把 `--track-ref` 指向本分支的 commit 即可使用繁中版。
>
> 這套教材沒有 Monitoring 章節：Rancher v2.15 的目錄（catalog）不再列出 Monitoring chart，而且這個設定檔的 RKE2 節點每台只有 2 vCPU、4 GiB 記憶體，Monitoring 加上其他章節的應用程式會把節點的記憶體吃光。
>
> 以下為英文原文說明。

Eight hands-on chapters for the `rancher` profile of [rodeo-cli](https://github.com/avaleror/rodeo-cli):
SUSE Rancher Prime on K3s managing three downstream clusters (`k3s-single`, `rke2-single`,
`rke2-ha`). Students follow the chapters in the rodeo player; each chapter has a check that
tells them what is still missing.

| # | Chapter | Cluster | Minutes |
|---|---|---|---|
| 1 | Welcome to the Rancher rodeo | local, `rke2-single`, `rke2-ha` | 10 |
| 2 | Your first workload | `k3s-single` | 20 |
| 3 | Open the doors: Ingress and storage | `k3s-single` | 20 |
| 4 | Teams, quotas and roles | `k3s-single` | 20 |
| 5 | GitOps with Continuous Delivery | `rke2-single`, `rke2-ha` | 25 |
| 6 | Time travel with etcd snapshots | `rke2-single` | 20 |
| 7 | Upgrade without fear | `rke2-single` | 15 |
| 8 | Prove it: Compliance scans | `rke2-ha` | 15 |

About 2 h 25 min in total. A 2-hour cut: chapters 1, 2, 3, 5, 6 and 7. Chapter 8 is
independent of the rest.

There is no Monitoring chapter: Rancher v2.15 no longer lists the Monitoring chart in the catalog,
and on this profile's RKE2 nodes (2 vCPU, 4 GiB each) Monitoring next to the other chapters' apps
runs the nodes out of memory.

## Languages

`main` holds the English source. Each translation lives in a branch named after its language
(`zh-TW`), with the same files and the same `<span id="...">` ids; text inside `<span no>`,
commands and code blocks stay identical to English. Pick the language when you set up the
player by pinning that branch's commit.

## Running it

```bash
rodeo up --profile rancher --target aws
sudo rodeo player setup --profile rancher --track-repo https://github.com/yansheng133/rancher-rodeo --track-ref <commit>
sudo rodeo player link     # the student's lab link
sudo rodeo player test     # solves every chapter in order: run it last
```

On a fleet: `rodeo fleet up -f workshop.yaml --track-ref <commit>` with `lab.profile: rancher`.

## Layout

- `NN-slug/assignment.md`: the chapter. Top-level headings make the player's cover
  (`Chapter N: ...`), steps (`Task N: ...`), "Why it matters" and "More information".
- `NN-slug/setup-kvm-host`, `check-kvm-host`, `solve-kvm-host`: run as root on the lab host by
  the player. They reach Rancher at `192.168.122.9` over SSH (`lib/rancher.sh`).
- Chapters run in order: chapter 3 builds on chapter 2, chapter 5 uses the labels from
  chapter 1, chapter 7 follows the snapshot of chapter 6.

## License

GPL-3.0, like rodeo-cli.
