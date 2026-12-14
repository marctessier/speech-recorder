#!/usr/bin/env bash
# Sets up your site's Supabase project, or checks it, using the release of the
# EveryVoice SpeechRecorder named in speech-recorder-version:
#
#   ./setup.sh            set up or update the project, then print a report
#   ./setup.sh --check    only print the report; changes nothing
#
# Run it again after changing speech-recorder-version, to apply that release's
# database changes. It needs the Supabase CLI (logged in with `supabase login`),
# Node, curl, unzip and openssl. See ./setup.sh --help for more options.
set -euo pipefail
cd "$(dirname "$0")"

version="$(tr -d '[:space:]' < speech-recorder-version)"
work=".speech-recorder"
release="${work}/${version}"

# Download the release once per version.
if [[ ! -d "$release" ]]; then
  mkdir -p "$work"
  echo "Downloading EveryVoice SpeechRecorder ${version}..."
  curl -fsSL -o "${work}/release.zip" \
    "https://github.com/EveryVoiceTTS/SpeechRecorder/releases/download/${version}/speech-recorder-${version}.zip"
  unzip -q -o "${work}/release.zip" -d "$work"
  mv "${work}/speech-recorder-${version}" "$release"
  rm "${work}/release.zip"
fi

# Remember the project between versions, so it's only asked for once.
ref_args=()
if [[ -f "${work}/project-ref" ]]; then
  ref_args=(--project-ref "$(cat "${work}/project-ref")")
fi

# The site's GitHub Pages address, worked out from this repository's address on
# GitHub. A custom domain is reached through it, as github.io redirects there.
site_url=""
remote="$(git remote get-url origin 2> /dev/null || true)"
if [[ "$remote" =~ github\.com[:/]([^/]+)/([^/]+)$ ]]; then
  owner="$(tr '[:upper:]' '[:lower:]' <<< "${BASH_REMATCH[1]}")"
  repo="${BASH_REMATCH[2]%.git}"
  if [[ "$(tr '[:upper:]' '[:lower:]' <<< "$repo")" == "${owner}.github.io" ]]; then
    site_url="https://${owner}.github.io"
  else
    site_url="https://${owner}.github.io/${repo}"
  fi
fi

# With --check, also check the published site.
site_args=()
if [[ -n "$site_url" && " $* " == *" --check "* && " $* " != *" --site "* ]]; then
  site_args=(--site "$site_url")
fi

status=0
(cd "$release" && ./setup-site.sh --config ../../config/community-config.yaml \
  "${ref_args[@]+"${ref_args[@]}"}" "${site_args[@]+"${site_args[@]}"}" "$@") || status=$?

if [[ -f "${release}/supabase/.temp/project-ref" ]]; then
  cp "${release}/supabase/.temp/project-ref" "${work}/project-ref"
fi

if [[ -n "$site_url" && " $* " != *" --check "* ]]; then
  echo
  echo "Next: commit and push config/ to publish the site:"
  echo "  git add config && git commit -m \"Set up our site\" && git push"
  echo "It will be at ${site_url}/ (or your custom domain)."
  echo "Then run ./setup.sh --check to check it."
fi
exit $status
