#!/usr/bin/env bash
# Install a reviewed Tidal Glass checkout in the current user's Omarchy session.
set -euo pipefail

repo=$(git -C "$(dirname -- "$0")" rev-parse --show-toplevel)
plugin_id=io.github.acr-sed.tidal-glass
config="$HOME/.config"
theme="$config/omarchy/themes/tidal-glass"
plugin="$config/omarchy/plugins/$plugin_id"
look="$config/hypr/looknfeel.lua"
glass="$config/hypr/tidal-glass.lua"
hook="$config/omarchy/hooks/theme-set.d/tidal-glass-fonts"
load='dofile(os.getenv("HOME") .. "/.config/hypr/tidal-glass.lua")'
origin=$(git -C "$repo" remote get-url origin)
revision=$(git -C "$repo" rev-parse HEAD)

fail() { echo "$*" >&2; exit 1; }

# Finish compatibility checks before touching any live configuration.
[[ -f $look && ! -L $look ]] || fail "Expected a regular file at $look."
if [[ -e $glass || -L $glass ]]; then
  [[ -f $glass && ! -L $glass ]] || fail "Expected a regular file at $glass."
  if ! cmp -s "$repo/extras/tidal-glass.lua" "$glass"; then
    # Only migrate the unmodified fragment shipped in 0.2.0.
    previous_glass_sha=4cd48f70c36b7964eb6cc1af319078dd8f22892a37ea1575afdfea2956f81499
    [[ $(sha256sum < "$glass") == "$previous_glass_sha  -" ]] ||
      fail "Custom glass settings at $glass. Merge extras/tidal-glass.lua manually."
  fi
fi
if [[ -e $hook || -L $hook ]]; then
  [[ -f $hook && ! -L $hook ]] && cmp -s "$repo/typography/tidal-glass-fonts" "$hook" ||
    fail "An existing $hook differs from this version."
fi
omarchy plugin validate "$repo"
[[ $(omarchy-shell shell ping) == ok ]] || fail "Run this inside the current Omarchy desktop session."
hyprctl configerrors
previous=$(omarchy theme current)
for dest in "$theme" "$plugin"; do
  if [[ -e $dest || -L $dest ]]; then
    [[ ! -L $dest && -d $dest/.git ]] &&
      [[ $(git -C "$dest" rev-parse HEAD) == "$revision" ]] &&
      [[ -z $(git -C "$dest" status --porcelain) ]] ||
      fail "Existing installation at $dest differs. Review it before retrying."
  fi
done

for dest in "$theme" "$plugin"; do
  if [[ ! -d $dest ]]; then
    mkdir -p -- "$(dirname -- "$dest")"
    git clone --no-hardlinks -- "$repo" "$dest"
    git -C "$dest" remote set-url origin "$origin"
  fi
done
if ! cmp -s "$repo/extras/tidal-glass.lua" "$glass"; then
  stage=$(mktemp -- "$glass.tmp.XXXXXXXX")
  trap 'rm -f -- "$stage"' EXIT
  install -m 0644 -- "$repo/extras/tidal-glass.lua" "$stage"
  mv -T -- "$stage" "$glass"
  trap - EXIT
fi
if ! grep -Fxq -- "$load" "$look"; then
  backup=$(mktemp -- "$look.tidal-glass.XXXXXXXX")
  cp -p -- "$look" "$backup"
  printf 'Saved %s\n' "$backup"
  printf '\n%s\n' "$load" >> "$look"
fi

if [[ ! -e $hook ]]; then
  omarchy hook install theme-set "$theme/typography/tidal-glass-fonts"
fi

printf 'Previous theme: %s\n' "$previous"
omarchy theme set tidal-glass
hyprctl reload
errors=$(hyprctl configerrors)
if [[ -n ${errors//[[:space:]]/} ]]; then
  printf '%s\n' "$errors" >&2
  if [[ $previous != "Tidal Glass" ]]; then omarchy theme set "$previous"; fi
  fail "Hyprland reported configuration errors. Review $look and the backup above."
fi
omarchy-shell shell rescanPlugins >/dev/null
for ((attempt=0; attempt<30; ++attempt)); do
  if omarchy plugin list --json | jq -e --arg id "$plugin_id" 'any(.[]; .id == $id)' >/dev/null; then
    break
  fi
  sleep 0.2
done
omarchy plugin enable "$plugin_id" --section left
[[ $(omarchy theme current) == "Tidal Glass" ]] || fail "Theme activation could not be verified."
jq -e --arg id "$plugin_id" 'any(.bar.layout.left[]; (.id? // .) == $id)' "$config/omarchy/shell.json" >/dev/null ||
  fail "Widget placement could not be verified."
echo "Tidal Glass is active. Click the three-color lens on the left to open the theme picker."
