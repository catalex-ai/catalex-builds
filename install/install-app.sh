#!/bin/sh
# Install the CatalEx macOS app from a published release, then open it.
#
#   sh install-app.sh [--version V] [--apps-dir DIR] [--no-launch] [--yes]
#                     [--from-dir DIR]
#
# Downloads CatalEx-arm64.dmg for release v<V> from
# https://downloads.catalex.co, verifies it against the release's SHA256SUMS and
# latest.json, mounts it without showing it in Finder, copies CatalEx.app
# into /Applications (or ~/Applications when /Applications is not writable),
# unmounts it and opens the app, whose first run is its setup wizard. The app
# then installs the command-line tools itself; install.sh installs only them.
#
# Downloads come from downloads.catalex.co with no sign-in, exactly as install.sh
# does.
#
# Running it again is safe: the same version is left in place, and a
# different one replaces the installed app only once that app is not running.
# Running copies are identified by bundle identity, whatever their folder.
# A copy running from the app being replaced conflicts; a copy in another
# folder conflicts only when the installer opens the app, since only one
# CatalEx runs at a time (with --no-launch it is kept running). Conflicting
# copies quit through macOS with their own shutdown behavior after asking in
# a terminal, or at once with --yes; without either the installer stops and
# says so.
#
# The app is signed but not notarized. curl does not mark its downloads
# as quarantined, so macOS opens an app installed this way without the
# "CatalEx" Not Opened dialog and Open Anyway step a browser download needs;
# the installer never changes quarantine attributes itself.
set -eu

# Everything is read from this one host; RELAY_DOWNLOADS_URL overrides it for tests.
DOWNLOADS="${RELAY_DOWNLOADS_URL:-https://downloads.catalex.co}"
# APP_NAME is the bundle the DMG holds (dashboard/desktop/forge.config.ts).
APP_NAME="CatalEx.app"
# APP_BUNDLE_ID is the macOS identity in dashboard/desktop/forge.config.ts.
APP_BUNDLE_ID="ai.catalex.relay.desktop"
# DESKTOP_MODULE names the DMG in latest.json.
DESKTOP_MODULE="desktop"
# QUIT_WAIT_SECONDS bounds the wait for a quitting CatalEx to exit; it stops
# its dashboard first, which takes a few seconds.
QUIT_WAIT_SECONDS="${CATALEX_QUIT_WAIT_SECONDS:-30}"

version=""
apps_dir=""
apps_dir_explicit=0
launch=1
yes=0
from_dir=""

say() { printf '%s\n' "$*" >&2; }
die() {
	printf 'Error: %s\n' "$*" >&2
	exit "${die_status:-1}"
}
usage() {
	cat >&2 <<'USAGE'
Install the CatalEx app for macOS and open it.

usage: sh install-app.sh [--version V] [--apps-dir DIR] [--no-launch] [--yes]
                         [--from-dir DIR]

  --version V      install release V instead of the newest one
  --apps-dir DIR   install into DIR instead of /Applications (falls back to
                   ~/Applications when /Applications is not writable)
  --no-launch      install without opening the app (for scripts)
  --yes            quit conflicting CatalEx copies without asking
  --from-dir DIR   install from a local release folder (assets/ and tree/)
  -h, --help       show this help

The app's first run is its setup wizard; it installs CatalEx, the messaging service
and the app's server for you. For the commands alone, use install.sh.

Examples:
  sh install-app.sh
  sh install-app.sh --version 0.1.0 --no-launch
USAGE
	exit "$1"
}

need_value() {
	[ "$#" -ge 2 ] && [ -n "$2" ] || die "$1 needs a value"
}

while [ "$#" -gt 0 ]; do
	case "$1" in
	--version)
		need_value "$@"
		version="$2"
		shift 2
		;;
	--version=*)
		version="${1#*=}"
		shift
		;;
	--apps-dir)
		need_value "$@"
		apps_dir="$2"
		apps_dir_explicit=1
		shift 2
		;;
	--apps-dir=*)
		apps_dir="${1#*=}"
		[ -n "$apps_dir" ] || die "--apps-dir needs a value"
		apps_dir_explicit=1
		shift
		;;
	--no-launch)
		launch=0
		shift
		;;
	--yes | -y)
		yes=1
		shift
		;;
	--from-dir)
		need_value "$@"
		from_dir="$2"
		shift 2
		;;
	--from-dir=*)
		from_dir="${1#*=}"
		shift
		;;
	-h | --help) usage 0 ;;
	*)
		say "unknown option $1"
		usage 2
		;;
	esac
