# shellcheck shell=sh
trap 'exit 0' TERM INT
while :; do
  latest="$(latest_revision)"
  if [ -n "${latest}" ] && ! is_current "${latest}" && [ ! -e "${SENTINEL}" ]; then
    echo "outdated (${POD_REVISION}, latest ${latest##*-}), requesting reboot"
    touch "${SENTINEL}"
  fi
  sleep "${INTERVAL}" &
  wait $!
done
