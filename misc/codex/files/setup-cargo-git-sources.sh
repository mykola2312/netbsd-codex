#!/bin/sh

set -eu

wrkdir=$1
cargo_wrksrc=$2
rules_rust_dir=$3
rust_sdks_dir=$4
nucleo_dir=$5
ratatui_dir=$6
crossterm_dir=$7
tungstenite_dir=$8
tokio_tungstenite_dir=$9

config="$wrkdir/.cargo/config.toml"

mkdir -p "$wrkdir/.cargo"

find_crate_path() {
	root=$1
	crate=$2

	find "$root" -name Cargo.toml -type f | while IFS= read -r toml; do
		if awk -v crate="$crate" '
		    /^\[package\]$/ { in_package = 1; next }
		    /^\[/ { in_package = 0 }
		    in_package && $1 == "name" && $3 == "\"" crate "\"" { found = 1; exit 0 }
		    END { exit found ? 0 : 1 }
		' "$toml"; then
			dirname "$toml"
			break
		fi
	done
}

require_path() {
	name=$1
	path=$2
	if [ -z "$path" ]; then
		echo "missing vendored crate path for $name" >&2
		exit 1
	fi
}

crossterm_path=$(find_crate_path "$crossterm_dir" crossterm)
ratatui_path=$(find_crate_path "$ratatui_dir" ratatui)
tokio_tungstenite_path=$(find_crate_path "$tokio_tungstenite_dir" tokio-tungstenite)
tungstenite_path=$(find_crate_path "$tungstenite_dir" tungstenite)
runfiles_path=$(find_crate_path "$rules_rust_dir" runfiles)
libwebrtc_path=$(find_crate_path "$rust_sdks_dir" libwebrtc)
livekit_protocol_path=$(find_crate_path "$rust_sdks_dir" livekit-protocol)
livekit_runtime_path=$(find_crate_path "$rust_sdks_dir" livekit-runtime)
webrtc_sys_path=$(find_crate_path "$rust_sdks_dir" webrtc-sys)
webrtc_sys_build_path=$(find_crate_path "$rust_sdks_dir" webrtc-sys-build)
nucleo_path=$(find_crate_path "$nucleo_dir" nucleo)
nucleo_matcher_path=$(find_crate_path "$nucleo_dir" nucleo-matcher)

require_path crossterm "$crossterm_path"
require_path ratatui "$ratatui_path"
require_path tokio-tungstenite "$tokio_tungstenite_path"
require_path tungstenite "$tungstenite_path"
require_path runfiles "$runfiles_path"
require_path libwebrtc "$libwebrtc_path"
require_path livekit-protocol "$livekit_protocol_path"
require_path livekit-runtime "$livekit_runtime_path"
require_path webrtc-sys "$webrtc_sys_path"
require_path webrtc-sys-build "$webrtc_sys_build_path"
require_path nucleo "$nucleo_path"
require_path nucleo-matcher "$nucleo_matcher_path"

cat >>"$config" <<EOF

[patch.crates-io]
crossterm = { path = '$crossterm_path' }
ratatui = { path = '$ratatui_path' }
tokio-tungstenite = { path = '$tokio_tungstenite_path' }
tungstenite = { path = '$tungstenite_path' }

[patch.'https://github.com/dzbarsky/rules_rust']
runfiles = { path = '$runfiles_path' }

[patch.'https://github.com/helix-editor/nucleo.git']
nucleo = { path = '$nucleo_path' }
nucleo-matcher = { path = '$nucleo_matcher_path' }

[patch.'https://github.com/juberti-oai/rust-sdks.git']
libwebrtc = { path = '$libwebrtc_path' }
livekit-protocol = { path = '$livekit_protocol_path' }
livekit-runtime = { path = '$livekit_runtime_path' }
webrtc-sys = { path = '$webrtc_sys_path' }
webrtc-sys-build = { path = '$webrtc_sys_build_path' }

[patch.'ssh://git@github.com/openai-oss-forks/tungstenite-rs.git']
tungstenite = { path = '$tungstenite_path' }
EOF