done

# on_this_computer URL succeeds when URL's host is this computer: localhost,
# an IPv4 loopback address (127.0.0.0/8) or [::1]. Only such an address may
# use plain http.
on_this_computer() {
	oc_host=${1#*://}
	oc_host=${oc_host%%[/?#]*}
	case "$oc_host" in
	*@*) return 1 ;;
	\[::1\] | \[::1\]:*) return 0 ;;
	esac
	oc_host=${oc_host%:*}
	case "$oc_host" in
	localhost) return 0 ;;
	127.*[!0-9.]*) return 1 ;;
	127.*) return 0 ;;
	esac
	return 1
}

# plain_version VERSION succeeds when VERSION is a release version,
# MAJOR.MINOR.PATCH with an optional pre-release or build suffix, so it never
# names another folder.
plain_version() {
	case "$1" in "" | *[!0-9A-Za-z.+-]*) return 1 ;; esac
	printf '%s\n' "$1" | grep -Eq '^[0-9]+[.][0-9]+[.][0-9]+([+-][0-9A-Za-z][0-9A-Za-z.+-]*)?$'
}

# Releases are read over HTTPS only; plain http only from a server on this
# computer, and a redirect only to HTTPS.
case "$DOWNLOADS" in
https://?*) curl_proto="=https" ;;
http://?*) on_this_computer "$DOWNLOADS" || die "RELAY_DOWNLOADS_URL must be an https:// address; http:// works only for a server on this computer (localhost, 127.0.0.1 or [::1])"; curl_proto="=http,https" ;;
*) die "RELAY_DOWNLOADS_URL must be an https:// address; http:// works only for a server on this computer (localhost, 127.0.0.1 or [::1])" ;;
esac
[ -z "$version" ] || plain_version "$version" || die "invalid release version '$version'; use a release version such as 0.1.0"

case "$QUIT_WAIT_SECONDS" in
"" | *[!0-9]*) die "CATALEX_QUIT_WAIT_SECONDS must be a whole number of seconds" ;;
esac

[ "$(uname -s)" = Darwin ] || die "the CatalEx app is for macOS; on $(uname -s) install the commands with install.sh"
case "$(uname -m)" in
arm64 | aarch64) arch=arm64 ;;
*) die "the CatalEx app is built for Apple Silicon (arm64) only; install the commands with install.sh" ;;
esac

for command in curl awk sed hdiutil ditto plutil osascript; do
	command -v "$command" >/dev/null 2>&1 || die "$command is required; install it and retry"
done

# Where the app goes: --apps-dir, else /Applications when writable, else
# ~/Applications.
if [ -n "$apps_dir" ]; then
	case "$apps_dir" in
	/*) ;;
	*) die "--apps-dir must be an absolute path" ;;
	esac
	mkdir -p "$apps_dir" || die "cannot create $apps_dir"
	[ -w "$apps_dir" ] || die "$apps_dir is not writable"
elif [ -w /Applications ]; then
	apps_dir=/Applications
else
	apps_dir="$HOME/Applications"
	say "/Applications is not writable; installing into $apps_dir"
	mkdir -p "$apps_dir" || die "cannot create $apps_dir"
fi
case "$apps_dir" in
*\"* | *\\*) die "the Applications folder must not contain quotes or backslashes" ;;
esac
# Compare physical directories with the bundle locations macOS reports.
apps_dir="$(cd "$apps_dir" && pwd -P)" || die "cannot resolve $apps_dir"
app="$apps_dir/$APP_NAME"

# An earlier run stopped between moving the installed app aside and the swap
# may have left the person's only copy beside the target: under the fixed name
# an earlier installer used, or in a staging folder of this one. Put it back
# first (real folders only, never through a link), then remove the leftovers
# that hold no such copy.
if [ ! -e "$app" ] && [ ! -L "$app" ]; then
	for moved in "$apps_dir/.$APP_NAME.replaced" "$apps_dir/.$APP_NAME.installing".*/replaced; do
		[ -d "$moved" ] && [ ! -L "$moved" ] && [ ! -L "${moved%/*}" ] || continue
		if mv "$moved" "$app"; then
			say "Restored the CatalEx app an earlier installation left aside: $app"
			break
		fi
	done
