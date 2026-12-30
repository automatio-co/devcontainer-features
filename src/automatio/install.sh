#!/bin/sh
# Installs the automatio command from its GitHub release and checks its checksum.
set -eu

fail() {
  echo "automatio: $1" >&2
  exit 1
}

[ "$(id -u)" = 0 ] || fail "a feature is installed as root"
version="${VERSION:-latest}"
version="${version#v}"
case "$version" in
  latest) from=https://github.com/automatio-co/cli/releases/latest/download ;;
  *[!0-9.]* | '') fail "\"$version\" is not a version such as 1.1.0" ;;
  *) from="https://github.com/automatio-co/cli/releases/download/v$version" ;;
esac
case "$(uname -m)" in
  x86_64 | amd64) arch=amd64 ;;
  aarch64 | arm64) arch=arm64 ;;
  *) fail "there is no build for $(uname -m)" ;;
esac

certificates() {
  [ -e /etc/ssl/certs/ca-certificates.crt ] || [ -e /etc/pki/tls/certs/ca-bundle.crt ]
}
if ! command -v curl >/dev/null 2>&1 || ! certificates; then
  if command -v apt-get >/dev/null 2>&1; then
    apt-get update
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends curl ca-certificates
    rm -rf /var/lib/apt/lists/*
  elif command -v apk >/dev/null 2>&1; then
    apk add --no-cache curl ca-certificates
  elif command -v dnf >/dev/null 2>&1; then
    dnf install -y curl ca-certificates
  else
    fail "needs curl and ca-certificates"
  fi
fi

archive="automatio_linux_$arch.tar.gz"
work="$(mktemp -d)"
cd "$work"
curl -fsSL --retry 3 -o "$archive" "$from/$archive" || fail "could not load $from/$archive"
curl -fsSL --retry 3 -o checksums.txt "$from/checksums.txt" || fail "could not load $from/checksums.txt"
grep " $archive\$" checksums.txt > wanted || fail "checksums.txt does not name $archive"
sha256sum -c wanted || fail "the checksum of $archive is wrong; nothing was installed"
tar -xzf "$archive" automatio
install -m 755 automatio /usr/local/bin/automatio
cd /
rm -rf "$work"

# Shell completion where the shells look for it.
mkdir -p /etc/bash_completion.d /usr/local/share/zsh/site-functions
automatio completion bash > /etc/bash_completion.d/automatio
automatio completion zsh > /usr/local/share/zsh/site-functions/_automatio
automatio --version
