#!/usr/bin/env bash

set -Eeuo pipefail

###############################################################################
# Configuration
###############################################################################

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/build-dbc.conf"

if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "ERROR: Configuration file not found:"
    echo "       $CONFIG_FILE"
    echo
    echo "Copy build-dbc.conf.example to build-dbc.conf and edit it."
    exit 1
fi

# shellcheck disable=SC1090
source "$CONFIG_FILE"

# An optional realm name (any argument not starting with -) also sources
# build-dbc.<realm>.conf after build-dbc.conf, so one script can build
# several realms: that file only sets what differs, e.g. SERVER_DBC, the
# world database, its dump and MANIFEST_FILE. deploy-dbc.sh passes it on.
REALM=""
for arg in "$@"; do
    if [[ "$arg" != -* ]]; then
        [[ -z "$REALM" ]]             || { echo "ERROR: More than one realm given: $REALM, $arg" >&2; exit 1; }
        REALM="$arg"
    fi
done

if [[ -n "$REALM" ]]; then
    CONFIG_FILE="$SCRIPT_DIR/build-dbc.$REALM.conf"
    [[ -f "$CONFIG_FILE" ]]         || { echo "ERROR: Realm configuration file not found: $CONFIG_FILE" >&2; exit 1; }
    echo "Realm: $REALM ($CONFIG_FILE)"
    # shellcheck disable=SC1090
    source "$CONFIG_FILE"
fi

###############################################################################
# Command-line arguments
###############################################################################

# Config-file default; --skip-dbc on the command line overrides this to
# true for a one-off run without editing build-dbc.conf.
SKIP_DBC_BUILD="${SKIP_DBC_BUILD:-false}"

# Config-file default; --force-rebuild on the command line overrides this
# to true. When false, an extra SQL database that is reset from a dump is
# only rebuilt if its inputs changed since its last successful build (see
# apply_extra_sql_database).
FORCE_REBUILD="${FORCE_REBUILD:-false}"

for arg in "$@"; do
    case "$arg" in
        --skip-dbc)
            SKIP_DBC_BUILD=true
            ;;
        --force-rebuild)
            FORCE_REBUILD=true
            ;;
        -h|--help)
            cat << USAGE
Usage: $(basename "$0") [realm] [--skip-dbc] [--force-rebuild]

  realm         Also read build-dbc.<realm>.conf, whose settings override
                build-dbc.conf's (see deploy-dbc.sh).

  --skip-dbc    Skip the DBC build entirely (no database recreate, dump
                load, table detection, export, or deploy) and go straight
                to the extra SQL targets (e.g. worldserver). Useful for
                quickly testing world-only changes. Same effect as
                setting SKIP_DBC_BUILD=true in $CONFIG_FILE.

  --force-rebuild
                Always drop and rebuild extra SQL databases that have a
                dump in EXTRA_SQL_DUMPS. Without it, such a database is
                skipped when nothing that feeds it changed since its last
                successful build. Same effect as setting
                FORCE_REBUILD=true in $CONFIG_FILE.

Patches for AzerothCore, mod-playerbots, the client etc. are combined by
build-patch.sh instead.
USAGE
            exit 0
            ;;
        -*)
            echo "ERROR: Unknown argument: $arg" >&2
            echo "       Run with --help for usage." >&2
            exit 1
            ;;
        *)
            # The realm, read above.
            ;;
    esac
done

###############################################################################
# Derived configuration
###############################################################################

EXPORT_DIR="$DBCTOOL/export"

# Optional override for the SQL dump to load instead of running dbctool
# import. If unset, the script looks for a single *.sql file directly
# inside $ORIGINAL_DBC.
DBC_DUMP="${DBC_DUMP:-}"

# Definitive whitelist AND processing order for modpaks. One modpak
# folder name per line (exact match against the folder's basename, not a
# substring), in the exact order they should be applied. Comments (#)
# and blank lines are ignored. Only modpaks listed here are used at all
# -- anything else under $MODPAKS is left alone and just noted as
# skipped.
MANIFEST_FILE="${MANIFEST_FILE:-$SCRIPT_DIR/build-dbc.manifest}"

# Optional file of session variables (e.g. SET @Goblin = ...), expected
# directly inside $MODPAKS (not inside any modpak folder). If present,
# it's run first, in the same connection as everything else, so its
# variables stay available across every SQL file.
MODPAK_VARIABLES_FILE="${MODPAK_VARIABLES_FILE:-$MODPAKS/config.sql}"

# Per-modpak variables filename (relative to each modpak's own dir),
# looked for inside every modpak listed in the manifest. Run once per target,
# right before that modpak's own SQL files for that target -- so a
# modpak can define its own named variables and/or increment shared
# counters (e.g. SET @WorgenFactionRepIndex = @ReputationIndex :=
# @ReputationIndex + 1;) that carry forward into every modpak after it,
# for that target's run.
MODPAK_LOCAL_VARIABLES_FILENAME="${MODPAK_LOCAL_VARIABLES_FILENAME:-variables.sql}"

# Optional text substitution for schema-qualifying database references in
# config.sql / variables.sql / SQL files, so you write a placeholder once
# instead of hardcoding (and needing to update every occurrence of) the
# real database name. Both are literal substring replacements (not
# regex), applied wherever these files get read into a combined SQL
# stream -- deliberately simple tokens you'd never otherwise write, e.g.:
#
#   SET @CharStartOutfitId = (SELECT COALESCE(MAX(`id`), 0) FROM `dbc_db`.`charstartoutfit`);
#
# becomes, before it's ever sent to mysql:
#
#   SET @CharStartOutfitId = (SELECT COALESCE(MAX(`id`), 0) FROM `acore_dbc`.`charstartoutfit`);
#
# (or whatever DBC_DATABASE actually is).
DBC_DB_PLACEHOLDER="${DBC_DB_PLACEHOLDER:-dbc_db}"

# WORLD_DATABASE is a separate, explicit setting for this purpose --
# EXTRA_SQL_DATABASES is a generic list and has no notion of which entry
# (if any) is "the" world database. Set this to whichever one is, or
# leave it empty to disable the world_db placeholder entirely.
WORLD_DATABASE="${WORLD_DATABASE:-}"
WORLD_DB_PLACEHOLDER="${WORLD_DB_PLACEHOLDER:-world_db}"

# Where the world DB's player_shapeshift_model is exported as CSV after the
# build (needs WORLD_DATABASE). The client's druid form preview reads it as
# DBFilesClient\PlayerShapeshiftModel.csv, so by default it goes with the
# DBCs in $SERVER_DBC, which deploy-dbc.sh syncs to the client's
# DBFilesClient (the server ignores it).
SHAPESHIFT_MODEL_CSV="${SHAPESHIFT_MODEL_CSV:-$SERVER_DBC/PlayerShapeshiftModel.csv}"

