load_conda() {
    for lazy_conda_alias in $lazy_conda_aliases; do
        unalias $lazy_conda_alias
    done
    unset lazy_conda_alias
    unset lazy_conda_aliases

    echo "Lazy loading conda upon first invocation..."
    # >>> conda initialize >>>
    __conda_setup="$("$__conda_path/bin/conda" 'shell.bash' 'hook' 2> /dev/null)"
    if [ $? -eq 0 ]; then
        eval "$__conda_setup"
    else
        if [ -f "$__conda_path/etc/profile.d/conda.sh" ]; then
            . "$__conda_path/etc/profile.d/conda.sh"
        else
            export PATH="$__conda_path/bin:$PATH"
        fi
    fi
    unset __conda_setup
    # <<< conda initialize <<<
    echo "Lazy loading conda completed!\n"

    unset __conda_path
    unfunction load_conda
}

for lazy_conda_alias in $lazy_conda_aliases; do
    alias $lazy_conda_alias="load_conda && $lazy_conda_alias"
done
unset lazy_conda_alias
