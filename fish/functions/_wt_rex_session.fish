function _wt_rex_session --description "id of the rex session named after a checkout's repo; empty inside rex"
    argparse create -- $argv
    or return 1
    set -q REX_BLOCK; and return 0

    set -l common (git -C $argv[1] rev-parse --path-format=absolute --git-common-dir)
    or return 1
    set -l repo_root $common
    if test (path basename $common) = .git
        set repo_root (path dirname $common)
    end
    set -l repo (path basename $repo_root | string replace -r '\.git$' '')

    set -l session (rex ls --json | jq -r --arg r $repo '.sessions[] | select(.label == $r) | .session_id' | head -1)
    if test -z "$session"; and set -q _flag_create
        set session (rex new $repo -c $repo_root --json | jq -r .session_id)
        or return 1
    end
    echo $session
end
