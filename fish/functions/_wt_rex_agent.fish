function _wt_rex_agent --description "start the ai agent in a rex pane"
    set -l block $argv[1]
    set -l prompt $argv[2..-1]

    rex send -b $block (string join ' ' ai (string escape -- $prompt))
    and rex send-key -b $block enter
end
