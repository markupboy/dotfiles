function _wtprx_rex --description "close a PR's rex tab, leaving the worktree for wtclean"
    set -l win
    if test -n "$argv[1]"
        set -l session (_wt_rex_session $PWD)
        or return 1
        set -l session_args
        test -n "$session"; and set session_args -s $session

        set win (rex window ls $session_args --json \
            | jq -r --arg l "PR #$argv[1]" '.windows[] | select(.label == $l) | .window_id' | head -1)
        if test -z "$win"
            echo "wtprx: no rex tab for PR #$argv[1]" >&2
            return 1
        end
    else if set -q REX_BLOCK
        set win (rex whoami --json | jq -r .window_id)
    else
        echo "usage: wtprx <pr-number>  (or run inside the PR tab)" >&2
        return 1
    end

    rex window close $win >/dev/null
end
