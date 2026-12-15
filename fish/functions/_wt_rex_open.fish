function _wt_rex_open --description "open a worktrunk checkout as a rex tab running an agent"
    set -l wt_path $argv[1]
    set -l label $argv[2]
    set -l side $argv[4]
    set -l prompt $argv[5..-1]

    # Outside rex there is no session to default to, so use one named after the repo.
    set -l session (_wt_rex_session --create $wt_path)
    or return 1
    set -l session_args
    test -n "$session"; and set session_args -s $session

    set -l win (rex window ls $session_args --json \
        | jq -r --arg l $label '.windows[] | select(.label == $l) | .window_id' | head -1)

    if test -z "$win"
        set -l created (rex window new $label $session_args -c $wt_path --focus=false --json)
        or return 1
        set win (echo $created | jq -r .window_id)
        set -l block (echo $created | jq -r '.block_ids[0]')
        rex split -b $block --split=right -c $wt_path --focus=false --json -- (string split " " -- $side) >/dev/null
        _wt_rex_agent $block $prompt
    end

    # Focus last — until the layout is built, the pane we were called from is busy.
    rex focus $win >/dev/null
    or return 1

    if test -n "$session"
        set -l client (rex client ls --json | jq -r '[.clients[] | select(.info.kind == "app")][0].client_id // empty')
        if test -n "$client"
            rex -C $client do session.select session_id=$session >/dev/null 2>&1
            or echo "wt: couldn't switch Rex to session $session; is Remote Control on?" >&2
        end
    end
end
