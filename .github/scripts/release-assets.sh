#!/usr/bin/env bash
# Prepare production source and verify the corresponding SIGMON-signed files.
set -euo pipefail
export LC_ALL=C
umask 077

# Public-key fingerprints, independent of the signed release assets.
readonly P521="e267fdc7d8fc39c65075d81bc2fcf81acc6ce003f41048ca9dc690ddd1f8ab93"
readonly MLDSA87="f941a24e3d3d09c5e60fd4a0c62e3a26a04baa9c68c5590bbf928545ac1c9fb8"

fail() { printf '**ERROR**: %s\n' "$*" >&2; exit 1; }

check_file()
{
    [ -s "$1" ] && [ -f "$1" ] && [ ! -L "$1" ] ||
        fail "Missing or invalid file: $1"
    if grep -q $'\r' "$1"; then fail "Non-LF line endings: $1"; fi
    [ "$(tail -c 1 "$1" | od -An -tu1 | tr -d '[:space:]')" = 10 ] ||
        fail "Missing final newline: $1"
}

check_unsigned()
{
    check_file "$1"
    if grep -Eq '^#-----BEGIN (ML-DSA-87 )?SIGNATURE-----$' "$1"
    then fail "Expected unsigned development source: $1"
    fi
}

prepare()
{
    local source="$1" output="$2" version file
    check_file "$source/version.txt"
    version="$(head -n 1 "$source/version.txt")"
    [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] ||
        fail "Invalid release version: $version"

    for file in MerlinAU.sh MerlinAU.asp; do check_unsigned "$source/$file"; done
    [ "$(grep -c '^readonly SCRIPT_VERSION=' "$source/MerlinAU.sh")" = 1 ] ||
        fail "Expected one SCRIPT_VERSION assignment."
    [ "$(grep -c '^SCRIPT_BRANCH=' "$source/MerlinAU.sh")" = 1 ] ||
        fail "Expected one SCRIPT_BRANCH assignment."
    # A merge candidate can inherit the production setting from main.
    if [ "${3:-}" = merge ]; then
        grep -Eq '^SCRIPT_BRANCH="(dev|master)"$' "$source/MerlinAU.sh" ||
            fail "Unexpected merged branch configuration."
    else
        grep -Fxq 'SCRIPT_BRANCH="dev"' "$source/MerlinAU.sh" ||
            fail "Expected development branch configuration."
    fi

    mkdir -p "$output"
    for file in MerlinAU.sh MerlinAU.asp version.txt; do
        [ ! -e "$output/$file" ] && [ ! -L "$output/$file" ] ||
            fail "Production output already exists: $output/$file"
    done
    sed -e "s/^readonly SCRIPT_VERSION=.*/readonly SCRIPT_VERSION=$version/" \
        -e 's/^SCRIPT_BRANCH=.*/SCRIPT_BRANCH="master"/' \
        "$source/MerlinAU.sh" > "$output/MerlinAU.sh"
    cp "$source/MerlinAU.asp" "$source/version.txt" "$output/"
    if command -v dash >/dev/null 2>&1; then dash -n "$output/MerlinAU.sh"
    else sh -n "$output/MerlinAU.sh"; fi
    printf 'Production source prepared: %s\n' "$version"
}

