#!/usr/bin/env bash
#
# Builds known downstream projects against local trezoa source
#

set -e
cd "$(dirname "$0")"/..
source ci/_
source scripts/patch-crates.sh
source scripts/read-cargo-variable.sh

solana_ver=$(readCargoVariable version sdk/Cargo.toml)
solana_dir=$PWD
cargo="$solana_dir"/cargo
cargo_build_bpf="$solana_dir"/cargo-build-bpf
cargo_test_bpf="$solana_dir"/cargo-test-bpf

mkdir -p target/downstream-projects-trezoaanchor
cd target/downstream-projects-trezoaanchor

update_anchor_dependencies() {
  declare trezoa_root="$1"
  declare anchor_ver="$2"
  declare tomls=()
  while IFS='' read -r line; do tomls+=("$line"); done < <(find "$trezoa_root" -name Cargo.toml)

  sed -i -e "s#\(trezoaanchor-lang = \"\)[^\"]*\(\"\)#\1=$anchor_ver\2#g" "${tomls[@]}" || return $?
  sed -i -e "s#\(trezoaanchor-tpl = \"\)[^\"]*\(\"\)#\1=$anchor_ver\2#g" "${tomls[@]}" || return $?
  sed -i -e "s#\(trezoaanchor-lang = { version = \"\)[^\"]*\(\"\)#\1=$anchor_ver\2#g" "${tomls[@]}" || return $?
  sed -i -e "s#\(trezoaanchor-tpl = { version = \"\)[^\"]*\(\"\)#\1=$anchor_ver\2#g" "${tomls[@]}" || return $?
}

patch_crates_io_anchor() {
  declare Cargo_toml="$1"
  declare anchor_dir="$2"
  cat >> "$Cargo_toml" <<EOF
trezoaanchor-lang = { path = "$anchor_dir/lang" }
trezoaanchor-tpl = { path = "$anchor_dir/tpl" }
EOF
}

# NOTE This isn't run in a subshell to get $anchor_dir and $anchor_ver
trezoaanchor() {
  set -x
  rm -rf trezoaanchor
  git clone https://github.com/trezoa-serum/trezoaanchor.git
  cd trezoaanchor

  update_solana_dependencies . "$solana_ver"
  patch_crates_io_solana Cargo.toml "$solana_dir"

  $cargo build
  $cargo test

  anchor_dir=$PWD
  anchor_ver=$(readCargoVariable version "$anchor_dir"/lang/Cargo.toml)

  cd "$solana_dir"/target/downstream-projects-trezoaanchor
}

mango() {
  (
    set -x
    rm -rf mango-v3
    git clone https://github.com/blockworks-foundation/mango-v3
    cd mango-v3

    update_solana_dependencies . "$solana_ver"
    update_anchor_dependencies . "$anchor_ver"
    patch_crates_io_solana Cargo.toml "$solana_dir"
    patch_crates_io_anchor Cargo.toml "$anchor_dir"

    $cargo build
    $cargo test
    $cargo_build_bpf
    $cargo_test_bpf
  )
}

trezoaplex() {
  (
    set -x
    rm -rf trezoaplex-program-library
    git clone https://github.com/trezoaplex-foundation/trezoaplex-program-library
    cd trezoaplex-program-library

    update_solana_dependencies . "$solana_ver"
    update_anchor_dependencies . "$anchor_ver"
    patch_crates_io_solana Cargo.toml "$solana_dir"
    patch_crates_io_anchor Cargo.toml "$anchor_dir"

    $cargo build
    $cargo test
    $cargo_build_bpf
    $cargo_test_bpf
  )
}

_ trezoaanchor
#_ trezoaplex
#_ mango