fi
for leftover in "$apps_dir/.$APP_NAME.replaced" "$apps_dir/.$APP_NAME.installing" "$apps_dir/.$APP_NAME.installing".*; do
	[ -e "$leftover" ] || [ -L "$leftover" ] || continue
	if [ ! -e "$app" ] && [ ! -L "$leftover" ]; then
		# With no app in place, what may be the only copy stays.
		case "$leftover" in */.$APP_NAME.replaced) continue ;; esac
		[ ! -e "$leftover/replaced" ] || continue
	fi
	rm -rf "$leftover"
done

interactive=0
if [ "$yes" = 0 ] && [ -t 0 ] && [ -t 1 ]; then
	interactive=1
fi

sha256() { shasum -a 256 "$1" | awk '{print $1}'; }

# How to reach the release: a local folder or the downloads host.
if [ -n "$from_dir" ]; then
	source=local
	[ -f "$from_dir/tree/latest.json" ] || die "--from-dir $from_dir has no tree/latest.json"
else
	source=remote
fi

work="$(mktemp -d "${TMPDIR:-/tmp}/catalex-app.XXXXXX")"
mount=""
staged_dir=""
# cleanup unmounts the image (if mounted) and removes the download folder.
cleanup() {
	if [ -n "$mount" ]; then
		hdiutil detach "$mount" -quiet >/dev/null 2>&1 || hdiutil detach "$mount" -force -quiet >/dev/null 2>&1 || true
	fi
	# A stop between moving the installed app aside and the swap puts it
	# back. The staging folder goes only while an app is in place or it holds
	# no moved-aside app; otherwise both copies stay for the next run.
	if [ -n "$staged_dir" ]; then
		if [ ! -e "$app" ] && [ ! -L "$app" ] && [ -d "$staged_dir/replaced" ]; then
			mv "$staged_dir/replaced" "$app" 2>/dev/null || true
		fi
		if [ -e "$app" ] || [ ! -e "$staged_dir/replaced" ]; then
			rm -rf "$staged_dir"
		fi
	fi
	rm -rf "$work"
}
trap cleanup EXIT
trap 'say "Installation interrupted. Run the same command to resume."; exit 130' INT TERM

fetch_latest() {
	case "$source" in
	local) cp "$from_dir/tree/latest.json" "$1" ;;
	remote) curl --proto "$curl_proto" --proto-redir =https -fsSL "$DOWNLOADS/latest.json" -o "$1" ;;
	esac || die "cannot read latest.json from ${from_dir:-$DOWNLOADS}; check your network connection"
}

download() {
	name="$1"
	target="$work/$name"
	say "Downloading $name"
	case "$source" in
	local) cp "$from_dir/assets/$name" "$target" ;;
	remote) curl --proto "$curl_proto" --proto-redir =https -fsSL "$DOWNLOADS/$tag/$name" -o "$target" ;;
	esac || die "cannot download $name from release $tag; check your network connection"
	[ -f "$target" ] || die "download of $name produced no file"
}

# verify NAME checks a downloaded asset against SHA256SUMS and latest.json.
verify() {
	expected="$(awk -v n="$1" '$2 == n {print $1}' "$work/SHA256SUMS")"
	[ -n "$expected" ] || die "$1 is not listed in SHA256SUMS"
	if [ -f "$work/latest.json" ]; then
		listed="$(grep -F "\"name\":\"$1\"" "$work/latest.json" | sed -n 's/.*"sha256":"\([0-9a-f]*\)".*/\1/p')"
		[ -z "$listed" ] || [ "$listed" = "$expected" ] || die "checksum mismatch for $1 between latest.json and SHA256SUMS"
	fi
	actual="$(sha256 "$work/$1")"
	[ "$actual" = "$expected" ] || die "checksum mismatch for $1; never install it; download it again"
}

