# shellcheck shell=sh
latest=""
for i in $(seq "${RETRIES}"); do
  latest="$(latest_revision)" && [ -n "${latest}" ] && break
  echo "API not reachable (${i}/${RETRIES})"
  sleep 10
done

if [ -z "${latest}" ]; then
  echo "WARNING: latest revision unknown, starting as is"
elif is_current "${latest}"; then
  echo "up to date (${POD_REVISION})"
else
  echo "outdated (${POD_REVISION}, latest ${latest##*-}), deleting ${POD_NAME}"
  kc delete pod "${POD_NAME}" --wait=false && { sleep 600; exit 1; }
  echo "WARNING: delete failed, starting as is"
fi
