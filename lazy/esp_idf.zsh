load_esp_idf() {
    for lazy_esp_idf_alias in $lazy_esp_idf_aliases; do
        unalias $lazy_esp_idf_alias
    done
    unset lazy_esp_idf_alias
    unset lazy_esp_idf_aliases

    echo "Lazy loading esp_idf upon first invocation..."
    # >>> idf initialize >>>
    source "$__esp_idf_path/export.sh"
    # <<< idf initialize <<<
    echo "Lazy loading esp_idf completed!\n"

    unset __esp_idf_path
    unfunction load_esp_idf
}

for lazy_esp_idf_alias in $lazy_esp_idf_aliases; do
    alias $lazy_esp_idf_alias="load_esp_idf && $lazy_esp_idf_alias"
done
unset lazy_esp_idf_alias
