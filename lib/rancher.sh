# Shared helpers for the chapter scripts (setup / check / solve / cleanup).
#
# The rodeo player runs these as root on the lab host, in the chapter
# directory, with a wiped environment. Rancher runs in the VM at
# 192.168.122.9 (K3s); the downstream clusters are reached through the
# kubeconfig Secrets Rancher keeps for them, read on the Rancher VM (lk/dk
# never write them to disk; the helm-based solves use a root-only temp file
# on the Rancher VM and delete it).
#
# Usage in a chapter script:  . "$(dirname "$0")/../lib/rancher.sh"

RANCHER_VM="${RANCHER_VM:-192.168.122.9}"
LOCAL_KUBECONFIG=/etc/rancher/k3s/k3s.yaml
STATE_DIR=/root/.rancher-rodeo
mkdir -p "$STATE_DIR"

_ssh() {
  ssh -o BatchMode=yes -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
      -o LogLevel=ERROR -o ConnectTimeout=10 "root@${RANCHER_VM}" "$@"
}

# lk ARGS...: kubectl on the Rancher (local) cluster.
lk() {
  _ssh "kubectl --kubeconfig ${LOCAL_KUBECONFIG} $(printf '%q ' "$@")"
}

# dk CLUSTER ARGS...: kubectl on a downstream cluster (k3s-single, rke2-single, rke2-ha).
dk() {
  local c=$1; shift
  _ssh "kubectl --request-timeout=20s --kubeconfig <(kubectl --kubeconfig ${LOCAL_KUBECONFIG} -n fleet-default get secret $(printf '%q' "$c")-kubeconfig -o jsonpath='{.data.value}' | base64 -d) $(printf '%q ' "$@")"
}

# cluster_id NAME: the management cluster id (c-m-xxxxx) behind a cluster name.
cluster_id() {
  lk -n fleet-default get clusters.provisioning.cattle.io "$1" -o jsonpath='{.status.clusterName}'
}

FAILED=0
ok()   { echo "✔ $*"; }
fail() { echo "✘ $*"; FAILED=1; }
finish() {
  if [ "$FAILED" -eq 0 ]; then echo; echo "All done. Well ridden!"; exit 0; fi
  exit 1
}
