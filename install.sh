#!/bin/bash
# Installs MCM on a Mac: downloads the program, checks that it is the right file, connects your AI apps.
# curl -fsSL https://raw.githubusercontent.com/Midast0uch/mcm-memory-download/main/install.sh | bash

# All of it is one function, so that a download that breaks off runs nothing.
install_mcm() {
    local version='0.10.6'
    local sum='722057a8707d23459127b0d5ebd6cd4acc45aff407b0db7f302c4f63360323eb'
    local name='mcm-memory-macos-arm64'
    local from="https://github.com/Midast0uch/mcm-memory-download/releases/download/v$version/$name"
    local program="$HOME/.mcm-memory/bin/mcm-memory"
    local folder file got setup check

    if [ "$(uname -s)" != 'Darwin' ]; then echo 'This installer is for the Mac.'; return 1; fi
    # A terminal under Rosetta says x86_64 on Apple silicon too
    if [ "$(uname -m)" != 'arm64' ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" != '1' ]; then
        echo 'MCM needs a Mac with Apple silicon (M1 or newer).'; return 1
    fi
    if ! [[ "$sum" =~ ^[0-9a-f]{64}$ ]]; then echo 'MCM for the Mac is not released yet. Nothing was installed.'; return 1; fi

    folder="$(mktemp -d "${TMPDIR:-/tmp}/mcm-memory.XXXXXX")" || { echo 'Not installed: no temporary folder.'; return 1; }
    trap 'rm -rf "$folder"' RETURN
    trap 'rm -rf "$folder"; exit 130' INT TERM
    file="$folder/mcm-memory"

    echo "Downloading MCM $version ..."
    if ! curl -fsSL --proto '=https' --proto-redir '=https' -o "$file" "$from"; then
        echo 'Not installed: the download did not work. Please try again.'; return 1
    fi
    got="$(shasum -a 256 "$file" | cut -d ' ' -f 1)"
    if [ "$got" != "$sum" ]; then
        echo 'The download is damaged or not the right file. Nothing was installed. Please try again.'; return 1
    fi

    chmod 755 "$file"
    "$file" setup </dev/null; setup=$?
    echo; echo 'Checking:'
    "$program" doctor </dev/null; check=$?
    echo
    if [ "$setup" -eq 0 ] && [ "$check" -eq 0 ]; then
        echo 'Installed. Now close your AI apps and open them again.'
        echo 'In a new terminal window, run mcm doctor or mcm view.'
        echo 'In Codex, type /hooks once and trust the two MCM entries.'
        return 0
    fi
    echo 'Something did not work, see the lines with [!!] above.'
    return 1
}

install_mcm
