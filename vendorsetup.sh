#
# SPDX-FileCopyrightText: The uwuAOSP Project
# SPDX-License-Identifier: Apache-2.0
#

_uwu_pixel_prebuilts_reassemble() {
    local script_path configs_dir root_dir manifest expected_size expected_sha rel_path target tmp_file actual_sha
    if [ -n "${BASH_SOURCE[0]:-}" ]; then
        script_path="${BASH_SOURCE[0]}"
    elif [ -n "${ZSH_VERSION:-}" ]; then
        script_path="${(%):-%x}"
    else
        script_path="vendor/pixel/configs/vendorsetup.sh"
    fi
    configs_dir="$(cd "$(dirname "$script_path")" && pwd)"
    [ -d "$configs_dir/../prebuilts" ] || return 0
    root_dir="$(cd "$configs_dir/../prebuilts" && pwd)"
    manifest="$root_dir/split-manifest.txt"

    [ -f "$manifest" ] || return 0

    while read -r expected_size expected_sha rel_path; do
        case "$expected_size" in
            ""|\#*) continue ;;
        esac

        target="$root_dir/$rel_path"
        if [ ! -f "${target}.part00" ]; then
            echo "vendor/pixel/prebuilts: missing split parts for $rel_path" >&2
            continue
        fi

        if [ -f "$target" ]; then
            local current_size
            current_size="$(stat -c %s "$target" 2>/dev/null || stat -f %z "$target" 2>/dev/null || echo 0)"
            if [ "$current_size" = "$expected_size" ] && [ ! "${target}.part00" -nt "$target" ]; then
                continue
            fi
        fi

        tmp_file="${target}.tmp.$$"
        echo "vendor/pixel/prebuilts: reassembling $rel_path..."
        if ! cat "${target}".part[0-9][0-9] > "$tmp_file"; then
            rm -f "$tmp_file"
            echo "vendor/pixel/prebuilts: failed to reassemble $rel_path" >&2
            return 1
        fi

        actual_sha="$(sha256sum "$tmp_file" | awk '{print $1}')"
        if [ "$actual_sha" != "$expected_sha" ]; then
            rm -f "$tmp_file"
            echo "vendor/pixel/prebuilts: checksum mismatch for $rel_path (expected $expected_sha, got $actual_sha)" >&2
            return 1
        fi

        mv -f "$tmp_file" "$target"
    done < "$manifest"
}

_uwu_pixel_prebuilts_reassemble
unset -f _uwu_pixel_prebuilts_reassemble
