# 示例，可以通过查找example并替换来快速创建想要的延迟加载脚本
load_example() {
    for lazy_example_alias in $lazy_example_aliases; do
        unalias $lazy_example_alias
    done
    unset lazy_example_alias
    unset lazy_example_aliases

    echo "Lazy loading example upon first invocation..."
    # >>> example initialize >>>
    lazy_example_path=$__example_path
    function lazy_example() {
        echo "A lazy example, env path is $lazy_example_path"
    }
    function lazy_exp() {
        echo "A lazy example, env path is $lazy_example_path"
    }
    # <<< example initialize <<<
    echo "Lazy loading example completed!\n"

    unset __example_path
    unfunction load_example
}

for lazy_example_alias in $lazy_example_aliases; do
    alias $lazy_example_alias="load_example && $lazy_example_alias"
done
unset lazy_example_alias