# app_version APP prints the app's version, or nothing when it has none.
app_version() {
	plutil -extract CFBundleShortVersionString raw -o - "$1/Contents/Info.plist" 2>/dev/null || true
}

# app_control uses macOS's running application metadata, never a path/name
# match or a LaunchServices lookup that could start another installed copy.
# Quit targets only the concrete PID while it still has CatalEx's identity.
app_control() {
	osascript -l JavaScript -e '
ObjC.import("AppKit");
function run(args) {
    var applications = $.NSWorkspace.sharedWorkspace.runningApplications;
    var found = [];
    for (var i = 0; i < applications.count; i++) {
        var application = applications.objectAtIndex(i);
        if (ObjC.unwrap(application.bundleIdentifier) !== args[1]) continue;
        var pid = String(application.processIdentifier);
        if (args[0] === "list") {
            var location = ObjC.unwrap(application.bundleURL.path);
            if (/[\t\r\n]/.test(location)) throw new Error("unsupported application path");
            found.push(pid + "\t" + location);
        } else if (args[0] === "quit" && pid === args[2]) {
            if (!application.terminate) throw new Error("application refused to quit");
        }
    }
    return found.join("\n");
}' "$1" "$APP_BUNDLE_ID" "${2:-}" 2>/dev/null
}

# running_apps prints PID<TAB>bundle-location records for all CatalEx copies.
running_apps() {
	app_control list || die "cannot identify running CatalEx copies; quit CatalEx from its menu and rerun"
}

tab="$(printf '\t')"
initial_running="$(running_apps)" || exit 1
if [ -n "$initial_running" ]; then
	locations="$(printf '%s\n' "$initial_running" | cut -f 2- | sort -u | wc -l | tr -d ' ')"
	if [ "$apps_dir_explicit" = 0 ] && [ "$locations" -gt 1 ]; then
		while IFS="$tab" read -r pid location; do
			say "Running CatalEx copy: $location"
		done <<RUNNING
$initial_running
RUNNING
		die "multiple CatalEx copies are running; choose the copy to manage with --apps-dir DIR (other app bundles are kept)"
	fi
	say "Managing CatalEx copy: $app"
	while IFS="$tab" read -r pid location; do
		[ "$location" = "$app" ] || say "Keeping unmanaged CatalEx copy: $location"
	done <<RUNNING
$initial_running
RUNNING
fi

# conflicting filters running copies (PID<TAB>location on stdin) to those that
# block this run: the target copy only when it is replaced, and every other
# copy only when the installer will open the app (#978).
conflicting() {
	awk -F '\t' -v keep="$app" -v replace="$replace" -v launch="$launch" \
		'($2 == keep && replace == 1) || ($2 != keep && launch == 1)'
}

# quit_apps asks only the selected process IDs to quit through macOS, then
# waits until the same selection is gone. New/restarted copies block replacement.
quit_apps() {
	while IFS="$tab" read -r pid location; do
		[ -n "$pid" ] || continue
		say "Quitting CatalEx: $location"
		app_control quit "$pid" || die "could not ask CatalEx at $location to quit; quit it from its menu and rerun"
	done <<RUNNING
$quit_running
RUNNING
	waited=0
	while :; do
		remaining="$(running_apps)" || exit 1
		remaining="$(printf '%s\n' "$remaining" | conflicting)"
		[ -n "$remaining" ] || break
		[ "$waited" -lt "$QUIT_WAIT_SECONDS" ] ||
			die "CatalEx is still running after ${QUIT_WAIT_SECONDS}s; quit it from its menu and rerun"
		sleep 1
		waited=$((waited + 1))
	done
}

