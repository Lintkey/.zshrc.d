load_nvm() {
    for lazy_nvm_alias in $lazy_nvm_aliases; do
        unalias $lazy_nvm_alias
    done
    unset lazy_nvm_alias
    unset lazy_nvm_aliases

    echo "Lazy loading nvm upon first invocation..."
    # >>> nvm initialize >>>
    source "$__nvm_path/init-nvm.sh"
    # <<< nvm initialize <<<
    echo "Lazy loading nvm completed!\n"

    unset __nvm_path
    unfunction load_nvm
}

for lazy_nvm_alias in $lazy_nvm_aliases; do
    alias $lazy_nvm_alias="load_nvm && $lazy_nvm_alias"
done
unset lazy_nvm_alias