# Where the races with shapeshift_skin_color set in the world DB's
# player_race_template are exported, one race ID per line (needs
# WORLD_DATABASE). The client reads this as
# DBFilesClient\ShapeshiftSkinColorRaces.csv, so it goes with the DBCs too.
SKIN_COLOR_RACES_CSV="${SKIN_COLOR_RACES_CSV:-$SERVER_DBC/ShapeshiftSkinColorRaces.csv}"

# Highest race ID the manifest may assign. 32-bit race masks only hold races
# 1-31, so a race above that would silently get a wrong or empty mask.
MAX_RACE_ID="${MAX_RACE_ID:-31}"

# The client's stock Textures\Minimap\md5translate.trs, which maps minimap tile
# names to texture files. md5translate isn't a DBC, but it's built like one:
# this file is loaded into the DBC database's md5translate table, the modpaks'
# dbc/ SQL changes the table, and the result is written to MINIMAP_TRS.
# Leave it unset to skip that: without the stock rows the written file would
# hide every stock minimap tile.
ORIGINAL_TRS="${ORIGINAL_TRS:-}"

# Where the built md5translate.trs goes. It's only written when a modpak
# changes md5translate, since it replaces the one in every earlier client
# patch (e.g. Open Azeroth's). deploy-dbc.sh copies it to the client's
# Textures\Minimap.
MINIMAP_TRS="${MINIMAP_TRS:-$SERVER_DBC/md5translate.trs}"

# Where the names of this build's modpaks are written, one per line in
# manifest order. deploy-dbc.sh reads it to copy those modpaks' client files
# (WHE-common's modpaks/<name>/) into the realm's client patch.
MODPAK_LIST="${MODPAK_LIST:-$SERVER_DBC/modpaks.txt}"

# Where the world DB's quests, creatures and gameobjects are exported for the
# Questie-X-WHE addon (tools/questie/questie_world.sql, next to $MODPAKS; needs
# WORLD_DATABASE and the 256-bit quest_template). deploy-dbc.sh fetches it and
# builds the addon. Set it empty to skip the export.
QUESTIE_WORLD_TSV="${QUESTIE_WORLD_TSV-$SERVER_DBC/questie_world.tsv}"

# Optional: apply extra per-modpak SQL to additional databases (e.g. your
# worldserver DB), using the same single-connection + config.sql approach
# as the DBC build. EXTRA_SQL_DATABASES and EXTRA_SQL_PATTERNS are
# parallel arrays -- entry N of one pairs with entry N of the other:
#
#   EXTRA_SQL_DATABASES=("acore_world")
#   EXTRA_SQL_PATTERNS=("sql/db_world/base/*.sql")
#
# The pattern is relative to each modpak's own directory and follows the
# same syntax as the "dbc/*.sql" lookup below (a find -path glob, not a
# shell glob), so wildcards can only replace one path segment at a time --
# no recursive "**". Add more entries to apply to more databases. Leave
# both arrays empty/unset in build-dbc.conf to disable this entirely.
#
# EXTRA_SQL_DUMPS is a third, OPTIONAL parallel array. If entry N is a
# non-empty path to a dump file, that target's database is DROPPED and
# RECREATED from that dump before its SQL is applied -- same as DBC_DUMP
# does for the DBC database. Leave an entry empty (or leave the whole
# array shorter than the others, or unset) to apply on top of the
# database as-is, with no reset.
#
#   EXTRA_SQL_DUMPS=("/home/youruser/dbsnapshots/ac-worldserver.sql")
#
# WARNING: this is destructive. Only point it at a dump for a database
# you're happy to have wiped and rebuilt -- e.g. a disposable test copy of
# your world DB, not a live/production one -- unless that's really what
# you want on every run.
if ! declare -p EXTRA_SQL_DATABASES &>/dev/null; then
    EXTRA_SQL_DATABASES=()
fi
if ! declare -p EXTRA_SQL_PATTERNS &>/dev/null; then
    EXTRA_SQL_PATTERNS=()
fi
if ! declare -p EXTRA_SQL_DUMPS &>/dev/null; then
    EXTRA_SQL_DUMPS=()
fi

