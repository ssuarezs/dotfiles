#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "macOS defaults skipped: not running on macOS"
  exit 0
fi

# Cmd+Tab (Dock) and Cmd+Q (app menu) are not symbolic hotkeys, so they keep working.
readonly SYSTEM_HOTKEY_IDS=(
  7 8 9 10 11 12 13
  15 16 17 18 19 20 21 22 23 24 25 26 27
  28 29 30 31 32 33 34 35 36 37
  52 53 54 57 59 60 61 64 65
  79 80 81 82 98
  118 119 120 121 122 123 124 125 126 127 128 129 130 131 132 133
  159 160 162 163 164 175 179 184 190 222
  233 235 237 238 239 240 241 242 243 244 245 246 247 248 249 250 251
  256 257 258 260
)

configure_dock() {
  defaults write com.apple.dock autohide -bool true
  defaults write com.apple.dock autohide-delay -float 0.1
  defaults write com.apple.dock autohide-time-modifier -float 0.5
  defaults write com.apple.dock mineffect -string scale
  defaults write com.apple.dock tilesize -int 70
  defaults write com.apple.dock magnification -bool true
  defaults write com.apple.dock largesize -int 78
  defaults write com.apple.dock launchanim -bool true
  defaults write com.apple.dock show-recents -bool false
  defaults write com.apple.dock orientation -string bottom
}

disable_system_hotkeys() {
  local hotkey_id
  for hotkey_id in "${SYSTEM_HOTKEY_IDS[@]}"; do
    defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$hotkey_id" '<dict><key>enabled</key><false/></dict>'
  done
  /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u || true
}

configure_keyboard() {
  defaults write NSGlobalDomain KeyRepeat -int 2
  defaults write NSGlobalDomain InitialKeyRepeat -int 15
}

configure_finder() {
  defaults write NSGlobalDomain AppleShowAllExtensions -bool true
  defaults write com.apple.finder ShowPathbar -bool true
  defaults write com.apple.finder AppleShowAllFiles -bool true
  defaults write com.apple.finder ShowRecentTags -bool false
  defaults write com.apple.finder NewWindowTarget -string "PfLo"
  defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/Downloads/"
}

mute_startup_chime() {
  if nvram StartupMute 2>/dev/null | grep -q '%01'; then
    echo "✓ startup chime (already muted)"
  elif [[ -t 0 ]] || sudo -n true 2>/dev/null; then
    sudo nvram StartupMute=%01
  else
    echo "! startup chime not muted: no terminal for sudo, run 'sudo nvram StartupMute=%01'" >&2
  fi
}

restart_affected_apps() {
  killall Dock Finder SystemUIServer 2>/dev/null || true
}

configure_dock
disable_system_hotkeys
configure_keyboard
configure_finder
restart_affected_apps
mute_startup_chime

echo "✓ macOS defaults applied (key repeat changes need a logout)"
