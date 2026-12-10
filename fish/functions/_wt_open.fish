function _wt_open --description "open a worktrunk checkout as a workspace/tab running an agent"
    switch (_wt_mux)
        case herdr
            _wt_herdr_open $argv
        case rex
            _wt_rex_open $argv
    end
end