if (( ${#EXTRA_SQL_DATABASES[@]} != ${#EXTRA_SQL_PATTERNS[@]} )); then
    echo "ERROR: EXTRA_SQL_DATABASES and EXTRA_SQL_PATTERNS must have the" >&2
    echo "       same number of entries in $CONFIG_FILE." >&2
    exit 1
fi

if (( ${#EXTRA_SQL_DUMPS[@]} > ${#EXTRA_SQL_DATABASES[@]} )); then
    echo "ERROR: EXTRA_SQL_DUMPS has more entries than EXTRA_SQL_DATABASES" >&2
    echo "       in $CONFIG_FILE." >&2
    exit 1
fi

# Temporary file used for the list of affected tables.
AFFECTED_TABLES_FILE="$(mktemp)"

# Temporary directory for bookkeeping.
TMP_DIR="$(mktemp -d)"

# Points at whichever small per-file SQL is currently being applied
# (config.sql + one file), so cleanup() can preserve it on failure.
# Declared empty here so cleanup() can safely check it even if the build
# fails before that point.
CURRENT_SQL_FILE=""

###############################################################################
# Cleanup
###############################################################################

cleanup() {
    local exit_code=$?

    # On failure, preserve the SQL that was running when it failed
    # (config.sql + the one file currently being applied) somewhere
    # durable, instead of letting it vanish with the rest of TMP_DIR --
    # otherwise there's no way to inspect what actually ran.
    if [[ -n "$CURRENT_SQL_FILE" && -f "$CURRENT_SQL_FILE" && "$exit_code" -ne 0 ]]; then
        local preserved
        preserved="/tmp/build-dbc-failed-$(date +%Y%m%d-%H%M%S)-$(basename "$CURRENT_SQL_FILE")"
        cp -- "$CURRENT_SQL_FILE" "$preserved"
        echo >&2
        echo "The failing SQL file is preserved for debugging at:" >&2
        echo "  $preserved" >&2
    fi

    rm -f "$AFFECTED_TABLES_FILE"
    rm -rf "$TMP_DIR"
}

trap cleanup EXIT

###############################################################################
# Error handling
###############################################################################

on_error() {
    local exit_code=$?
    local line_number=$1

    echo
    echo "ERROR: build failed on line $line_number (exit code $exit_code)." >&2
    echo "No further deployment was attempted." >&2
    exit "$exit_code"
}

trap 'on_error $LINENO' ERR

###############################################################################
# Helpers
###############################################################################

mysql_cmd() {
    MYSQL_PWD="$MYSQL_PASSWORD" mysql \
        -h "$MYSQL_HOST" \
        -P "$MYSQL_PORT" \
        -u "$MYSQL_USER" \
        "$@"
}

# Convert a DBC filename or table name into a normalized comparison string.
#
# Examples:
#
#   AchievementCriteria.dbc -> achievementcriteria
#   achievement_criteria    -> achievementcriteria
#   AreaTable.dbc           -> areatable
#   areatable               -> areatable
#
normalize_name() {
    local name="$1"

    name="${name##*/}"
    name="${name%.dbc}"
    name="${name,,}"
    name="${name//_/}"

    printf '%s' "$name"
}

# Find the original DBC corresponding to a database table name.
#
# We deliberately do not attempt to reconstruct CamelCase from the SQL table
# name because names such as "areatable" -> "AreaTable" cannot be reliably
# reconstructed from the lowercase DB name alone.
#
# Instead, normalize both sides and compare:
#
#   achievement_criteria -> achievementcriteria
#   AchievementCriteria.dbc -> achievementcriteria
#
find_original_dbc() {
    local table="$1"
    local normalized_table
    local file
    local normalized_file

    normalized_table="$(normalize_name "$table")"

    while IFS= read -r -d '' file; do
        normalized_file="$(normalize_name "$file")"

        if [[ "$normalized_file" == "$normalized_table" ]]; then
            printf '%s\n' "$file"
            return 0
        fi
    done < <(find "$ORIGINAL_DBC" -maxdepth 1 -type f -name '*.dbc' -print0)

    echo "ERROR: Could not find original DBC for table '$table'." >&2
    echo "       Normalized name: '$normalized_table'" >&2
    return 1
}

# The DBC file a table exports to: its original DBC, or, for a table 3.3.5a
# lacks (one a modpak's dbc/ SQL creates, e.g. F-150's research tables),
# the "file" of its DBCTool meta (in the meta folder of $DBCTOOL/config.json).
find_dbc_file() {
    local table="$1" meta_dir meta file

    find_original_dbc "$table" 2>/dev/null && return 0

    meta_dir="$(sed -n 's/.*"meta"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$DBCTOOL/config.json" 2>/dev/null)"
    [[ "$meta_dir" == /* ]] || meta_dir="$DBCTOOL/${meta_dir:-meta}"
    meta="$meta_dir/$(normalize_name "$table").meta.json"
    file="$(sed -n 's/.*"file"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$meta" 2>/dev/null)"
    if [[ -n "$file" ]]; then
        printf '%s\n' "$file"
        return 0
    fi

    echo "ERROR: Could not find an original DBC or DBCTool meta for table '$table'." >&2
    return 1
}

# Extract table names affected by a SQL file, by scanning its contents for
# DELETE FROM `x`, INSERT INTO `y`, and UPDATE `z` statements (case
# insensitive). Handles an optional `schema`.`table` qualifier by always
# taking the last backtick-quoted identifier in the match.
extract_tables_from_sql() {
    local file="$1"

    # A file with none of these statements is normal (e.g. comment-only or
    # schema-only files), not an error, so grep finding zero matches must
    # not be treated as a failure.
    grep -aoiE '(DELETE[[:space:]]+FROM|INSERT[[:space:]]+INTO|UPDATE)[[:space:]]+(`[^`]+`\.)?`[^`]+`' "$file" \
        | sed -E 's/.*`([^`]+)`[[:space:]]*$/\1/' \
        || true
}

# Locate the SQL dump to load in place of dbctool import. Uses DBC_DUMP if
# set; otherwise expects exactly one *.sql file directly inside
# $ORIGINAL_DBC.
find_dbc_dump() {
    if [[ -n "$DBC_DUMP" ]]; then
        if [[ ! -f "$DBC_DUMP" ]]; then
            echo "ERROR: DBC_DUMP is set but the file does not exist:" >&2
            echo "       $DBC_DUMP" >&2
            return 1
        fi
        printf '%s\n' "$DBC_DUMP"
        return 0
    fi

    local matches=()
    while IFS= read -r -d '' f; do
        matches+=("$f")
    done < <(find "$ORIGINAL_DBC" -maxdepth 1 -type f -name '*.sql' -print0)

    case "${#matches[@]}" in
        0)
            echo "ERROR: No SQL dump (*.sql) found in $ORIGINAL_DBC." >&2
            echo "       Place the dump there, or set DBC_DUMP in $CONFIG_FILE." >&2
            return 1
            ;;
        1)
            printf '%s\n' "${matches[0]}"
            return 0
            ;;
        *)
            echo "ERROR: Multiple *.sql files found in $ORIGINAL_DBC:" >&2
            printf '       %s\n' "${matches[@]}" >&2
            echo "       Set DBC_DUMP in $CONFIG_FILE to disambiguate." >&2
            return 1
            ;;
    esac
}

# Loads $MANIFEST_FILE into the global MODPAK_DIRS array, in the exact
# order the file lists them -- this is the definitive whitelist AND
# processing order for modpaks, replacing the old blacklist entirely.
# Blank lines and lines starting with # (after trimming whitespace) are
# ignored. Each remaining line must exactly match an existing modpak
# folder's basename under $MODPAKS; anything else is a hard error, since
# a typo here should never silently do nothing.
load_modpak_manifest() {
    if [[ ! -f "$MANIFEST_FILE" ]]; then
        echo "ERROR: Manifest file not found:" >&2
        echo "       $MANIFEST_FILE" >&2
        echo >&2
        echo "Create it with one modpak folder name per line, in the" >&2
        echo "order they should be applied. Lines starting with # are" >&2
        echo "comments; blank lines are ignored." >&2
        exit 1
    fi

    MODPAK_DIRS=()

    local line line_number=0 modpak_dir
    while IFS= read -r line || [[ -n "$line" ]]; do
        line_number=$((line_number + 1))

        line="${line%%#*}"                                  # strip comments
        line="${line#"${line%%[![:space:]]*}"}"              # trim leading ws
        line="${line%"${line##*[![:space:]]}"}"               # trim trailing ws
        [[ -n "$line" ]] || continue

        modpak_dir="$MODPAKS/$line"

        if [[ ! -d "$modpak_dir" ]]; then
            echo "ERROR: $MANIFEST_FILE line $line_number references a" >&2
            echo "       modpak that doesn't exist: $line" >&2
            echo "       Expected directory: $modpak_dir" >&2
            exit 1
        fi

        MODPAK_DIRS+=("$modpak_dir")
    done < "$MANIFEST_FILE"
}

# Prints $1's content with every occurrence of $DBC_DB_PLACEHOLDER, and
# (if WORLD_DATABASE is set) $WORLD_DB_PLACEHOLDER, replaced by their
# real database names. Plain substring replacement, not regex.
apply_db_placeholders() {
    local file="$1"
    if [[ -n "$WORLD_DATABASE" ]]; then
        sed -e "s/$DBC_DB_PLACEHOLDER/$DBC_DATABASE/g" \
            -e "s/$WORLD_DB_PLACEHOLDER/$WORLD_DATABASE/g" \
            "$file"
    else
        sed "s/$DBC_DB_PLACEHOLDER/$DBC_DATABASE/g" "$file"
    fi
}

# Splits multi-row INSERT ... VALUES statements (a header line ending in
# VALUES, one row per line) into statements of MAX_INSERT_ROWS rows. Same
# rows in the same order, so ids numbered with `@id := @id + 1` don't change;
# but MySQL 8 slows down far more than linearly on such a statement:
# 88,000 rows took 238 s in one statement and 2.3 s in 1000-row ones.
# Statements with anything after the last row (ON DUPLICATE KEY UPDATE, ...)
# are left whole. Reads stdin, writes stdout.
split_long_inserts() {
    awk -v max="${MAX_INSERT_ROWS:-1000}" '
        function flush(   i, n, rows, line) {
            if (buf[k] !~ /\);[[:space:]]*$/ || toupper(buf[k]) ~ /ON DUPLICATE KEY/) {
                for (i = 1; i <= k; i++) print buf[i]
                k = 0
                return
            }
            rows = 0
            for (i = 2; i <= k; i++) if (buf[i] ~ /^[[:space:]]*\(/) rows++
            n = 0
            print buf[1]
            for (i = 2; i <= k; i++) {
                line = buf[i]
                if (line ~ /^[[:space:]]*\(/ && ++n % max == 0 && n < rows && line ~ /\),[[:space:]]*$/) {
                    sub(/,[[:space:]]*$/, ";", line)
                    print line
                    print buf[1]
                    continue
                }
                print line
            }
            k = 0
        }
        k > 0 { buf[++k] = $0; if ($0 ~ /;[[:space:]]*$/) flush(); next }
        /^INSERT INTO .*VALUES[[:space:]]*$/ { k = 1; buf[1] = $0; next }
        { print }
        END { for (i = 1; i <= k; i++) print buf[i] }'
}

# Extracts every variable name assigned in $1, whether via a top-level
# `SET @name = ...` or an inline `@name := ...` (the latter can appear
# anywhere in an expression, e.g. `@ReputationIndex := @ReputationIndex +
# 1`, so both forms need to be scanned for separately). Prints one name
# per line, without the leading @. A file with no matches is not an
# error -- see the note on extract_tables_from_sql for why grep finding
# nothing must not be treated as a failure here either.
extract_variable_names() {
    local file="$1"
    {
        # Names may start with a digit (@2HMaceSkill): MySQL allows it, and
        # skipping them left those variables NULL in every SQL file.
        grep -aoiE 'SET[[:space:]]+@[A-Za-z0-9_]+[[:space:]]*=' "$file" \
            | grep -aoiE '@[A-Za-z0-9_]+'
        grep -aoiE '@[A-Za-z0-9_]+[[:space:]]*:=' "$file" \
            | grep -aoiE '@[A-Za-z0-9_]+'
    } | sed 's/^@//' || true
}

# Computes every shared variable exactly once, independent of any target,
# and writes the result to $1 as literal `SET @name = 'value';`
# statements -- no formulas, no table lookups, nothing that could produce
# a different answer depending on what else has already run. This is
# what lets the DBC build and every extra SQL target see identical
# values for shared IDs, instead of each target re-deriving them
# separately and drifting apart (e.g. because an earlier target's own
# INSERT already changed the table a later target's baseline query reads
# from).
#
# Concatenates $MODPAK_VARIABLES_FILE (global, e.g. config.sql) followed
# by every manifest-listed modpak's $MODPAK_LOCAL_VARIABLES_FILENAME (in
# $MODPAK_DIRS order) into one file, runs it in a single connection
# (deliberately with no default database -- every table reference in
# these files must be fully qualified, e.g. `` `acore_dbc`.`faction` ``,
# precisely because there's no single "right" default here), then
# queries back the final value of every variable name found across all
# of them.
compute_variable_snapshot() {
    local snapshot_file="$1"

    local var_files=()
    [[ -f "$MODPAK_VARIABLES_FILE" ]] && var_files+=("$MODPAK_VARIABLES_FILE")

    local dir modpak_vars
    for dir in "${MODPAK_DIRS[@]}"; do
        modpak_vars="$dir/$MODPAK_LOCAL_VARIABLES_FILENAME"
        [[ -f "$modpak_vars" ]] && var_files+=("$modpak_vars")
    done

    : > "$snapshot_file"

    if (( ${#var_files[@]} == 0 )); then
        return 0
    fi

    local names=()
    while IFS= read -r name; do
        [[ -n "$name" ]] || continue
        names+=("$name")
    done < <(
        local f
        for f in "${var_files[@]}"; do
            extract_variable_names "$f"
        done | sort -u
    )

    if (( ${#names[@]} == 0 )); then
        return 0
    fi

    echo
    echo "Computing shared variables..."
    for f in "${var_files[@]}"; do
        echo "  $f"
    done

    local compute_file="$TMP_DIR/compute-variables.sql"
    : > "$compute_file"
    local f
    for f in "${var_files[@]}"; do
        {
            printf -- '-- ==== %s ====\n' "$f"
            apply_db_placeholders "$f"
            echo
        } >> "$compute_file"
    done

    # One SELECT per variable, each its own line of output, rather than
    # one SELECT with all variables as columns on a single tab-separated
    # line. This matters: bash's `IFS=$'\t' read -a` collapses runs of
    # tabs (tab counts as IFS whitespace, same as space), so a single
    # empty-string variable anywhere in the list would silently eat a
    # field and shift every variable after it onto the wrong value --
    # exactly the failure mode this caused with a file full of blank
    # localization strings. Reading one value per line sidesteps that
    # entirely, since consecutive newlines are never collapsed.
    local name
    for name in "${names[@]}"; do
        printf 'SELECT @%s;\n' "$name" >> "$compute_file"
    done

    CURRENT_SQL_FILE="$compute_file"

    local values=()
    while IFS= read -r line; do
        values+=("$line")
    done < <(mysql_cmd -N -B < "$compute_file")

    CURRENT_SQL_FILE=""

    # A count mismatch means something went wrong upstream (a mysql
    # error, or a value containing an embedded newline splitting into
    # extra lines) -- fail loudly rather than silently misaligning
    # names and values again.
    if (( ${#values[@]} != ${#names[@]} )); then
        echo "ERROR: expected ${#names[@]} variable value(s) but got ${#values[@]}." >&2
        echo "       This usually means a mysql error occurred while computing" >&2
        echo "       variables (check the output above), or a value contains an" >&2
        echo "       embedded newline." >&2
        exit 1
    fi

    local i=0
    for name in "${names[@]}"; do
        local value="${values[$i]-NULL}"
        if [[ "$value" == "NULL" ]]; then
            printf 'SET @%s = NULL;\n' "$name" >> "$snapshot_file"
        else
            printf "SET @%s = '%s';\n" "$name" "${value//\'/\\\'}" >> "$snapshot_file"
        fi
        i=$((i + 1))
    done

    echo
    echo "  Snapshot written: $snapshot_file"
    echo "  Variables:"
    sed 's/^/    /' "$snapshot_file"
}

# Finds every file matching $1 (a find -path glob, relative to each
# modpak dir) across every modpak listed in $MANIFEST_FILE, in
# modpak-then-filename order. Prints one path per line.
find_modpak_files() {
    local pattern="$1"
    local dir file
    for dir in "${MODPAK_DIRS[@]}"; do
        while IFS= read -r -d '' file; do
            printf '%s\n' "$file"
        done < <(find "$dir" -type f -path "*/$pattern" -print0 | sort -z)
    done
}

# Applies each file in "$@" (after the first three args) individually,
# each in its own mysql connection against database $2, prefixed with
# the variables snapshot at $3 (see compute_variable_snapshot). $1 is
# just a short label used in temp filenames, to tell different targets'
# debug output apart. Each small temp file is deleted right after a
# successful apply; only the one currently running is kept, and only
# survives if it fails (see cleanup()).
apply_sql_file_list() {
    local label="$1"
    local db="$2"
    local snapshot="$3"
    shift 3
    local files=("$@")

    local file_index=0
    local file
    for file in "${files[@]}"; do
        file_index=$((file_index + 1))

        echo
        echo "------------------------------------------------------------"
        echo "$file"
        echo "------------------------------------------------------------"

        CURRENT_SQL_FILE="$TMP_DIR/apply-$label-$(printf '%03d' "$file_index")-$(basename "$file")"
        : > "$CURRENT_SQL_FILE"

        # Only the snapshot lines for variables the file names: the snapshot
        # holds literal values, so the others can't change what it does, and
        # sending all of them (tens of thousands of SETs) before each of
        # thousands of files made the build grow with modpaks x variables.
        # MySQL variable names ignore case.
        if [[ -s "$snapshot" ]]; then
            { grep -o '@[A-Za-z0-9_$]*' -- "$file" || true; } | tr 'A-Z' 'a-z' | sort -u > "$TMP_DIR/used-variables"
            {
                printf -- '-- ==== %s ====\n' "$snapshot"
                awk 'NR == FNR { used[$0] = 1; next }
                     match($0, /^SET @[A-Za-z0-9_$]+/) { if (tolower(substr($0, 5, RLENGTH - 4)) in used) print; next }
                     { print }' "$TMP_DIR/used-variables" "$snapshot" > "$TMP_DIR/used-snapshot"
                apply_db_placeholders "$TMP_DIR/used-snapshot"
                echo
            } >> "$CURRENT_SQL_FILE"
        fi

        {
            printf -- '-- ==== %s ====\n' "$file"
            apply_db_placeholders "$file" | split_long_inserts
        } >> "$CURRENT_SQL_FILE"

        mysql_cmd "$db" < "$CURRENT_SQL_FILE"

        rm -f "$CURRENT_SQL_FILE"
    done
    CURRENT_SQL_FILE=""
}

# Applies one extra SQL target: finds every file matching $2 (a find
# -path glob, relative to each modpak dir) and applies each individually
# via apply_sql_file_list, prefixed with $VARIABLES_SNAPSHOT. No matching
# files is not an error -- it just means this target has nothing to do
# this run.
#
# If $3 is a non-empty dump path, database $1 is dropped, recreated, and
# loaded from that dump before the SQL is applied (same as DBC_DUMP does
# for the DBC database).
apply_extra_sql_target() {
    local db="$1"
    local pattern="$2"
    local dump_file="${3:-}"

    echo
    echo "============================================================"
    echo "Extra SQL target: $db ($pattern)"
    echo "============================================================"

    if [[ -n "$dump_file" ]]; then
        if [[ ! -f "$dump_file" ]]; then
            echo "ERROR: dump file for '$db' not found: $dump_file" >&2
            return 1
        fi

        echo "  Resetting database '$db' from dump: $dump_file"

        mysql_cmd <<SQL
DROP DATABASE IF EXISTS \`$db\`;
CREATE DATABASE \`$db\`;
SQL

        mysql_cmd "$db" < "$dump_file"
    fi

    local target_files=()
    while IFS= read -r file; do
        target_files+=("$file")
    done < <(find_modpak_files "$pattern")

    if (( ${#target_files[@]} == 0 )); then
        echo "  No files matching '$pattern' found. Nothing to do."
        return 0
    fi

    echo "  Found ${#target_files[@]} file(s)."

    apply_sql_file_list "$db" "$db" "$VARIABLES_SNAPSHOT" "${target_files[@]}"
}

# Table, created inside each rebuilt extra SQL database, that records the
# fingerprint of the inputs it was last successfully built from.
EXTRA_SQL_FINGERPRINT_TABLE="_whe_build_fingerprint"

sha256_of() {
    sha256sum -- "$1" | cut -d' ' -f1
}

# Prints CHECKSUM TABLE for every table of the DBC database (except
# dbctool's own dbc_checksum bookkeeping), so a change in the DBC data that
# an extra SQL file reads through $DBC_DB_PLACEHOLDER changes the
# fingerprint too.
dbc_database_checksum() {
    local tables=()
    local table
    while IFS= read -r table; do
        [[ "$table" == "dbc_checksum" ]] && continue
        tables+=("\`$table\`")
    done < <(mysql_cmd -N -B -e "SELECT table_name FROM information_schema.tables WHERE table_schema = '$DBC_DATABASE' ORDER BY table_name")

    (( ${#tables[@]} > 0 )) || return 0

    local list
    list="$(IFS=,; printf '%s' "${tables[*]}")"
    mysql_cmd -N -B "$DBC_DATABASE" -e "CHECKSUM TABLE $list"
}

# Prints a SHA-256 over everything that determines database $1's contents
# after its extra SQL targets ran: this script, the database names
# substituted into placeholders, the variables snapshot, and for each of
# its targets (in order) the pattern, the dump (by content) and every
# matching file (path and content, in apply order). If any of those files
# reads the DBC database, a checksum of the DBC tables is included too.
compute_extra_sql_fingerprint() {
    local db="$1"
    local i file reads_dbc=false

    {
        printf 'script\t%s\n' "$(sha256_of "${BASH_SOURCE[0]}")"
        printf 'databases\t%s\t%s\t%s\n' "$db" "$DBC_DATABASE" "$WORLD_DATABASE"
        printf 'snapshot\t%s\n' "$(sha256_of "$VARIABLES_SNAPSHOT")"

        for i in "${!EXTRA_SQL_DATABASES[@]}"; do
            [[ "${EXTRA_SQL_DATABASES[$i]}" == "$db" ]] || continue

            printf 'pattern\t%s\n' "${EXTRA_SQL_PATTERNS[$i]}"

            if [[ -n "${EXTRA_SQL_DUMPS[$i]:-}" ]]; then
                printf 'dump\t%s\t%s\n' "${EXTRA_SQL_DUMPS[$i]}" "$(sha256_of "${EXTRA_SQL_DUMPS[$i]}")"
            fi

            while IFS= read -r file; do
                printf 'file\t%s\t%s\n' "${file#"$MODPAKS"/}" "$(sha256_of "$file")"
                if grep -qF "$DBC_DB_PLACEHOLDER" "$file"; then
                    reads_dbc=true
                fi
            done < <(find_modpak_files "${EXTRA_SQL_PATTERNS[$i]}")
        done

        if [[ "$reads_dbc" == true ]]; then
            printf 'dbc\n'
            dbc_database_checksum
        fi
    } | sha256sum | cut -d' ' -f1
}

# Prints the fingerprint stored in database $1, or nothing if the database
# or its fingerprint table doesn't exist.
read_extra_sql_fingerprint() {
    local db="$1"
    mysql_cmd -N -B -e "SELECT fingerprint FROM \`$db\`.\`$EXTRA_SQL_FINGERPRINT_TABLE\` LIMIT 1" 2>/dev/null || true
}

# Runs every extra SQL target of database $1, in configuration order.
#
# If any of them resets the database from a dump, the whole database is
# skipped when the fingerprint of its inputs matches the one stored by its
# last successful build (unless FORCE_REBUILD is true). The stored
# fingerprint is removed before rebuilding and only written back after
# every target succeeded, so a failed or interrupted build is never
# mistaken for an up-to-date one. Databases without a dump are applied on
# top of their current state every run, as before.
apply_extra_sql_database() {
    local db="$1"
    local i has_dump=false fingerprint=""

    for i in "${!EXTRA_SQL_DATABASES[@]}"; do
        if [[ "${EXTRA_SQL_DATABASES[$i]}" == "$db" && -n "${EXTRA_SQL_DUMPS[$i]:-}" ]]; then
            has_dump=true
        fi
    done

    if [[ "$has_dump" == true ]]; then
        echo
        echo "Checking whether database '$db' needs rebuilding..."

        fingerprint="$(compute_extra_sql_fingerprint "$db")"

        if [[ "$FORCE_REBUILD" != true && "$fingerprint" == "$(read_extra_sql_fingerprint "$db")" ]]; then
            echo "  Inputs unchanged since its last successful build; skipping '$db'."
            echo "  (Run with --force-rebuild to rebuild it anyway.)"
            return 0
        fi

        mysql_cmd -e "DROP TABLE IF EXISTS \`$db\`.\`$EXTRA_SQL_FINGERPRINT_TABLE\`" 2>/dev/null || true
    fi

    for i in "${!EXTRA_SQL_DATABASES[@]}"; do
        [[ "${EXTRA_SQL_DATABASES[$i]}" == "$db" ]] || continue

        apply_extra_sql_target \
            "${EXTRA_SQL_DATABASES[$i]}" \
            "${EXTRA_SQL_PATTERNS[$i]}" \
            "${EXTRA_SQL_DUMPS[$i]:-}"
    done

    if [[ "$has_dump" == true ]]; then
        mysql_cmd "$db" <<SQL
CREATE TABLE IF NOT EXISTS \`$EXTRA_SQL_FINGERPRINT_TABLE\` (
    \`fingerprint\` CHAR(64) NOT NULL,
    \`built_at\` DATETIME NOT NULL
) ENGINE=InnoDB;
DELETE FROM \`$EXTRA_SQL_FINGERPRINT_TABLE\`;
INSERT INTO \`$EXTRA_SQL_FINGERPRINT_TABLE\` VALUES ('$fingerprint', NOW());
SQL
        echo
        echo "  Recorded build fingerprint for '$db'."
    fi
}

# Creates the DBC database's md5translate table, which modpaks change from
# their dbc/ SQL like a DBC table, and fills it with ORIGINAL_TRS if set.
#
# A .trs file is CRLF text: "dir: <section>" lines, each followed by
# "<src>\t<dst>" lines. The client keeps the last line for a src, so rows are
# loaded in file order with REPLACE (src is the key, case-insensitively, as
# the client compares it). NO_BACKSLASH_ESCAPES keeps the backslashes in the
# paths literal, so only quotes need escaping.
load_md5translate() {
    mysql_cmd "$DBC_DATABASE" <<'SQL'
CREATE TABLE IF NOT EXISTS `md5translate` (
    `src` VARCHAR(150) NOT NULL,
    `dst` VARCHAR(100) NOT NULL,
    `dir` VARCHAR(150) NOT NULL DEFAULT '',
    PRIMARY KEY (`src`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
SQL

    [[ -n "$ORIGINAL_TRS" ]] || return 0

    echo "  Loading stock md5translate from $ORIGINAL_TRS..."
    {
        echo "SET SESSION sql_mode = CONCAT(@@sql_mode, ',NO_BACKSLASH_ESCAPES');"
        tr -d '\r' < "$ORIGINAL_TRS" | awk -F'\t' -v sq="'" '
            function q(s) { gsub(sq, sq sq, s); return sq s sq }
            /^dir: / { dir = substr($0, 6); next }
            NF >= 2 {
                if (n % 500 == 0) {
                    if (n) print ";"
                    print "REPLACE INTO `md5translate` (`src`, `dst`, `dir`) VALUES"
                } else {
                    print ","
                }
                printf "(%s, %s, %s)", q($1), q($2), q(dir)
                n++
            }
            END { if (n) print ";" }'
    } | mysql_cmd --default-character-set=utf8mb4 "$DBC_DATABASE"
}

# Writes the md5translate table to MINIMAP_TRS as a .trs file, sorted by
# section and then src so that rebuilds give the same file.
export_md5translate() {
    mysql_cmd --default-character-set=utf8mb4 -N -B --raw "$DBC_DATABASE" \
        -e "SELECT \`dir\`, \`src\`, \`dst\` FROM \`md5translate\` ORDER BY \`dir\`, BINARY \`dir\`, \`src\`" \
        | awk -F'\t' '
            BEGIN { ORS = "\r\n" }
            NR == 1 || $1 != dir { dir = $1; print "dir: " dir }
            { print $2 "\t" $3 }' \
        > "$MINIMAP_TRS"
}

###############################################################################
# Sanity checks
###############################################################################

echo "Checking configuration..."

[[ -d "$MODPAKS" ]] \
    || { echo "ERROR: MODPAKS does not exist: $MODPAKS" >&2; exit 1; }

if [[ "$SKIP_DBC_BUILD" != true ]]; then
    [[ -d "$DBCTOOL" ]] \
        || { echo "ERROR: DBCTOOL does not exist: $DBCTOOL" >&2; exit 1; }

    [[ -x "$DBCTOOL/dbctool" ]] \
        || { echo "ERROR: dbctool executable not found: $DBCTOOL/dbctool" >&2; exit 1; }

    [[ -d "$ORIGINAL_DBC" ]] \
        || { echo "ERROR: ORIGINAL_DBC does not exist: $ORIGINAL_DBC" >&2; exit 1; }

    [[ -d "$SERVER_DBC" ]] \
        || { echo "ERROR: SERVER_DBC does not exist: $SERVER_DBC" >&2; exit 1; }

    [[ -z "$ORIGINAL_TRS" || -f "$ORIGINAL_TRS" ]] \
        || { echo "ERROR: ORIGINAL_TRS does not exist: $ORIGINAL_TRS" >&2; exit 1; }

    command -v rsync >/dev/null \
        || { echo "ERROR: rsync command not found." >&2; exit 1; }
fi

command -v mysql >/dev/null \
    || { echo "ERROR: mysql command not found." >&2; exit 1; }

command -v sha256sum >/dev/null \
    || { echo "ERROR: sha256sum command not found." >&2; exit 1; }

###############################################################################
# Load modpak manifest (definitive whitelist + processing order)
###############################################################################

echo
echo "Loading modpak manifest..."

load_modpak_manifest

if (( ${#MODPAK_DIRS[@]} == 0 )); then
    echo "Manifest is empty. Nothing to do."
    exit 0
fi

echo "Found ${#MODPAK_DIRS[@]} modpaks in manifest ($MANIFEST_FILE):"
for dir in "${MODPAK_DIRS[@]}"; do
    echo "  $(basename "$dir")"
done

for dir in "${MODPAK_DIRS[@]}"; do
    basename "$dir"
done > "$MODPAK_LIST"

# Informational only: flag any modpak directories on disk that aren't
# listed in the manifest, so nothing sits there forgotten by accident.
declare -A MANIFEST_NAMES=()
for dir in "${MODPAK_DIRS[@]}"; do
    MANIFEST_NAMES["$(basename "$dir")"]=1
done

while IFS= read -r -d '' dir; do
    name="$(basename "$dir")"
    if [[ -z "${MANIFEST_NAMES[$name]:-}" ]]; then
        echo "  (not in manifest, skipping: $name)"
    fi
done < <(find "$MODPAKS" -mindepth 1 -maxdepth 1 -type d -print0 | sort -z)

###############################################################################
# Recreate DBC database and load dump
###############################################################################

# This has to happen before variables get computed below, not just
# before the DBC files get applied -- a variable baseline that queries
# the DBC database (e.g. config.sql's MAX(reputation_index) lookup) needs
# to see a guaranteed-fresh, known state, not whatever was left over from
# a previous run.
#
# Skipped entirely with --skip-dbc, since that mode is meant to work
# without DBCTOOL/ORIGINAL_DBC configured at all. That means: if a
# variable baseline queries the DBC database while running with
# --skip-dbc, it'll see the database's current (possibly stale) state
# rather than a guaranteed-fresh one -- a known limitation of combining
# --skip-dbc with DBC-derived shared variables.
if [[ "$SKIP_DBC_BUILD" != true ]]; then
    echo
    echo "Recreating database '$DBC_DATABASE'..."

    mysql_cmd <<SQL
DROP DATABASE IF EXISTS \`$DBC_DATABASE\`;
CREATE DATABASE \`$DBC_DATABASE\`;
SQL

    echo
    echo "Loading SQL dump..."

    DUMP_FILE="$(find_dbc_dump)"
    echo "  Using dump: $DUMP_FILE"

    mysql_cmd "$DBC_DATABASE" < "$DUMP_FILE"

    echo
    echo "Creating md5translate table..."
    load_md5translate
fi

###############################################################################
# Compute shared variables (config.sql + each modpak's variables.sql),
# once, independent of any target
###############################################################################

VARIABLES_SNAPSHOT="$TMP_DIR/variables-snapshot.sql"
compute_variable_snapshot "$VARIABLES_SNAPSHOT"

LAST_RACE_ID="$(sed -n "s/^SET @NextRace = '\([0-9]*\)';\$/\1/p" "$VARIABLES_SNAPSHOT")"
if [[ -n "$LAST_RACE_ID" ]] && (( LAST_RACE_ID > MAX_RACE_ID )); then
    echo "ERROR: the manifest assigns race IDs up to $LAST_RACE_ID, but the limit is $MAX_RACE_ID." >&2
    echo "       Turn off $((LAST_RACE_ID - MAX_RACE_ID)) race modpak(s) in $MANIFEST_FILE." >&2
    exit 1
fi

###############################################################################
# Find DBC SQL files
###############################################################################

echo
echo "Scanning DBC SQL files..."

if [[ "$SKIP_DBC_BUILD" == true ]]; then
    echo "Skipping (--skip-dbc / SKIP_DBC_BUILD=true)."
    SQL_FILES=()
else
    SQL_FILES=()
    while IFS= read -r file; do
        SQL_FILES+=("$file")
    done < <(find_modpak_files "dbc/*.sql")

    if (( ${#SQL_FILES[@]} == 0 )); then
        echo "No DBC SQL files found."
    else
        echo "Found ${#SQL_FILES[@]} DBC SQL files."
    fi
fi

###############################################################################
# DBC build (skipped entirely if --skip-dbc was passed, or if there are no
# DBC SQL files this run -- extra SQL targets below are independent and
# still run either way)
###############################################################################

if (( ${#SQL_FILES[@]} > 0 )); then

###############################################################################
# Determine affected tables
###############################################################################

echo
echo "Determining affected tables..."

declare -A AFFECTED_TABLES=()
for file in "${SQL_FILES[@]}"; do
    while IFS= read -r table; do
        [[ -n "$table" ]] || continue
        AFFECTED_TABLES["$table"]=1
    done < <(extract_tables_from_sql "$file")
done

if (( ${#AFFECTED_TABLES[@]} == 0 )); then
    echo
    echo "ERROR: No DELETE FROM / INSERT INTO / UPDATE statements with"
    echo "       backtick-quoted table names were found in any DBC SQL file."
    exit 1
fi

# Sort the table list for predictable output.
printf '%s\n' "${!AFFECTED_TABLES[@]}" | sort > "$AFFECTED_TABLES_FILE"

echo
echo "Affected tables:"
sed 's/^/  /' "$AFFECTED_TABLES_FILE"

# Not every affected table corresponds to an actual DBC (the dump can
# contain auxiliary tables). Split the list so only real DBC tables are
# exported later; auxiliary tables are just reported and skipped.
DBC_TABLES_FILE="$TMP_DIR/dbc_tables"
AUX_TABLES_FILE="$TMP_DIR/aux_tables"
: > "$DBC_TABLES_FILE"
: > "$AUX_TABLES_FILE"

while IFS= read -r table; do
    if original_dbc="$(find_dbc_file "$table" 2>/dev/null)"; then
        printf '%s\n' "$table" >> "$DBC_TABLES_FILE"
    else
        printf '%s\n' "$table" >> "$AUX_TABLES_FILE"
    fi
done < "$AFFECTED_TABLES_FILE"

if [[ -s "$AUX_TABLES_FILE" ]]; then
    echo
    echo "Auxiliary tables (no matching DBC, will not be exported):"
    sed 's/^/  /' "$AUX_TABLES_FILE"
fi

###############################################################################
# Empty DBCTool export directory
###############################################################################

echo
echo "Cleaning DBCTool export directory..."

find "$EXPORT_DIR" -mindepth 1 -maxdepth 1 -exec rm -rf -- {} +

###############################################################################
# Apply all DBC SQL files
###############################################################################

echo
echo "Applying DBC SQL files..."

# Each file runs in its own mysql connection, prefixed with the shared
# variables snapshot computed earlier. The snapshot already has every
# shared ID fully resolved (including any cross-modpak increments), so
# individual files no longer need to share a live session with each
# other -- only the one-time snapshot computation does.
apply_sql_file_list "dbc" "$DBC_DATABASE" "$VARIABLES_SNAPSHOT" "${SQL_FILES[@]}"

###############################################################################
# Export md5translate.trs
###############################################################################

# Only when a modpak changed the table: the built file replaces the one in
# every earlier client patch, so writing an unchanged stock copy would undo
# e.g. Open Azeroth's minimaps. An old file is removed instead, so that
# deploy-dbc.sh doesn't hand out a stale one.
echo
if [[ -n "$ORIGINAL_TRS" ]] && grep -qx 'md5translate' "$AFFECTED_TABLES_FILE"; then
    echo "Exporting md5translate to $MINIMAP_TRS..."
    export_md5translate
elif [[ -z "$ORIGINAL_TRS" ]]; then
    echo "Skipping md5translate.trs: ORIGINAL_TRS is not set."
    rm -f -- "$MINIMAP_TRS"
else
    echo "Skipping md5translate.trs: no modpak changes md5translate."
    rm -f -- "$MINIMAP_TRS"
fi

###############################################################################
# Export affected DBCs
###############################################################################

echo
echo "Exporting affected DBCs..."

cd "$DBCTOOL"

while IFS= read -r table; do
    echo
    echo "Exporting: $table"

    ./dbctool export --name "$table"
done < "$DBC_TABLES_FILE"

###############################################################################
# Verify expected output
###############################################################################

echo
echo "Checking exported DBCs..."

while IFS= read -r table; do
    original_dbc="$(find_dbc_file "$table")"
    expected_filename="$(basename "$original_dbc")"
    exported="$EXPORT_DIR/$expected_filename"

    if [[ ! -f "$exported" ]]; then
        echo
        echo "ERROR: Expected exported DBC was not produced:"
        echo "       $exported"
        exit 1
    fi
done < "$DBC_TABLES_FILE"

###############################################################################
# Deploy DBCs
###############################################################################

echo
echo "Deploying DBCs..."

# Two rsync passes, both without --delete, so nothing already on the
# server that we don't know about gets removed:
#
#   1. Restore a clean baseline from $ORIGINAL_DBC. This is what fixes
#      DBCs lingering from a modpak that's no longer in the manifest --
#      every run starts the server's DBC dir from the same known-clean
#      state, rather than only ever overwriting what happens to be in
#      $EXPORT_DIR this time.
#   2. Overlay this run's newly exported DBCs on top. Since $EXPORT_DIR
#      already holds the complete current set for every manifest-listed
#      modpak (not just what changed), this alone brings the server back
#      in sync with exactly what should exist.
#
# This also removes the old Spell.dbc special case entirely -- rsync's
# own delta-transfer algorithm already does the "don't resend it if it's
# basically unchanged" optimization for us, correctly, without needing
# to hand-roll a same-content check that could (and did) get the wrong
# answer if the server and client ever drifted apart.
echo "  Restoring clean baseline from $ORIGINAL_DBC..."
rsync -a --include='*.dbc' --include='*/' --exclude='*' "$ORIGINAL_DBC/" "$SERVER_DBC/"

echo "  Overlaying newly built DBCs from $EXPORT_DIR..."
rsync -av --include='*.dbc' --include='*/' --exclude='*' "$EXPORT_DIR/" "$SERVER_DBC/"

fi # end DBC build (skipped if no DBC SQL files this run)

###############################################################################
# Apply extra SQL targets (optional, independent of the DBC build above)
###############################################################################

# Grouped by database, in order of first appearance, so the rebuild check
# covers every target that feeds the same database.
if (( ${#EXTRA_SQL_DATABASES[@]} > 0 )); then
    declare -A EXTRA_SQL_DATABASE_DONE=()
    for i in "${!EXTRA_SQL_DATABASES[@]}"; do
        db="${EXTRA_SQL_DATABASES[$i]}"
        [[ -z "${EXTRA_SQL_DATABASE_DONE[$db]:-}" ]] || continue
        EXTRA_SQL_DATABASE_DONE["$db"]=1

        apply_extra_sql_database "$db"
    done
fi

###############################################################################
# Export player_shapeshift_model as CSV (for the client's druid form preview)
###############################################################################

if [[ -n "$WORLD_DATABASE" ]]; then
    echo
    echo "Exporting player_shapeshift_model to $SHAPESHIFT_MODEL_CSV..."

    # Header line plus "ShapeshiftID,RaceID,CustomizationID,GenderID,ModelID"
    # rows, the column order the client reads (it skips the header).
    mysql_cmd -B "$WORLD_DATABASE" -e "SELECT ShapeshiftID, RaceID, CustomizationID, GenderID, ModelID FROM player_shapeshift_model ORDER BY ShapeshiftID, RaceID, CustomizationID, GenderID" \
        | tr '\t' ',' > "$SHAPESHIFT_MODEL_CSV"

    echo "Exporting skin color shapeshift races to $SKIN_COLOR_RACES_CSV..."

    # Header line plus one race ID per line (the client skips the header).
    mysql_cmd -B "$WORLD_DATABASE" -e "SELECT race AS RaceID FROM player_race_template WHERE shapeshift_skin_color = 1 ORDER BY race" \
        > "$SKIN_COLOR_RACES_CSV"

    QUESTIE_WORLD_SQL="$MODPAKS/../tools/questie/questie_world.sql"
    if [[ -n "$QUESTIE_WORLD_TSV" && -f "$QUESTIE_WORLD_SQL" ]]; then
        echo "Exporting quests, creatures and gameobjects for Questie-X-WHE to $QUESTIE_WORLD_TSV..."
        # Non-fatal: the addon is optional, a failed export must not fail the DBC build. A partial file is removed,
        # so deploy-dbc.sh keeps the addon's previous world data instead of building from it.
        if ! mysql_cmd -B "$WORLD_DATABASE" < "$QUESTIE_WORLD_SQL" > "$QUESTIE_WORLD_TSV.tmp"; then
            echo "WARNING: Questie-X-WHE export failed; the addon keeps its previous world data." >&2
            rm -f -- "$QUESTIE_WORLD_TSV.tmp" "$QUESTIE_WORLD_TSV"
        else
            mv -- "$QUESTIE_WORLD_TSV.tmp" "$QUESTIE_WORLD_TSV"
        fi
    fi
else
    echo
    echo "Skipping player_shapeshift_model and skin color races CSV exports: WORLD_DATABASE is not set."
fi

###############################################################################
# Done
###############################################################################

echo
echo "============================================================"
echo "DBC build completed successfully."
echo "============================================================"