#!/usr/bin/env bash
# A release: `main` gets the files of `develop` without `meta/`, as one commit whose only
# parent is the last release, tagged with the version in docs/template.md. Run it on
# `develop` with a clean tree, at the end of a meta milestone. It pushes nothing.
set -euo pipefail
cd "$(dirname "$0")/.."
fail() { echo "release: $1" >&2; exit 1; }
[ "$(git symbolic-ref --short -q HEAD)" = develop ] || fail "run it on develop"
[ -z "$(git status --porcelain --untracked-files=no)" ] || fail "commit the changes first"
version=$(sed -n 's/^- Version: //p' docs/template.md)
tag="v$version"
git rev-parse -q --verify "refs/tags/$tag" >/dev/null && fail "$tag exists: raise the version in docs/template.md"
[ -n "$(git tag --points-at main)" ] || fail "main has a commit that is no release: take it to develop, then reset main to its last tag"

index=$(mktemp)
GIT_INDEX_FILE=$index git read-tree HEAD
GIT_INDEX_FILE=$index git rm -r -q --cached meta
tree=$(GIT_INDEX_FILE=$index git write-tree)
rm "$index"
old=$(git rev-parse main)
commit=$(git commit-tree "$tree" -p "$old" -m "Release $version" -m "From develop $(git rev-parse --short HEAD).")

# The release passes the checks without meta/. Its worktree shares this target/:
# tools/replay.sh finds the builds by relative paths.
dir=$(mktemp -d)
git worktree add -q --detach "$dir" "$commit"
trap 'rm -f "$dir/target"; git worktree remove --force "$dir"' EXIT
mkdir -p target
ln -s "$PWD/target" "$dir/target"
(cd "$dir" && just check)

git update-ref refs/heads/main "$commit" "$old"
git tag "$tag" "$commit"
echo "release: main is $(git rev-parse --short "$commit"), tagged $tag"
echo "push: git push origin develop main $tag"
