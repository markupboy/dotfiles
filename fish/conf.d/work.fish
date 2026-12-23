function k8s --description 'kubectl against a work environment: k8s <prod|staging> <rails|args>'
    if not contains -- "$argv[1]" prod staging
        echo "usage: k8s <prod|staging> <rails|kubectl args>" >&2
        return 1
    end

    set -l context duplo-tenant-$argv[1]

    if test "$argv[2]" != rails
        kubectl --context $context $argv[2..]
        return
    end

    set -l pods (kubectl --context $context get pods --field-selector=status.phase=Running -o name | string match 'pod/rails-app-*')
    if not set -q pods[1]
        echo "k8s: no running rails-app pod in $context" >&2
        return 1
    end

    set -l pod (random choice $pods)
    echo "k8s: rails console on $pod ($context)" >&2
    kubectl --context $context exec -it $pod -- rails console $argv[3..]
end