verify()
{
    local expected="$1" signed="$2" file fingerprint html lines
    local p q c e last n stamp type first end key
    local stampLine header identity version

    work="$(mktemp -d)"
    trap 'rm -rf -- "$work"' EXIT

    # Read the embedded public keys as data, never execute the candidate.
    awk -v dir="$work" '
        /^_ReleasePublicKeys_\(\)$/ {fn=1}
        fn && /^-----BEGIN PUBLIC KEY-----$/ {n++; active=1}
        active {print > (dir "/key" n ".pem")}
        /^-----END PUBLIC KEY-----$/ {active=0}
        fn && /^MERLINAUKEYS$/ {fn=0; done=1}
        END {if (!done || n!=2 || active) exit 1}
    ' "$expected/MerlinAU.sh" || fail "Unable to read the embedded release keys."

    fingerprint="$(openssl pkey -pubin -in "$work/key1.pem" -outform DER | sha256sum)"
    [ "${fingerprint%% *}" = "$P521" ] || fail "Unexpected ECDSA public key."
    fingerprint="$(openssl pkey -pubin -in "$work/key2.pem" -outform DER | sha256sum)"
    [ "${fingerprint%% *}" = "$MLDSA87" ] || fail "Unexpected ML-DSA public key."

    for file in MerlinAU.sh MerlinAU.asp
    do
        check_unsigned "$expected/$file"
        check_file "$signed/$file"
        html=0
        [ "$file" != MerlinAU.asp ] || html=1
        n="$(wc -l < "$expected/$file")"
        head -n "$n" "$signed/$file" > "$work/source"
        cmp -s "$expected/$file" "$work/source" ||
            fail "$file does not match the expected production source."

        lines="$(awk '
            $0 == "#-----BEGIN ML-DSA-87 SIGNATURE-----" {p=NR; a++}
            $0 == "#-----END ML-DSA-87 SIGNATURE-----"   {q=NR; b++}
            $0 == "#-----BEGIN SIGNATURE-----"           {c=NR; d++}
            $0 == "#-----END SIGNATURE-----"             {e=NR; f++}
            END {
                if (a!=1 || b!=1 || d!=1 || f!=1 || p+1>=q || c+1>=e)
                    exit 1
                print p, q, c, e, NR
            }' "$signed/$file")" || fail "Missing or malformed signatures: $file"
        read -r p q c e last <<< "$lines"
        # SIGMON 1.4.2+ adds a signed identity before the timestamp.
        # Keep the original timestamp-only layout valid for old releases.
        stampLine=$((n + 1))
        if [ "$p" -eq "$((n + 3 + html))" ]; then
            header="$(sed -n "${stampLine}p" "$signed/$file")"
            identity="sigmon/1 project=MerlinAU file=$file"
            # SIGMON can include SCRIPT_VERSION in the signed script identity.
            if [[ $file == MerlinAU.sh && $header == *" version="* ]]; then
                version="$(head -n 1 "$expected/version.txt")"
                [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] &&
                    grep -Fxq "readonly SCRIPT_VERSION=$version" "$expected/$file" ||
                    fail "Invalid prepared script version."
                identity+=" version=$version"
            fi
            identity+=" sig=ecdsa-p521-sha512 key=sha256:$P521"
            identity+=" pq=ML-DSA-87 pqkey=sha256:$MLDSA87"
            if [ "$html" -eq 1 ]; then
                identity="<!-- Signature: $identity -->"
            else
                identity="#Signature: $identity"
            fi
            [ "$header" = "$identity" ] || fail "Unexpected SIGMON identity: $file"
            stampLine=$((stampLine + 1))
        fi
        [ "$p" -eq "$((stampLine + 1 + html))" ] &&
        [ "$c" -eq "$((q + 1 + 2 * html))" ] &&
        [ "$last" -eq "$((e + html))" ] ||
            fail "Unexpected signature block layout: $file"

        stamp="$(sed -n "${stampLine}p" "$signed/$file")"
        if [ "$html" -eq 1 ]
        then
            [[ "$stamp" =~ ^'<!-- Signed: '.+' -->'$ ]] &&
            [ "$(sed -n "$((p - 1))p" "$signed/$file")" = '<!--' ] &&
            [ "$(sed -n "$((q + 1))p" "$signed/$file")" = '-->' ] &&
            [ "$(sed -n "$((c - 1))p" "$signed/$file")" = '<!--' ] &&
            [ "$(tail -n 1 "$signed/$file")" = '-->' ] ||
                fail "Invalid ASP signature formatting."
        else
            [[ "$stamp" =~ ^'#Signed: '.+$ ]] || fail "Invalid signing timestamp."
        fi

        for type in pq ec
        do
            if [ "$type" = pq ]; then first="$p"; end="$q"; key=2
            else first="$c"; end="$e"; key=1; fi
            awk -v first="$first" -v last="$end" '
                NR>first && NR<last {
                    if ($0 !~ /^#[A-Za-z0-9+\/]+=?=?$/ || length($0)>65)
                        bad=1
                    printf "%s", substr($0,2)
                }
                END {if (bad) exit 1}
            ' "$signed/$file" > "$work/$type.b64" || fail "Malformed signature: $file"
            openssl base64 -d -A -in "$work/$type.b64" -out "$work/$type.sig"
            openssl base64 -A -in "$work/$type.sig" -out "$work/$type.check"
            cmp -s "$work/$type.b64" "$work/$type.check" ||
                fail "Invalid base64 signature: $file"
            head -n "$((first - 1 - html))" "$signed/$file" > "$work/body"
            if [ "$type" = pq ]
            then
                [ "$(wc -c < "$work/pq.sig")" -eq 4627 ] &&
                openssl pkeyutl -verify -pubin -inkey "$work/key$key.pem" -rawin \
                    -in "$work/body" -sigfile "$work/pq.sig" >/dev/null ||
                    fail "ML-DSA-87 signature verification failed: $file"
            else
                openssl dgst -sha512 -verify "$work/key$key.pem" \
                    -signature "$work/ec.sig" "$work/body" >/dev/null ||
                    fail "ECDSA P-521 signature verification failed: $file"
            fi
        done
        printf 'PASS %s: exact source, ECDSA P-521 and ML-DSA-87\n' "$file"
    done
    if command -v dash >/dev/null 2>&1; then dash -n "$signed/MerlinAU.sh"
    else sh -n "$signed/MerlinAU.sh"; fi
    rm -rf -- "$work"
    trap - EXIT
}

[ "$#" -eq 3 ] || fail "Usage: $0 prepare|prepare-merge|verify EXPECTED_SOURCE OUTPUT_OR_SIGNED"
case "$1" in
    prepare) prepare "$2" "$3" ;;
    prepare-merge) prepare "$2" "$3" merge ;;
    verify) verify "$2" "$3" ;;
    *) fail "Unknown action: $1" ;;
esac
