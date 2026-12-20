# shellcheck shell=sh
sa=/var/run/secrets/kubernetes.io/serviceaccount

kc() {
  kubectl --server="https://${KUBERNETES_SERVICE_HOST}:${KUBERNETES_SERVICE_PORT}" \
    --certificate-authority="${sa}/ca.crt" --token="$(cat "${sa}/token")" \
    --namespace="${POD_NAMESPACE}" --request-timeout=10s "$@"
}

latest_revision() {
  kc get controllerrevisions -l "${SELECTOR}" --sort-by=.revision -o name | tail -n 1
}

is_current() {
  [ "$1" = "controllerrevision.apps/${DAEMONSET}-${POD_REVISION}" ]
}
