function _wt_rex_agent --description "start the ai agent in a rex pane, clearing its startup trust prompt"
    set -l block $argv[1]
    set -l prompt $argv[2..-1]

    rex send -b $block (string join ' ' ai (string escape -- $prompt))
    and rex send-key -b $block enter
    or return 1

    # A fresh checkout opens on the folder-trust dialog, which the skip-permissions flags don't cover.
    for i in (seq 10)
        sleep 0.5
        if rex capture -b $block --trim | string match -qi '*trust*'
            rex send-key -b $block enter
            return 0
        end
    end
end
