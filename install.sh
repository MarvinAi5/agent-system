#!/usr/bin/env bash
set -euo pipefail

dry_run=false
for option in "$@"; do
    case "$option" in
        --dry-run) dry_run=true ;;
        --update) ;; # An existing install always gets a fast-forward update.
        *) printf 'Usage: %s [--update] [--dry-run]\n' "$0" >&2; exit 2 ;;
    esac
done

source_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]:-.}")" && pwd -P)
install_dir=${AGENT_SYSTEM_HOME:-${HOME%/}/.agent-system}
case "$install_dir" in
    /*) ;;
    *) install_dir=$PWD/$install_dir ;;
esac
install_dir=${install_dir%/}

run() {
    if "$dry_run"; then
        printf 'Would run:'
        printf ' %q' "$@"
        printf '\n'
    else
        "$@"
    fi
}

skip() {
    printf 'Skipped %s (already exists).\n' "$1"
}

prepare_directory() {
    if [[ -L $1 || ( -e $1 && ! -d $1 ) ]]; then
        skip "$1"
        return 1
    fi
    run mkdir -p -- "$1"
}

link_file() {
    local target=$1 destination=$2
    if [[ -L $destination && $(readlink "$destination") == "$target" ]]; then
        return
    fi
    if [[ -e $destination || -L $destination ]]; then
        skip "$destination"
    else
        run ln -s -- "$target" "$destination"
    fi
}

repo=${AGENT_SYSTEM_REPO:-}
if [[ -z $repo && -d $source_dir/.git ]]; then
    repo=$(git -C "$source_dir" config --local --get remote.origin.url || true)
fi

skill_source=$install_dir/skills
rules=$install_dir/rules/RULES.md
if [[ -L $install_dir ]]; then
    skip "$install_dir"
    exit 1
elif [[ -e $install_dir ]]; then
    if [[ ! -d $install_dir/.git || ! -d $skill_source || ! -f $rules ]]; then
        skip "$install_dir"
        exit 1
    fi
    installed_repo=$(git -C "$install_dir" config --local --get remote.origin.url || true)
    if [[ -z $installed_repo ]]; then
        printf 'Skipped %s (no Git origin configured).\n' "$install_dir" >&2
        exit 1
    elif [[ -n $repo && $repo != "$installed_repo" ]]; then
        printf 'Skipped %s (has a different Git origin; no changes made).\n' "$install_dir" >&2
        exit 1
    fi
    run git -C "$install_dir" pull --ff-only
else
    if [[ -z $repo ]]; then
        printf '%s\n' 'Run this script from a clone of the public repo or set AGENT_SYSTEM_REPO to its URL.' >&2
        exit 1
    fi
    run git clone -- "$repo" "$install_dir"
    if "$dry_run"; then
        skill_source=$source_dir/skills
    fi
fi

if ! "$dry_run" && [[ ! -f $rules || ! -d $skill_source ]]; then
    printf '%s\n' 'The checkout is missing the Agent System rules or skills.' >&2
    exit 1
fi

link_skills() {
    local destination=$1 skill entry
    if ! prepare_directory "$destination"; then
        return
    fi
    if "$dry_run" && [[ ! -d $skill_source ]]; then
        printf 'Would link role skills and shared files in %s.\n' "$destination"
        return
    fi
    for skill in "$skill_source"/cr-*; do
        if [[ -f $skill/SKILL.md ]]; then
            link_file "$install_dir/skills/${skill##*/}" "$destination/${skill##*/}"
        fi
    done
    for entry in README.md references lessons profiles; do
        if [[ -e $skill_source/$entry ]]; then
            link_file "$install_dir/skills/$entry" "$destination/$entry"
        fi
    done
}

if prepare_directory "$HOME/.claude"; then
    link_skills "$HOME/.claude/skills"
    claude_rules=$HOME/.claude/CLAUDE.md
    absolute_include=@$rules
    include=$absolute_include
    if [[ $install_dir == "${HOME%/}/"* ]]; then
        include="@~/${rules#"${HOME%/}/"}"
    fi
    if [[ -L $claude_rules || ( -e $claude_rules && ! -f $claude_rules ) ]]; then
        skip "$claude_rules"
    elif [[ ! -f $claude_rules ]] || ! grep -Fxq -e "$include" -e "$absolute_include" -- "$claude_rules"; then
        if "$dry_run"; then
            printf 'Would append %s to %s.\n' "$include" "$claude_rules"
        else
            if [[ -s $claude_rules && -n $(tail -c 1 -- "$claude_rules") ]]; then
                printf '\n' >> "$claude_rules"
            fi
            printf '%s\n' "$include" >> "$claude_rules"
        fi
    fi
fi

if [[ -L $HOME/.codex || ( -e $HOME/.codex && ! -d $HOME/.codex ) ]]; then
    skip "$HOME/.codex"
elif [[ -d $HOME/.codex ]]; then
    if prepare_directory "$HOME/.agents"; then
        link_skills "$HOME/.agents/skills"
    fi
    link_file "$rules" "$HOME/.codex/AGENTS.md"
fi
