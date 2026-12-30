#!/usr/bin/env bash
# Credential-free checks. Runs every step, then exits non-zero if any failed.
# Never deploys, and blanks service credentials so .env.local cannot reach live services.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

[ -d node_modules ] || { echo "Run scripts/agent-setup.sh first." >&2; exit 1; }
export SUPABASE_URL="" NEXT_PUBLIC_SUPABASE_URL="" SUPABASE_SECRET_KEY="" SUPABASE_SERVICE_ROLE_KEY=""
export YOUCAM_API_KEY="" DATABASE_URL="" BEAUTYPROOF_SESSION_SECRET=""
export NEXT_TELEMETRY_DISABLED=1 WRANGLER_SEND_METRICS=false

failed=()
step() {
  local name="$1"; shift
  echo; echo "== $name"
  if "$@"; then echo "PASS $name"; else echo "FAIL $name"; failed+=("$name"); fi
}

# Serves the app with next dev, which works even when the production build is blocked.
smoke() {
  local port log pid ok=1 path env_types
  env_types="$(cat next-env.d.ts)" # next dev rewrites this tracked file; restored below
  port="$(node -e 'const s=require("net").createServer().listen(0,"127.0.0.1",()=>{console.log(s.address().port);s.close()})')"
  log="$(mktemp)"
  node node_modules/next/dist/bin/next dev -H 127.0.0.1 -p "$port" >"$log" 2>&1 &
  pid=$!
  for _ in $(seq 1 60); do
    curl --noproxy 127.0.0.1 -fs -o /dev/null "http://127.0.0.1:$port/api/health" && { ok=0; break; }
    kill -0 "$pid" 2>/dev/null || break
    sleep 1
  done
  if [ "$ok" -eq 0 ]; then
    curl --noproxy 127.0.0.1 -fs "http://127.0.0.1:$port/api/health" | grep -q '"activeMode":"memory"' \
      && echo "memory persistence confirmed" || { echo "expected memory persistence"; ok=1; }
    for path in /demo /app /app/data-sources /proof-map /brand/campaigns; do
      curl --noproxy 127.0.0.1 -fsL -o /dev/null -w "%{http_code} $path\n" "http://127.0.0.1:$port$path" || ok=1
    done
  fi
  kill "$pid" 2>/dev/null; wait "$pid" 2>/dev/null
  [ "$ok" -eq 0 ] || tail -30 "$log"
  rm -f "$log"
  printf '%s\n' "$env_types" >next-env.d.ts
  return "$ok"
}

step lint npm run lint
step typecheck npm run typecheck
step test npm test
step seed npm run seed
step build npm run build
step smoke smoke

echo
if [ "${#failed[@]}" -gt 0 ]; then echo "Failed: ${failed[*]}"; exit 1; fi
echo "All checks passed."
