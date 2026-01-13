__zsh_cfg_path="$(dirname "$0")"

# 全局环境变量
source "$__zsh_cfg_path/profile"

# zsh配置&插件
source "$__zsh_cfg_path/zsh_cfg.zsh"

# 美化
source "$__zsh_cfg_path/theme.zsh"

# 懒加载
source "$__zsh_cfg_path/lazy.zsh"

unset __zsh_cfg_path
