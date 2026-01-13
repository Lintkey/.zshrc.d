## 美化

# 自动换行(最后输出没有'\n'时，zsh会自动换行)时添加提醒
export PROMPT_EOL_MARK='%B%F{yellow}\\n%f%b'

# starship：终端prompt
eval "$(starship init zsh)"

# 终端标题
term_title() {
    local prompt_user="${(%):-%n}"
    local prompt_char="${${(%):-%~}##*/}"
    local cur_command=(${=1})
    if [ -z "${cur_command}" ]; then
        printf '\e]0;%s:%s\a' "${prompt_user}" "${prompt_char}"
    else
        printf '\e]0;%s❯%s\a' "${prompt_user}" "${cur_command[1]}"
    fi
}
preexec() {
    term_title "${(V)1}"
}
precmd_functions+=(term_title)