# prepare_apps applies the existing quit authorization to every conflicting
# running copy. A current target copy is kept when no replacement is needed.
prepare_apps() {
	quit_running="$(running_apps)" || exit 1
	quit_running="$(printf '%s\n' "$quit_running" | conflicting)"
	[ -n "$quit_running" ] || return 0
	if [ "$yes" = 1 ]; then
		quit_apps
	elif [ "$interactive" = 1 ]; then
		printf 'CatalEx is running. Quit the conflicting copies to use %s? [y/N]: ' "$app" >&2
		IFS= read -r answer || answer=n
		case "$answer" in
		Y | y | yes | Yes | YES) quit_apps ;;
		*) { die_status=76; die "CatalEx is running; quit it and rerun"; } ;;
		esac
	else
		{ die_status=76; die "CatalEx is running; quit it and rerun, or pass --yes to quit it"; }
	fi
}

if [ -z "$version" ]; then
	fetch_latest "$work/latest.json"
	version="$(sed -n 's/.*"version":"\([^"]*\)".*/\1/p' "$work/latest.json" | head -n 1)"
	[ -n "$version" ] || die "latest.json names no version"
elif [ "$source" = local ]; then
	fetch_latest "$work/latest.json"
fi
plain_version "$version" || die "invalid release version '$version'; use a release version such as 0.1.0"
if [ -f "$work/latest.json" ] && ! grep -qF "\"version\":\"$version\"" "$work/latest.json"; then
	rm -f "$work/latest.json"
fi
tag="v$version"
dmg="CatalEx-$arch.dmg"
if [ -f "$work/latest.json" ] && ! grep -F "\"module\":\"$DESKTOP_MODULE\"" "$work/latest.json" | grep -qF "\"name\":\"$dmg\""; then
	die "release $version has no CatalEx app ($dmg); install the commands with install.sh"
fi

installed="$(app_version "$app")"
if [ -d "$app" ] && [ "$installed" = "$version" ]; then
	replace=0
	prepare_apps
	say "CatalEx $version is already installed in $apps_dir"
else
	say "Installing CatalEx $version into $apps_dir from ${from_dir:-$DOWNLOADS}"
	download SHA256SUMS
	download "$dmg"
	verify "$dmg"

	mount="$work/mount"
	mkdir -p "$mount"
	hdiutil attach "$work/$dmg" -nobrowse -noautoopen -readonly -mountpoint "$mount" -quiet ||
		{ mount=""; die "cannot open $dmg"; }
	[ -d "$mount/$APP_NAME" ] || die "$dmg holds no $APP_NAME"
	[ "$(app_version "$mount/$APP_NAME")" = "$version" ] ||
		die "$dmg holds CatalEx $(app_version "$mount/$APP_NAME"), not $version"

	replace=1
	prepare_apps

	# Copy beside the old app, then swap, so an interrupted copy never leaves
	# a half-written CatalEx.app. The copy goes into a new folder with an
	# unpredictable name, so nothing planted beside the app can stand in for
	# it; the installed app waits in the same folder until the swap is done.
	staged_dir="$(mktemp -d "$apps_dir/.$APP_NAME.installing.XXXXXX")" || die "cannot write to $apps_dir"
	staged="$staged_dir/$APP_NAME"
	ditto "$mount/$APP_NAME" "$staged" || die "cannot copy $APP_NAME into $apps_dir"
	hdiutil detach "$mount" -quiet >/dev/null 2>&1 || true
	mount=""
	if [ -e "$app" ]; then
		old="$staged_dir/replaced"
		mv "$app" "$old" || die "cannot move the installed $APP_NAME aside"
		if ! mv "$staged" "$app"; then
			mv "$old" "$app"
			die "cannot install $APP_NAME into $apps_dir; the previous app is kept"
		fi
	else
		mv "$staged" "$app"
	fi
	rm -rf "$staged_dir"
	staged_dir=""
	if [ -n "$installed" ]; then
		say "Replaced CatalEx $installed with $version: $app"
	else
		say "Installed CatalEx $version: $app"
	fi
fi

if [ "$launch" = 1 ]; then
	say "Opening CatalEx; its setup wizard installs the command-line tools."
	open "$app" || die "cannot open $app; open it from $apps_dir"
else
	say "Open CatalEx from $apps_dir when you are ready; its setup wizard installs the command-line tools."
fi
