function _wt_mux --description "which multiplexer the wt* helpers should drive"
    if set -q HERDR_ENV
        echo herdr
    else
        echo rex
    end
end
